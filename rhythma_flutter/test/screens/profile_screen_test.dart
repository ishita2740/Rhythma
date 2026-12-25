import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:rhythma/l10n/app_localizations.dart';
import 'package:rhythma/providers/locale_provider.dart';
import 'package:rhythma/providers/profile_provider.dart';
import 'package:rhythma/providers/theme_provider.dart';
import 'package:rhythma/screens/profile/profile_screen.dart';

import '../test_helpers/dio_mock_adapter.dart';
import '../test_helpers/local_storage_fixture.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await setUpLocalStorage();
    await seedCurrentUserId('test-user');
  });

  tearDown(() async {
    restoreDioAdapter();
    await tearDownLocalStorage(tempDir);
  });

  Map<String, dynamic> populatedDashboard() => {
        'cycle': {'day': 2, 'total': 28},
        'prediction': {'phase': 'period'},
        'insights': {
          'averageCycleLength': 28.0,
          'averageBleedingDuration': 5.0,
        },
        'cycleHistory': [
          {'start_date': '2026-01-01', 'cycle_length': 27},
          {'start_date': '2026-01-29', 'cycle_length': 31},
          {'start_date': '2026-02-27', 'cycle_length': 26},
        ],
      };

  void mockDashboard(
    Map<String, dynamic> dashboard, {
    int status = 200,
  }) {
    installMockDioAdapter((options) {
      if (options.path == '/dashboard') {
        return MockDioResponse(status, dashboard);
      }
      return const MockDioResponse(200, {});
    });
  }

  Future<void> pumpProfileScreen(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LocaleProvider()),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: ProfileScreen()),
          routes: {
            '/login': (_) => const Scaffold(body: Text('Login Screen')),
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
      'shows dashes and no placeholder person when the account is empty',
      (WidgetTester tester) async {
    mockDashboard({});
    await pumpProfileScreen(tester);

    final l10n = AppLocalizations.of(
      tester.element(find.byType(ProfileScreen)),
    )!;

    expect(find.text('Aarya'), findsNothing);
    expect(find.text('28 ${l10n.profileYearsOld}'), findsNothing);
    expect(find.text(l10n.insightsNotEnoughData), findsOneWidget);
    expect(find.text('—'), findsWidgets);
  });

  testWidgets('renders seeded profile values and server dashboard values',
      (WidgetTester tester) async {
    await tester.runAsync(
      () => seedProfile('test-user', {
        'name': 'Mira',
        'age': 27,
        'cycle_length': 30,
      }),
    );
    mockDashboard(populatedDashboard());
    await pumpProfileScreen(tester);

    final l10n = AppLocalizations.of(
      tester.element(find.byType(ProfileScreen)),
    )!;

    expect(find.text('Mira'), findsOneWidget);
    expect(find.text('27 ${l10n.profileYearsOld}'), findsOneWidget);
    expect(find.text('30 ${l10n.homeDaysLabel}'), findsOneWidget);
    expect(find.text('5 ${l10n.homeDaysLabel}'), findsOneWidget);
    expect(find.text('±2 ${l10n.homeDaysLabel}'), findsOneWidget);
    expect(find.text('26 ${l10n.homeDaysLabel}'), findsOneWidget);
    expect(find.text('Cycle Day 2 • ${l10n.cyclePhasePeriod}'), findsOneWidget);

    // The obsolete MHS card must not come back.
    expect(find.text('85'), findsNothing);
    expect(find.text(l10n.profileAvgMentalHealth), findsNothing);
  });

  testWidgets('renders the server-computed late phase and no data state',
      (WidgetTester tester) async {
    mockDashboard({
      'cycle': {'day': 35, 'total': 28},
      'prediction': {'phase': 'late'},
      'insights': {
        'averageCycleLength': 28.0,
        'averageBleedingDuration': 4.5,
      },
      'cycleHistory': [
        {'start_date': '2026-01-01', 'cycle_length': 28},
      ],
    });
    await pumpProfileScreen(tester);

    final l10n = AppLocalizations.of(
      tester.element(find.byType(ProfileScreen)),
    )!;

    expect(find.text('Cycle Day 35 • Late'), findsOneWidget);
    // Fewer than two cycles cannot produce a variability figure.
    expect(find.text('±0 ${l10n.homeDaysLabel}'), findsNothing);
    expect(find.text('28 ${l10n.homeDaysLabel}'), findsNWidgets(2));
    expect(find.text('4.5 ${l10n.homeDaysLabel}'), findsOneWidget);
  });

  testWidgets('shows an error card and dashes when the dashboard fails',
      (WidgetTester tester) async {
    await tester.runAsync(
      () => seedProfile('test-user', {
        'name': 'Mira',
        'age': 27,
        'cycle_length': 30,
      }),
    );
    mockDashboard({}, status: 500);
    await pumpProfileScreen(tester);

    final l10n = AppLocalizations.of(
      tester.element(find.byType(ProfileScreen)),
    )!;

    expect(find.textContaining('Failed to load insights'), findsOneWidget);
    expect(find.text(l10n.homeRetry), findsOneWidget);
    expect(find.text('Mira'), findsOneWidget);
    expect(find.text('—'), findsWidgets);
  });
}
