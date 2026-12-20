// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appTitle => 'రిథ్మా (Rhythma)';

  @override
  String get settingsTitle => 'సెట్టింగ్‌లు';

  @override
  String get appPreferences => 'యాప్ ప్రాధాన్యతలు';

  @override
  String get languagePreferences => 'భాషా ప్రాధాన్యతలు';

  @override
  String get darkMode => 'డార్క్ మోడ్';

  @override
  String get themeToggle => 'థీమ్ మార్చండి';

  @override
  String get notificationsTitle => 'నోటిఫికేషన్‌లు';

  @override
  String get cycleTrackingReminders => 'రుతుక్రమ రిమైండర్‌లు';

  @override
  String get medicineAlerts => 'ఔషధ హెచ్చరికలు';

  @override
  String get wellnessTips => 'ఆరోగ్య చిట్కాలు';

  @override
  String get securityPrivacyTitle => 'భద్రత & గోప్యత';

  @override
  String get appPermissions => 'యాప్ అనుమతులు';

  @override
  String get privacyPolicy => 'గోప్యతా విధానం';

  @override
  String get logOut => 'లాగ్ అవుట్';

  @override
  String get logoutConfirmation =>
      'మీరు ఖచ్చితంగా రిథ్మా నుండి లాగ్ అవుట్ చేయాలనుకుంటున్నారా?';

  @override
  String get cancel => 'రద్దు చేయి';

  @override
  String get loggedOutSuccess => 'విజయవంతంగా లాగ్ అవుట్ చేయబడింది';

  @override
  String get selectLanguage => 'భాషను ఎంచుకోండి';

  @override
  String get langEnglish => 'English';

  @override
  String get langHindi => 'हिन्दी (Hindi)';

  @override
  String get langTamil => 'தமிழ் (Tamil)';

  @override
  String get langTelugu => 'తెలుగు (Telugu)';

  @override
  String get langMarathi => 'मराठी (Marathi)';

  @override
  String get homeGreeting => 'నమస్తే';

  @override
  String get homePhaseDesc => 'రోజు 14 · అండోత్సర్గ దశ';

  @override
  String get homeNextPeriod => 'తదుపరి రుతుక్రమం';

  @override
  String get homeDaysLabel => 'రోజులు';

  @override
  String get homeFertileWindow => 'సంతానోత్పత్తి విండో · ';

  @override
  String get homeHighEnergy => 'అధిక శక్తి';

  @override
  String get homeFertileWindowDisclaimer =>
      'ఇది మీరు నమోదు చేసిన డేటా ఆధారంగా ఒక అంచనా మాత్రమే, వైద్య లేదా గర్భనిరోధక సలహా కాదు.';

  @override
  String get homeAiTitle => 'రిథ్మా ఏఐ (Rhythma AI)';

  @override
  String get homeAiSubtitle =>
      'మీ శరీరం గురించి నన్ను ఏదైనా అడగండి,\nమీ భాషలో.';

  @override
  String get homeAiPrompt => 'నా రుతుక్రమం ఎందుకు క్రమం తప్పింది?';

  @override
  String get homeFeelingTitle => 'ఈ రోజు మీరు ఎలా భావిస్తున్నారు?';

  @override
  String get homeLogAll => 'అన్నీ లాగ్ చేయండి';

  @override
  String get homeLogFlow => 'ప్రవాహం';

  @override
  String get homeLogMood => 'మానసిక స్థితి';

  @override
  String get homeLogSleep => 'నిద్ర';

  @override
  String get homeLogStress => 'ఒత్తిడి';

  @override
  String get homeWeeklyInsightLabel => 'వారపు అంతర్దృష్టి';

  @override
  String get homeWeeklyInsightTitle =>
      'ఈ వారం మీ నిద్ర 12% మెరుగుపడింది - మీ రుతుక్రమం మీకు కృతజ్ఞతలు చెప్పవచ్చు.';

  @override
  String get homeWeeklyInsightDesc =>
      'అండోత్సర్గం ముందు స్థిరమైన విశ్రాంతి హార్మోన్ల సమతుల్యతకు మద్దతు ఇస్తుంది.';

  @override
  String get homeLearnTitle => 'రిథ్మాతో నేర్చుకోండి';

  @override
  String get homeLearnPcos => 'PCOS అర్థం చేసుకోవడం';

  @override
  String get homeLearnHormones => 'హార్మోన్లు 101';

  @override
  String get homeLearnIron => 'ఇనుము అధికంగా ఉండే ఆహారాలు';

  @override
  String get homeArticle => 'వ్యాసం';

  @override
  String get homeFailedLoad => 'డ్యాష్‌బోర్డ్‌ను లోడ్ చేయడం విఫలమైంది';

  @override
  String get homeRetry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get homeSleep => 'Sleep';

  @override
  String get homeComingSoon => 'త్వరలో';

  @override
  String homeUnderDevelopment(String topic) {
    return '$topic ప్రస్తుతం అభివృద్ధిలో ఉంది.';
  }

  @override
  String get homeErrorNetwork =>
      'Please check your internet connection and try again.';

  @override
  String get homeErrorAuth => 'Your session has expired. Please log in again.';

  @override
  String get homeErrorServer =>
      'Something went wrong on our end. Please try again later.';

  @override
  String get homeErrorGeneric => 'Unable to load data. Please try again.';

  @override
  String homeQuickLogTitle(String label) {
    return 'Log $label';
  }

  @override
  String homeQuickLogSaved(String label, String value) {
    return '$label logged: $value';
  }

  @override
  String get homePrivacySecurity => 'గోప్యత & భద్రత';

  @override
  String get homeOk => 'సరే';

  @override
  String get cycleTrackerTitle => 'సైకిల్ ట్రాకర్';

  @override
  String get cycleToday => 'Today';

  @override
  String get cyclePhasePeriod => 'రుతుక్రమం';

  @override
  String get cyclePhaseFollicular => 'ఫొలిక్యులర్';

  @override
  String get cyclePhaseOvulation => 'అండోత్సర్గం';

  @override
  String get cyclePhaseLuteal => 'లూటియల్';

  @override
  String get cyclePhaseLate => 'Late';

  @override
  String get logFor => 'లాగ్ చేయండి';

  @override
  String get logNone => 'ఏదీ లేదు';

  @override
  String get logLight => 'తక్కువ';

  @override
  String get logMedium => 'మధ్యస్థం';

  @override
  String get logHeavy => 'అధికం';

  @override
  String get logEnergyLow => 'తక్కువ';

  @override
  String get logEnergyMid => 'మధ్యస్థం';

  @override
  String get logEnergyHigh => 'అధికం';

  @override
  String get logSleep1 => '<5 గంటలు';

  @override
  String get logSleep2 => '5-7 గంటలు';

  @override
  String get logSleep3 => '7-9 గంటలు';

  @override
  String get logSleep4 => '9+ గంటలు';

  @override
  String get logSympCramps => 'నొప్పులు';

  @override
  String get logSympHeadache => 'తలనొప్పి';

  @override
  String get logSympBloating => 'ఉబ్బరం';

  @override
  String get logSympAcne => 'మొటిమలు';

  @override
  String get logLabelEnergy => 'శక్తి';

  @override
  String get logLabelSymptoms => 'లక్షణాలు';

  @override
  String get logToday => 'ఈ రోజు లాగ్ చేయండి';

  @override
  String get logTitle => 'మీ రోజును లాగ్ చేయండి';

  @override
  String get logFlowIntensity => 'ప్రవాహ తీవ్రత';

  @override
  String get logMood => 'మానసిక స్థితి';

  @override
  String get logSleepHours => 'నిద్ర గంటలు';

  @override
  String get logStressLevel => 'ఒత్తిడి స్థాయి';

  @override
  String get logSave => 'లాగ్‌ను భద్రపరుచు';

  @override
  String get logSympFatigue => 'అలసట';

  @override
  String get logSympNausea => 'వికారం';

  @override
  String get logSympBackPain => 'వెన్నునొప్పి';

  @override
  String get assistantTitle => 'రిథ్మా సహాయకుడు';

  @override
  String get assistantSubtitle => 'మీ వ్యక్తిగత ఆరోగ్య సహచరుడు';

  @override
  String get assistantInputHint => 'మీ ప్రశ్న అడగండి...';

  @override
  String assistantWelcome(String name) {
    return 'నమస్తే $name 🌸 నేను రిథ్మా, మీ వ్యక్తిగత ఆరోగ్య సహచరుడిని. మీ రుతుక్రమం, లక్షణాలు గురించి నన్ను ఏదైనా అడగండి — ఇంగ్లీష్, హిందీ, మరాఠీ లేదా తమిళంలో.';
  }

  @override
  String get assistantSug1 => 'నా రుతుక్రమం ఎందుకు క్రమం తప్పింది?';

  @override
  String get assistantSug2 => 'తీవ్రమైన నొప్పికి కారణం ఏమిటి?';

  @override
  String get assistantSug3 => '35 రోజుల చక్రం సాధారణమేనా?';

  @override
  String get assistantSug4 => 'PMS కు సహాయపడే ఆహారాలు';

  @override
  String get assistantSug5 => 'నా రుతుక్రమం క్రమం తప్పింది — ఇది సాధారణమేనా?';

  @override
  String get assistantDisclaimer =>
      'ఈ సహాయకుడు సాధారణ ఆరోగ్య సమాచారాన్ని మాత్రమే అందిస్తుంది మరియు వృత్తిపరమైన వైద్య సలహాకు ప్రత్యామ్నాయం కాదు.';

  @override
  String get insightsTitle => 'ఆరోగ్య అంతర్దృష్టులు';

  @override
  String get insightsSubtitle => 'గత 90 రోజులు';

  @override
  String get insightsVar => 'సైకిల్ వేరియబిలిటీ';

  @override
  String get insightsAvgCycle => 'సగటు చక్రం';

  @override
  String get insightsRegular => 'సాధారణ';

  @override
  String get insightsModerate => 'మితమైన';

  @override
  String get insightsTrendLabel => 'చక్రం పొడవు ట్రెండ్';

  @override
  String get insightsStabilizing => 'స్థిరపడుతోంది';

  @override
  String get insightsHealthy => 'ఆరోగ్యకరమైనది';

  @override
  String get insightsSymptomsLabel => 'లక్షణాల నమూనాలు';

  @override
  String get insightsMoodSwings => 'మూడ్ స్వింగ్స్';

  @override
  String get insightsWellnessLabel => 'ఆరోగ్య సిఫార్సులు';

  @override
  String get insightsRec1 =>
      'రుతుక్రమం ప్రారంభమయ్యే ముందు ఇనుము అధికంగా ఉండే ఆహారాలను జోడించండి';

  @override
  String get insightsRec2 => 'లూటియల్ దశ రోజులలో 10 నిమిషాల యోగా చేయండి';

  @override
  String get insightsRec3 => 'అండోత్సర్గం వారంలో 2.5L నీరు త్రాగండి';

  @override
  String get insightsDisclaimer =>
      'ఈ అంతర్దృష్టులు మీరు నమోదు చేసిన సమాచారంపై ఆధారపడి ఉంటాయి మరియు వ్యక్తిగత ట్రాకింగ్ కోసం మాత్రమే ఉద్దేశించబడ్డాయి. ఇది వైద్య నిర్ధారణ కాదు మరియు అర్హత కలిగిన వైద్య నిపుణుల సలహాకు ప్రత్యామ్నాయం కాదు.';

  @override
  String get profileTitle => 'ప్రొఫైల్';

  @override
  String get profileYearsOld => 'సంవత్సరాలు';

  @override
  String get profileCycleDay => 'సైకిల్ రోజు';

  @override
  String get profileQuickStats => 'శీఘ్ర గణాంకాలు';

  @override
  String get profileAvgCycleLength => 'సగటు చక్రం పొడవు';

  @override
  String get profileAvgBleeding => 'Avg Bleeding';

  @override
  String get profileAvgMentalHealth => 'సగటు మానసిక ఆరోగ్యం';

  @override
  String get profileCycleVariability => 'సైకిల్ వేరియబిలిటీ';

  @override
  String get profileLastCycleLength => 'చివరి చక్రం పొడవు';

  @override
  String get profileAccountSettings => 'ఖాతా సెట్టింగ్‌లు';

  @override
  String get profileEditInfo => 'ప్రొఫైల్ సమాచారాన్ని సవరించండి';

  @override
  String get profileEmergencyContact => 'వైద్య అత్యవసర పరిచయం';

  @override
  String get profileAppSettings => 'యాప్ సెట్టింగ్‌లు';

  @override
  String get profileEditProfile => 'ప్రొఫైల్‌ను సవరించండి';

  @override
  String get profileName => 'పేరు';

  @override
  String get profileAge => 'వయస్సు';

  @override
  String get profileAvgCycleDays => 'సగటు చక్రం పొడవు (రోజులు)';

  @override
  String get profileSaveChanges => 'మార్పులను భద్రపరుచు';

  @override
  String get profileNameEmptyError => 'Please enter a valid name';

  @override
  String get profileAddContact => 'పరిచయాన్ని జోడించండి';

  @override
  String get profileEditContact => 'పరిచయాన్ని సవరించండి';

  @override
  String get profilePhone => 'ఫోన్';

  @override
  String get profileSave => 'భద్రపరుచు';

  @override
  String get profileEmergencyContactsTitle => 'అత్యవసర పరిచయాలు';

  @override
  String get profileAddNew => 'కొత్తది జోడించండి';

  @override
  String get profileNoContacts =>
      'ఇంకా ఎటువంటి అత్యవసర పరిచయాలు సెటప్ చేయబడలేదు.';

  @override
  String get profileAgeInvalidError => 'దయచేసి సరైన వయస్సును నమోదు చేయండి';

  @override
  String get profileCycleInvalidError =>
      'దయచేసి సరైన రుతుచక్ర వ్యవధిని నమోదు చేయండి';

  @override
  String get profilePhoneInvalidError =>
      'దయచేసి సరైన ఫోన్ నంబర్‌ను నమోదు చేయండి';

  @override
  String get contactNameRequiredError => 'Contact name is required';

  @override
  String get edit => 'సవరించు';

  @override
  String get delete => 'తొలగించు';

  @override
  String get onboardingAvatarOption => 'అవతార్ ఎంపిక';

  @override
  String get navHome => 'హోమ్';

  @override
  String get navCycle => 'సైకిల్';

  @override
  String get navAsk => 'ఆస్క్';

  @override
  String get navInsights => 'విశ్లేషణలు';

  @override
  String get navYou => 'యూ';

  @override
  String get settingsHelpSupport => 'సహాయం మరియు మద్దతు';

  @override
  String get settingsContactUs => 'మమ్మల్ని సంప్రదించండి / బగ్‌ను నివేదించండి';

  @override
  String get settingsContactDesc => 'మా మద్దతు బృందానికి ఇమెయిల్ పంపండి';

  @override
  String get settingsEmailError =>
      'ఇమెయిల్ యాప్‌ను తెరవలేకపోయాము. దయచేసి మాకు support@rhythma.com లో ఇమెయిల్ చేయండి';

  @override
  String get settingsData => 'Data';

  @override
  String get settingsExportData => 'Export My Data';

  @override
  String get settingsExportDataDesc =>
      'Download your profile, contacts, and cycle logs as JSON';

  @override
  String get settingsExportSuccess => 'Data exported successfully';

  @override
  String get onboardingPrivacyNote =>
      'మీ సమాచారం మీ పరికరంలో మాత్రమే ఉంటుంది. మీ అనుమతి లేకుండా మేము ఎప్పుడూ మీ డేటాను పంచుకోము.';

  @override
  String get onboardingNext => 'తదుపరి';

  @override
  String get onboardingBack => 'వెనుక';

  @override
  String get onboardingSkip => 'దాటవేయి';

  @override
  String get onboardingDone => 'ప్రారంభించు';

  @override
  String get onboardingStep1Title => 'మీ భాషను ఎంచుకోండి';

  @override
  String get onboardingStep1Subtitle =>
      'మీకు అత్యంత సౌకర్యంగా అనిపించే భాషను ఎంచుకోండి';

  @override
  String get onboardingStep2Title => 'మీ గురించి చెప్పండి';

  @override
  String get onboardingStep2Subtitle =>
      'ఇది మీ అనుభవాన్ని వ్యక్తిగతీకరించడంలో మాకు సహాయపడుతుంది';

  @override
  String get onboardingNameHint => 'మీ పేరు లేదా మారుపేరు';

  @override
  String get onboardingNameLabel => 'పేరు';

  @override
  String get onboardingAgeLabel => 'వయసు';

  @override
  String get onboardingHeightLabel => 'ఎత్తు (సెమీ)';

  @override
  String get onboardingWeightLabel => 'బరువు (కిలో)';

  @override
  String get onboardingAvatarLabel => 'అవతార్ ఎంచుకోండి';

  @override
  String get onboardingStep3Title => 'మీ చక్రం';

  @override
  String get onboardingStep3Subtitle =>
      'మీ చక్రం గురించి చెప్పండి — తెలియకపోతే దాటవేయవచ్చు';

  @override
  String get onboardingLastPeriodLabel => 'చివరి ఋతుక్రమం ప్రారంభ తేదీ';

  @override
  String get onboardingCycleLengthLabel => 'సగటు చక్రం వ్యవధి (రోజులు)';

  @override
  String get onboardingPeriodDurationLabel => 'సగటు ఋతుక్రమం వ్యవధి (రోజులు)';

  @override
  String get onboardingCycleRegularityLabel => 'చక్రం క్రమబద్ధత';

  @override
  String get onboardingRegular => 'క్రమబద్ధం';

  @override
  String get onboardingIrregular => 'అక్రమం';

  @override
  String get onboardingStep4Title => 'కొంచెం ఇంకా (ఐచ్ఛికం)';

  @override
  String get onboardingStep4Subtitle => 'ప్రాంతీయ ఆరోగ్య చిట్కాల కోసం';

  @override
  String get onboardingPhoneLabel => 'ఫోన్ నంబర్ (ఐచ్ఛికం)';

  @override
  String get onboardingPhoneHint => 'e.g. +919876543210';

  @override
  String get onboardingCityLabel => 'నగరం (ఐచ్ఛికం)';

  @override
  String get onboardingStateLabel => 'రాష్ట్రం / పిన్ కోడ్ (ఐచ్ఛికం)';

  @override
  String get onboardingStep5Title => 'అప్‌డేట్‌గా ఉండండి';

  @override
  String get onboardingStep5Subtitle =>
      'Rhythma సరైన సమయంలో గుర్తు చేయడానికి నోటిఫికేషన్‌లను ప్రారంభించండి';

  @override
  String get onboardingEnableNotifications =>
      'చక్రం రిమైండర్‌లను ప్రారంభించండి';

  @override
  String get onboardingNotificationsDesc =>
      'ఋతుక్రమం మరియు అండోత్సర్గానికి ముందు సున్నితమైన రిమైండర్‌లు పొందండి';

  @override
  String get onboardingDataConsentLabel =>
      'ఈ పరికరంలో నా ఆరోగ్య డేటాను స్థానికంగా నిల్వ చేయడానికి నేను అంగీకరిస్తున్నాను';

  @override
  String get onboardingDataConsentRequired => 'కొనసాగించడానికి అంగీకరించండి';

  @override
  String get onboardingNameRequired => 'దయచేసి మీ పేరు నమోదు చేయండి';

  @override
  String get onboardingAgeInvalid =>
      'దయచేసి చెల్లుబాటు అయ్యే వయసు నమోదు చేయండి (10–120)';

  @override
  String get onboardingHeightInvalid =>
      'దయచేసి చెల్లుబాటు అయ్యే ఎత్తు నమోదు చేయండి (50–250 సెమీ)';

  @override
  String get onboardingWeightInvalid =>
      'దయచేసి చెల్లుబాటు అయ్యే బరువు నమోదు చేయండి (20–300 కిలో)';

  @override
  String get onboardingPhoneInvalid => 'Please enter a valid phone number';

  @override
  String get onboardingTapToSelectDate => 'Tap to select date';

  @override
  String get langGujarati => 'Gujarati';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountConfirmationDesc =>
      'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently removed.';

  @override
  String get accountDeletedSuccess => 'Account deleted successfully';

  @override
  String get smsErrorGeneric => 'Something went wrong. Please try again.';

  @override
  String get smsErrorEnterPhone => 'Please enter a phone number';

  @override
  String get smsErrorInvalidPhone =>
      'Please enter a valid phone number in E.164 format (e.g. +919876543210)';

  @override
  String get smsSuccessSaved => 'Settings saved successfully';

  @override
  String get smsErrorAddPhoneFirst => 'Please add a phone number first';

  @override
  String get smsSummaryMessage => 'Here\'s your Rhythma health summary...';

  @override
  String get smsSuccessSent => 'SMS sent successfully';

  @override
  String get smsErrorRateLimit =>
      'Too many requests. Please wait a moment and try again.';

  @override
  String get smsErrorSessionExpired =>
      'Your session has expired. Please log in again.';

  @override
  String get smsErrorNetwork =>
      'Network error. Please check your connection and try again.';

  @override
  String get smsScreenTitle => 'SMS Summaries';

  @override
  String get smsScreenSubtitle => 'Configure SMS summaries';

  @override
  String get smsInfoCardTitle => 'SMS Health Summaries';

  @override
  String get smsInfoCardBody =>
      'Receive a weekly summary of your cycle and health data via SMS. This is especially useful in low-data areas.';

  @override
  String get smsConfigTitle => 'Configuration';

  @override
  String get smsPhoneLabel => 'Phone Number';

  @override
  String get smsPhoneHint => '+91 9876543210';

  @override
  String get smsEnableWeekly => 'Enable weekly SMS summary';

  @override
  String get smsSaveSettings => 'Save Settings';

  @override
  String get smsSendSectionTitle => 'Send Now';

  @override
  String get smsSendRecipientPrefix => 'Sending to: ';

  @override
  String get smsSendNoPhone => 'Add a phone number to send summaries';

  @override
  String get smsSendButton => 'Send Summary Now';

  @override
  String get insightsNotEnoughData => 'Not enough data for insights yet';

  @override
  String get insightsNoSymptomsYet => 'No symptoms logged yet';

  @override
  String get insightsNotEnoughTrendData =>
      'Not enough cycle data for trend analysis';

  @override
  String insightsLoadError(String error) {
    return 'Failed to load insights: $error';
  }

  @override
  String get assistantAccessibilitySuggestedPrompt => 'Suggested prompt';

  @override
  String get assistantAccessibilityMessageInput => 'Message input';

  @override
  String get assistantAccessibilityMessageInputHint =>
      'Type your message and press send';

  @override
  String get assistantAccessibilitySendMessage => 'Send message';

  @override
  String get assistantAccessibilitySendMessageHint => 'Double tap to send';

  @override
  String get assistantAccessibilityTyping => 'Assistant is typing';

  @override
  String get languageSelectionError => 'Failed to save language preference';

  @override
  String get pleaseEnterPhoneNumber => 'Please enter your phone number';

  @override
  String get pleaseEnterValidPhoneNumber => 'Please enter a valid phone number';

  @override
  String get verificationFailed => 'Verification failed';

  @override
  String otpSentTo(String phoneNumber) {
    return 'OTP sent to $phoneNumber';
  }

  @override
  String get pleaseEnterOtp => 'Please enter the OTP';

  @override
  String get invalidOtp => 'Invalid OTP';

  @override
  String get failedToGetIdToken => 'Failed to get authentication token';

  @override
  String get welcomeToRhythma => 'Welcome to Rhythma';

  @override
  String get enterOtpSentToPhone => 'Enter the OTP sent to your phone';

  @override
  String get loginOrSignUpWithPhone =>
      'Login or sign up with your phone number';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get sendingOtp => 'Sending OTP...';

  @override
  String get getOtp => 'Get OTP';

  @override
  String get otp => 'OTP';

  @override
  String get verifying => 'Verifying...';

  @override
  String get verifyOtp => 'Verify OTP';

  @override
  String get useDifferentPhoneNumber => 'Use a different phone number';

  @override
  String get nudgeCompleteProfileTitle => 'Complete Your Profile';

  @override
  String get nudgeCompleteProfileBody =>
      'Please update your last period date with the exact day for more accurate predictions.';

  @override
  String get nudgeCompleteProfileAction => 'Complete Profile';

  @override
  String get nudgeCompleteProfileDismiss => 'Dismiss';

  @override
  String get cycleHistory => 'Cycle History';

  @override
  String get noLogsYet => 'No logs yet';

  @override
  String get dayCycle => 'Day cycle';

  @override
  String get ayurvedaWellnessTitle => 'ఆయుర్వేద ప్రేరిత ఆరోగ్య సమాచారం';

  @override
  String get ayurvedaDisclaimer =>
      'ఇది కేవలం విద్యాపరమైన సమాచారం మాత్రమే. ఆయుర్వేద ప్రేరిత సమాచారం వైద్య సలహా, నిర్ధారణ లేదా చికిత్సకు ప్రత్యామ్నాయం కాదు.';

  @override
  String get ayurvedaMenstrualTitle => 'విశ్రాంతి మరియు ఆత్మపరిశీలన';

  @override
  String get ayurvedaMenstrualDescription =>
      'ఆయుర్వేద సంప్రదాయాల ప్రకారం రుతుక్రమ సమయంలో విశ్రాంతి, ఆత్మపరిశీలన మరియు సున్నితమైన స్వీయ సంరక్షణకు ప్రాధాన్యం ఇవ్వాలని సూచిస్తాయి.';

  @override
  String get ayurvedaFollicularTitle => 'పునరుజ్జీవనం మరియు చురుకుదనం';

  @override
  String get ayurvedaFollicularDescription =>
      'ఆయుర్వేద ఆరోగ్య సంప్రదాయాలు రుతుక్రమం తర్వాతి దశను పునరుజ్జీవనం మరియు క్రమంగా చురుకుదనం పెంచుకునే సమయంగా వివరిస్తాయి.';

  @override
  String get ayurvedaOvulationTitle => 'సమతుల్యత మరియు అనుబంధం';

  @override
  String get ayurvedaOvulationDescription =>
      'కొన్ని ఆయుర్వేద సంప్రదాయాలు చక్రం మధ్య దశను ఉత్సాహం మరియు సామాజిక అనుబంధానికి అనుకూల సమయంగా పేర్కొంటాయి.';

  @override
  String get ayurvedaLutealTitle => 'స్థిరత్వం మరియు దినచర్య';

  @override
  String get ayurvedaLutealDescription =>
      'ఆయుర్వేద సంప్రదాయాలు చక్రం చివరి దశలో ప్రశాంతమైన దినచర్య మరియు జాగ్రత్తగా స్వీయ సంరక్షణకు ప్రాధాన్యం ఇస్తాయి.';

  @override
  String get logFlowVeryHeavy => 'Very Heavy';

  @override
  String get logFlowSpotting => 'Spotting';

  @override
  String get logSympSeverePain => 'Severe Pain';

  @override
  String get logSympFainting => 'Fainting';

  @override
  String get onboardingAgeHint => 'Enter your age';

  @override
  String get onboardingAgeRequired => 'Age is required';

  @override
  String get onboardingAgeUnit => 'years';

  @override
  String get onboardingApproximate => 'Approximate';

  @override
  String get onboardingDays => 'days';

  @override
  String get onboardingHeightHint => 'Enter your height';

  @override
  String get onboardingHeightRequired => 'Height is required';

  @override
  String get onboardingHeightUnit => 'cm';

  @override
  String get onboardingLastPeriodRequired => 'Last period date is required';

  @override
  String get onboardingNotSure => 'Not sure';

  @override
  String get onboardingWeightHint => 'Enter your weight';

  @override
  String get onboardingWeightRequired => 'Weight is required';

  @override
  String get onboardingWeightUnit => 'kg';

  @override
  String get logSaved => 'Log saved';

  @override
  String get logDeleted => 'Log deleted';

  @override
  String get logWaterIntake => 'Water Intake';

  @override
  String get logGlasses => 'glasses';

  @override
  String get logMedications => 'Medications';

  @override
  String get logAddMedication => 'Add medication';

  @override
  String get exportReportTitle => 'Export Health Report';

  @override
  String get exportReportSubtitle => 'Generate your health summary as a PDF';

  @override
  String get exportReportDialogTitle => 'Export Health Report';

  @override
  String get exportReportDialogSubtitle =>
      'Customize options for your shareable health summary';

  @override
  String get exportIncludeAiSummary => 'Include AI Health Summary';

  @override
  String get exportIncludeAiSummaryDesc =>
      'Uses Gemini AI to summarize recent cycle patterns. Requires internet.';

  @override
  String get exportIncludeEmergencyContacts => 'Include Emergency Contacts';

  @override
  String get exportIncludeEmergencyContactsDesc =>
      'Disabled by default to protect third-party contact privacy.';

  @override
  String get exportButton => 'Export PDF';

  @override
  String get exportReportSuccess => 'Health report generated successfully';

  @override
  String get exportReportFailed => 'Failed to generate report';

  @override
  String get exportGenerating => 'Generating report...';
}
