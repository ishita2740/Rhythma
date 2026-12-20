import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:rhythma/l10n/app_localizations.dart';
import 'package:rhythma/providers/cycle_provider.dart';
import 'package:rhythma/providers/theme_provider.dart';
import 'package:rhythma/screens/cycle/components/calendar_grid.dart';
import 'package:rhythma/screens/cycle/cycle_screen.dart';
import 'package:rhythma/services/local_storage_service.dart';
import 'package:rhythma/utils/date_utils.dart';

import '../test_helpers/dio_mock_adapter.dart';
import '../test_helpers/local_storage_fixture.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await setUpLocalStorage();
    await seedCurrentUserId('test-user');
    // The Cycle screen schedules a period reminder after a successful save.
    // Notifications are out of scope here and need platform plugins, so keep
    // the save path focused on local storage + the backend call.
    await LocalStorageService.setPeriodPredictionReminders(false);
    await seedProfile('test-user', {
      'name': 'Mira',
      'age': 27,
      'cycle_length': 28,
      'period_duration': 5,
      'last_period': RhythmaDateUtils.toDateKey(DateTime.now()),
    });
  });

  tearDown(() async {
    restoreDioAdapter();
    await tearDownLocalStorage(tempDir);
  });

  Future<void> pumpCycleScreen(
    WidgetTester tester, {
    MockDioResponse Function(RequestOptions options)? handler,
  }) async {
    installMockDioAdapter(handler ?? (_) => const MockDioResponse(200, {}));

    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          ChangeNotifierProvider(create: (_) => CycleProvider()),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: CycleScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    // runAsync so the Hive write triggered by the tap completes.
    await tester.runAsync(() async {
      await tester.tap(finder);
      await Future.delayed(const Duration(milliseconds: 150));
    });
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('renders the calendar, localized labels, and disabled save state',
      (WidgetTester tester) async {
    await pumpCycleScreen(tester);

    final l10n = AppLocalizations.of(
      tester.element(find.byType(CycleScreen)),
    )!;
    final monthLabel = DateFormat('MMMM yyyy').format(DateTime.now());

    expect(find.text(l10n.cycleTrackerTitle), findsOneWidget);
    expect(find.text(monthLabel), findsWidgets);
    expect(find.byType(CalendarGrid), findsOneWidget);
    expect(find.text(l10n.cyclePhasePeriod), findsWidgets);
    expect(find.text(l10n.cyclePhaseFollicular), findsWidgets);
    expect(find.text(l10n.cyclePhaseOvulation), findsWidgets);
    expect(find.text(l10n.cyclePhaseLuteal), findsWidgets);
    expect(find.text(l10n.homeLogFlow), findsOneWidget);
    expect(find.text(l10n.homeLogMood), findsOneWidget);

    final saveButton = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Save Log'),
    );
    expect(saveButton.onPressed, isNull);
    expect(find.text('Delete Log'), findsNothing);
  });

  testWidgets('tapping a flow option persists locally and clears on re-tap',
      (WidgetTester tester) async {
    await pumpCycleScreen(tester);

    final l10n = AppLocalizations.of(
      tester.element(find.byType(CycleScreen)),
    )!;
    final today = DateTime.now();

    await tapVisible(tester, find.text(l10n.logLight));

    expect(
      LocalStorageService.getCycleLogForDate(today)?['flow_intensity'],
      'light',
    );
    final enabledSave = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Save Log'),
    );
    expect(enabledSave.onPressed, isNotNull);

    // Tapping the selected option again clears the field.
    await tapVisible(tester, find.text(l10n.logLight));
    expect(
      LocalStorageService.getCycleLogForDate(today)?['flow_intensity'],
      isNull,
    );
    final disabledSave = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Save Log'),
    );
    expect(disabledSave.onPressed, isNull);
  });

  testWidgets('logs several fields and submits the entry to the backend',
      (WidgetTester tester) async {
    final requests = <RequestOptions>[];
    await pumpCycleScreen(tester, handler: (options) {
      requests.add(options);
      if (options.path == '/cycle/log') {
        return const MockDioResponse(200, {'status': 'ok'});
      }
      return const MockDioResponse(200, {});
    });

    final l10n = AppLocalizations.of(
      tester.element(find.byType(CycleScreen)),
    )!;

    await tapVisible(tester, find.text(l10n.logMedium));
    await tapVisible(tester, find.text('😊'));
    await tapVisible(tester, find.text(l10n.logSympCramps));

    final stored = LocalStorageService.getCycleLogForDate(DateTime.now())!;
    expect(stored['flow_intensity'], 'medium');
    expect(stored['mood'], 'happy');
    expect(stored['symptoms'], contains('cramps'));

    await tapVisible(
      tester,
      find.widgetWithText(ElevatedButton, 'Save Log'),
    );
    await tester.runAsync(
      () => Future.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pumpAndSettle();

    final post = requests.firstWhere(
      (request) => request.method == 'POST' && request.path == '/cycle/log',
    );
    final body = post.data as Map<String, dynamic>;
    expect(body['start_date'], RhythmaDateUtils.toDateKey(DateTime.now()));
    expect(body['flow_intensity'], 'medium');
    expect(body['mood'], 'happy');
    expect(body['symptoms'], contains('cramps'));
    expect(find.text('Saved to your account'), findsOneWidget);
  });

  testWidgets('delete log asks for confirmation and removes the saved entry',
      (WidgetTester tester) async {
    final today = DateTime.now();
    final dateKey = RhythmaDateUtils.toDateKey(today);
    await tester.runAsync(
      () => seedCycleLogs('test-user', [
        {'start_date': dateKey, 'flow_intensity': 'heavy'},
      ]),
    );

    final requests = <RequestOptions>[];
    await pumpCycleScreen(tester, handler: (options) {
      requests.add(options);
      return const MockDioResponse(200, {});
    });

    expect(find.text('Delete Log'), findsOneWidget);

    await tapVisible(tester, find.text('Delete Log'));
    expect(find.text('Delete Entry'), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await tester.runAsync(
      () => Future.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pumpAndSettle();

    expect(LocalStorageService.getCycleLogForDate(today), isNull);
    expect(
      requests.any(
        (request) =>
            request.method == 'DELETE' && request.path == '/cycle/$dateKey',
      ),
      isTrue,
    );
    expect(find.text('Delete Log'), findsNothing);
  });

  testWidgets('shows the server error message when saving is rejected',
      (WidgetTester tester) async {
    await pumpCycleScreen(tester, handler: (options) {
      if (options.path == '/cycle/log') {
        return const MockDioResponse(422, {
          'detail': [
            {'msg': 'sleep_hours must be between 0 and 24'},
          ],
        });
      }
      return const MockDioResponse(200, {});
    });

    final l10n = AppLocalizations.of(
      tester.element(find.byType(CycleScreen)),
    )!;

    await tapVisible(tester, find.text(l10n.logLight));
    await tapVisible(
      tester,
      find.widgetWithText(ElevatedButton, 'Save Log'),
    );
    await tester.runAsync(
      () => Future.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pumpAndSettle();

    expect(find.text('sleep_hours must be between 0 and 24'), findsOneWidget);
    expect(find.text('Saved to your account'), findsNothing);
  });
}
