// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Rhythma';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get appPreferences => 'App Preferences';

  @override
  String get languagePreferences => 'Language Preferences';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get themeToggle => 'Theme toggle';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get cycleTrackingReminders => 'Cycle Tracking Reminders';

  @override
  String get medicineAlerts => 'Medicine Alerts';

  @override
  String get wellnessTips => 'Wellness Tips';

  @override
  String get securityPrivacyTitle => 'Security & Privacy';

  @override
  String get appPermissions => 'App Permissions';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get logOut => 'Log Out';

  @override
  String get logoutConfirmation =>
      'Are you sure you want to log out of Rhythma?';

  @override
  String get cancel => 'Cancel';

  @override
  String get loggedOutSuccess => 'Logged out successfully';

  @override
  String get selectLanguage => 'Select Language';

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
  String get homeGreeting => 'Namaste';

  @override
  String get homePhaseDesc => 'Day 14 · Ovulation phase';

  @override
  String get homeNextPeriod => 'NEXT PERIOD IN';

  @override
  String get homeDaysLabel => 'days';

  @override
  String get homeFertileWindow => 'Fertile window · ';

  @override
  String get homeHighEnergy => 'High energy';

  @override
  String get homeFertileWindowDisclaimer =>
      'This is an estimate based on your logged data, not medical or contraceptive advice.';

  @override
  String get homeAiTitle => 'RHYTHMA AI';

  @override
  String get homeAiSubtitle =>
      'Ask me anything about your body,\nin your language.';

  @override
  String get homeAiPrompt => 'Why are my periods irregular?';

  @override
  String get homeFeelingTitle => 'How are you feeling today?';

  @override
  String get homeLogAll => 'Log all';

  @override
  String get homeLogFlow => 'Flow';

  @override
  String get homeLogMood => 'Mood';

  @override
  String get homeLogSleep => 'Sleep';

  @override
  String get homeLogStress => 'Stress';

  @override
  String get homeWeeklyInsightLabel => 'WEEKLY INSIGHT';

  @override
  String get homeWeeklyInsightTitle =>
      'Your sleep improved 12% this week — your cycle may thank you.';

  @override
  String get homeWeeklyInsightDesc =>
      'Consistent rest before ovulation supports hormonal balance.';

  @override
  String get homeLearnTitle => 'Learn with Rhythma';

  @override
  String get homeLearnPcos => 'Understanding PCOS';

  @override
  String get homeLearnHormones => 'Hormones 101';

  @override
  String get homeLearnIron => 'Iron-rich foods';

  @override
  String get homeArticle => 'ARTICLE';

  @override
  String get homeFailedLoad => 'Failed to load dashboard';

  @override
  String get homeRetry => 'Retry';

  @override
  String get homeSleep => 'Sleep';

  @override
  String get homeComingSoon => 'Coming Soon';

  @override
  String homeUnderDevelopment(String topic) {
    return '$topic is currently under development.';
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
  String get homePrivacySecurity => 'Privacy & Security';

  @override
  String get homeOk => 'OK';

  @override
  String get cycleTrackerTitle => 'Cycle Tracker';

  @override
  String get cycleToday => 'Today';

  @override
  String get cyclePhasePeriod => 'Period';

  @override
  String get cyclePhaseFollicular => 'Follicular';

  @override
  String get cyclePhaseOvulation => 'Ovulation';

  @override
  String get cyclePhaseLuteal => 'Luteal';

  @override
  String get cyclePhaseLate => 'Late';

  @override
  String get logFor => 'Log for';

  @override
  String get logNone => 'None';

  @override
  String get logLight => 'Light';

  @override
  String get logMedium => 'Medium';

  @override
  String get logHeavy => 'Heavy';

  @override
  String get logEnergyLow => 'Low';

  @override
  String get logEnergyMid => 'Mid';

  @override
  String get logEnergyHigh => 'High';

  @override
  String get logSleep1 => '<5h';

  @override
  String get logSleep2 => '5-7h';

  @override
  String get logSleep3 => '7-9h';

  @override
  String get logSleep4 => '9h+';

  @override
  String get logSympCramps => 'Cramps';

  @override
  String get logSympHeadache => 'Headache';

  @override
  String get logSympBloating => 'Bloating';

  @override
  String get logSympAcne => 'Acne';

  @override
  String get logLabelEnergy => 'Energy';

  @override
  String get logLabelSymptoms => 'Symptoms';

  @override
  String get logToday => 'Log Today';

  @override
  String get logTitle => 'Log your day';

  @override
  String get logFlowIntensity => 'Flow Intensity';

  @override
  String get logMood => 'Mood';

  @override
  String get logSleepHours => 'Sleep Hours';

  @override
  String get logStressLevel => 'Stress Level';

  @override
  String get logSave => 'Save Log';

  @override
  String get logSympFatigue => 'Fatigue';

  @override
  String get logSympNausea => 'Nausea';

  @override
  String get logSympBackPain => 'Back Pain';

  @override
  String get assistantTitle => 'Rhythma Assistant';

  @override
  String get assistantSubtitle => 'Your private health companion';

  @override
  String get assistantInputHint => 'Ask anything about your health...';

  @override
  String assistantWelcome(String name) {
    return 'Hi $name 🌸 I\'m Rhythma, your private health companion. Ask me anything about your cycle, symptoms, or wellbeing — in English, Hindi, Marathi, or Tamil.';
  }

  @override
  String get assistantSug1 => 'Why are my periods irregular?';

  @override
  String get assistantSug2 => 'What causes severe cramps?';

  @override
  String get assistantSug3 => 'Is a 35-day cycle normal?';

  @override
  String get assistantSug4 => 'Foods that help with PMS';

  @override
  String get assistantSug5 => 'My periods are irregular — is this normal?';

  @override
  String get assistantDisclaimer =>
      'This assistant provides general wellness information only and is not a substitute for professional medical advice.';

  @override
  String get insightsTitle => 'Health Insights';

  @override
  String get insightsSubtitle => 'Last 90 days';

  @override
  String get insightsVar => 'Cycle Variability';

  @override
  String get insightsAvgCycle => 'Avg Cycle';

  @override
  String get insightsRegular => 'Regular';

  @override
  String get insightsModerate => 'Moderate';

  @override
  String get insightsTrendLabel => 'CYCLE LENGTH TREND';

  @override
  String get insightsStabilizing => 'Stabilizing';

  @override
  String get insightsHealthy => 'Healthy';

  @override
  String get insightsSymptomsLabel => 'Symptom patterns';

  @override
  String get insightsMoodSwings => 'Mood swings';

  @override
  String get insightsWellnessLabel => 'Wellness recommendations';

  @override
  String get insightsRec1 => 'Add iron-rich foods near period start';

  @override
  String get insightsRec2 => 'Try 10-minute yoga on luteal-phase days';

  @override
  String get insightsRec3 => 'Hydrate 2.5L during ovulation week';

  @override
  String get insightsDisclaimer =>
      'These insights are based on the information you log and are intended for personal tracking only. They are not a medical diagnosis and should not replace advice from a qualified healthcare professional.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileYearsOld => 'years old';

  @override
  String get profileCycleDay => 'Cycle Day';

  @override
  String get profileQuickStats => 'Quick Stats';

  @override
  String get profileAvgCycleLength => 'Avg Cycle Length';

  @override
  String get profileAvgBleeding => 'Avg Bleeding';

  @override
  String get profileAvgMentalHealth => 'Avg Mental Health';

  @override
  String get profileCycleVariability => 'Cycle Variability';

  @override
  String get profileLastCycleLength => 'Last Cycle Length';

  @override
  String get profileAccountSettings => 'Account Settings';

  @override
  String get profileEditInfo => 'Edit Profile Information';

  @override
  String get profileEmergencyContact => 'Medical Emergency Contact';

  @override
  String get profileAppSettings => 'App Settings';

  @override
  String get profileEditProfile => 'Edit Profile';

  @override
  String get profileName => 'Name';

  @override
  String get profileAge => 'Age';

  @override
  String get profileAvgCycleDays => 'Average Cycle Length (Days)';

  @override
  String get profileSaveChanges => 'Save Changes';

  @override
  String get profileNameEmptyError => 'Please enter a valid name';

  @override
  String get profileAddContact => 'Add Contact';

  @override
  String get profileEditContact => 'Edit Contact';

  @override
  String get profilePhone => 'Phone';

  @override
  String get profileSave => 'Save';

  @override
  String get profileEmergencyContactsTitle => 'Emergency Contacts';

  @override
  String get profileAddNew => 'Add New';

  @override
  String get profileNoContacts => 'No emergency contacts set up yet.';

  @override
  String get profileAgeInvalidError => 'Please enter a valid age';

  @override
  String get profileCycleInvalidError => 'Please enter a valid cycle length';

  @override
  String get profilePhoneInvalidError => 'Please enter a valid phone number';

  @override
  String get contactNameRequiredError => 'Contact name is required';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get onboardingAvatarOption => 'Avatar Option';

  @override
  String get navHome => 'Home';

  @override
  String get navCycle => 'Cycle';

  @override
  String get navAsk => 'Ask';

  @override
  String get navInsights => 'Insights';

  @override
  String get navYou => 'You';

  @override
  String get settingsHelpSupport => 'Help & Support';

  @override
  String get settingsContactUs => 'Contact Us / Report Bug';

  @override
  String get settingsContactDesc => 'Send an email to our support team';

  @override
  String get settingsEmailError =>
      'Could not open email app. Please email us at support@rhythma.com';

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
      'Your information stays on your device. We never share your data without your permission.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingDone => 'Get Started';

  @override
  String get onboardingStep1Title => 'Choose Your Language';

  @override
  String get onboardingStep1Subtitle =>
      'Select the language you are most comfortable with';

  @override
  String get onboardingStep2Title => 'Tell us about you';

  @override
  String get onboardingStep2Subtitle =>
      'This helps us personalise your experience';

  @override
  String get onboardingNameHint => 'Your name or nickname';

  @override
  String get onboardingNameLabel => 'Name';

  @override
  String get onboardingAgeLabel => 'Age';

  @override
  String get onboardingHeightLabel => 'Height (cm)';

  @override
  String get onboardingWeightLabel => 'Weight (kg)';

  @override
  String get onboardingAvatarLabel => 'Choose an Avatar';

  @override
  String get onboardingStep3Title => 'Your Cycle';

  @override
  String get onboardingStep3Subtitle =>
      'Help us understand your cycle — you can skip if unsure';

  @override
  String get onboardingLastPeriodLabel => 'Last Period Start Date';

  @override
  String get onboardingCycleLengthLabel => 'Average Cycle Length (days)';

  @override
  String get onboardingPeriodDurationLabel => 'Average Period Duration (days)';

  @override
  String get onboardingCycleRegularityLabel => 'Cycle Regularity';

  @override
  String get onboardingRegular => 'Regular';

  @override
  String get onboardingIrregular => 'Irregular';

  @override
  String get onboardingStep4Title => 'A Little More (Optional)';

  @override
  String get onboardingStep4Subtitle =>
      'Helps us suggest region-specific wellness tips';

  @override
  String get onboardingPhoneLabel => 'Phone Number (optional)';

  @override
  String get onboardingPhoneHint => 'e.g. +919876543210';

  @override
  String get onboardingCityLabel => 'City (optional)';

  @override
  String get onboardingStateLabel => 'State / PIN Code (optional)';

  @override
  String get onboardingStep5Title => 'Stay in the loop';

  @override
  String get onboardingStep5Subtitle =>
      'Enable notifications so Rhythma can remind you at the right time';

  @override
  String get onboardingEnableNotifications => 'Enable Cycle Reminders';

  @override
  String get onboardingNotificationsDesc =>
      'Get gentle reminders before your period and ovulation window';

  @override
  String get onboardingDataConsentLabel =>
      'I consent to storing my health data locally on this device';

  @override
  String get onboardingDataConsentRequired => 'Please accept to continue';

  @override
  String get onboardingNameRequired => 'Please enter your name';

  @override
  String get onboardingAgeInvalid => 'Please enter a valid age (10–120)';

  @override
  String get onboardingHeightInvalid =>
      'Please enter a valid height (50–250 cm)';

  @override
  String get onboardingWeightInvalid =>
      'Please enter a valid weight (20–300 kg)';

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
  String get ayurvedaWellnessTitle => 'Ayurveda-inspired wellness';

  @override
  String get ayurvedaDisclaimer =>
      'Educational information only. Ayurveda-inspired content is not medical advice, diagnosis, or treatment.';

  @override
  String get ayurvedaMenstrualTitle => 'Rest and reflection';

  @override
  String get ayurvedaMenstrualDescription =>
      'Ayurvedic traditions describe menstruation as a time that may be associated with rest, reflection, and gentle self-care.';

  @override
  String get ayurvedaFollicularTitle => 'Renewal and activity';

  @override
  String get ayurvedaFollicularDescription =>
      'Ayurvedic wellness traditions associate the post-menstrual period with renewal and gradually increasing activity.';

  @override
  String get ayurvedaOvulationTitle => 'Connection and balance';

  @override
  String get ayurvedaOvulationDescription =>
      'Some Ayurvedic traditions describe the middle of the cycle as a time associated with vitality and social connection.';

  @override
  String get ayurvedaLutealTitle => 'Grounding and routine';

  @override
  String get ayurvedaLutealDescription =>
      'Ayurvedic wellness traditions emphasize maintaining a calm routine and mindful self-care during the later part of the cycle.';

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
