import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Pashudrishti'**
  String get appTitle;

  /// No description provided for @livestockHealthMonitoring.
  ///
  /// In en, this message translates to:
  /// **'Livestock Health Monitoring'**
  String get livestockHealthMonitoring;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @dontHaveAccountRegister.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Register'**
  String get dontHaveAccountRegister;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @alreadyHaveAccountLogin.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Login'**
  String get alreadyHaveAccountLogin;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @hindiSupportComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Hindi language support coming soon'**
  String get hindiSupportComingSoon;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @mapApiKey.
  ///
  /// In en, this message translates to:
  /// **'Map API Key'**
  String get mapApiKey;

  /// No description provided for @addYourMapProviderApiKey.
  ///
  /// In en, this message translates to:
  /// **'Add your map provider API key'**
  String get addYourMapProviderApiKey;

  /// No description provided for @configured.
  ///
  /// In en, this message translates to:
  /// **'Configured'**
  String get configured;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @manageAlertsAndReminders.
  ///
  /// In en, this message translates to:
  /// **'Manage alerts and reminders'**
  String get manageAlertsAndReminders;

  /// No description provided for @darkModeLightMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode / Light Mode'**
  String get darkModeLightMode;

  /// No description provided for @switchAppAppearance.
  ///
  /// In en, this message translates to:
  /// **'Switch app appearance'**
  String get switchAppAppearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @changeAppLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change app language'**
  String get changeAppLanguage;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get aboutApp;

  /// No description provided for @appVersionAndDescription.
  ///
  /// In en, this message translates to:
  /// **'App version and description'**
  String get appVersionAndDescription;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// No description provided for @getSupportAndHelp.
  ///
  /// In en, this message translates to:
  /// **'Get support and help'**
  String get getSupportAndHelp;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @cases.
  ///
  /// In en, this message translates to:
  /// **'Cases'**
  String get cases;

  /// No description provided for @submitCase.
  ///
  /// In en, this message translates to:
  /// **'Submit Case'**
  String get submitCase;

  /// No description provided for @doctors.
  ///
  /// In en, this message translates to:
  /// **'Doctors'**
  String get doctors;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning'**
  String get goodMorning;

  /// No description provided for @recentCases.
  ///
  /// In en, this message translates to:
  /// **'Recent Cases'**
  String get recentCases;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @newHealthCase.
  ///
  /// In en, this message translates to:
  /// **'New Health Case'**
  String get newHealthCase;

  /// No description provided for @aiAssistant.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get aiAssistant;

  /// No description provided for @appointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get appointments;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @medicalReports.
  ///
  /// In en, this message translates to:
  /// **'Medical Reports'**
  String get medicalReports;

  /// No description provided for @viewAndManageReports.
  ///
  /// In en, this message translates to:
  /// **'View and manage your patient reports'**
  String get viewAndManageReports;

  /// No description provided for @totalReports.
  ///
  /// In en, this message translates to:
  /// **'Total Reports'**
  String get totalReports;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @noReportsFound.
  ///
  /// In en, this message translates to:
  /// **'No reports found'**
  String get noReportsFound;

  /// No description provided for @reportsAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Your generated reports will appear here.'**
  String get reportsAppearHere;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @totalCases.
  ///
  /// In en, this message translates to:
  /// **'Total Cases'**
  String get totalCases;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @resolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get resolved;

  /// No description provided for @nearbyDoctors.
  ///
  /// In en, this message translates to:
  /// **'Nearby Doctors'**
  String get nearbyDoctors;

  /// No description provided for @noCasesFound.
  ///
  /// In en, this message translates to:
  /// **'No cases found.'**
  String get noCasesFound;

  /// No description provided for @noAppointmentsFound.
  ///
  /// In en, this message translates to:
  /// **'No upcoming appointments'**
  String get noAppointmentsFound;

  /// No description provided for @totalAppointments.
  ///
  /// In en, this message translates to:
  /// **'Total Appointments'**
  String get totalAppointments;

  /// No description provided for @todaysAppointments.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Appointments'**
  String get todaysAppointments;

  /// No description provided for @yourAppointments.
  ///
  /// In en, this message translates to:
  /// **'Your Appointments'**
  String get yourAppointments;

  /// No description provided for @scheduleVisits.
  ///
  /// In en, this message translates to:
  /// **'Schedule your visits with farmers'**
  String get scheduleVisits;

  /// No description provided for @yourCases.
  ///
  /// In en, this message translates to:
  /// **'Your Cases'**
  String get yourCases;

  /// No description provided for @manageAndTrackCases.
  ///
  /// In en, this message translates to:
  /// **'Manage and track all your assigned cases'**
  String get manageAndTrackCases;

  /// No description provided for @searchPatient.
  ///
  /// In en, this message translates to:
  /// **'Search by patient name...'**
  String get searchPatient;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get inProgress;

  /// No description provided for @welcomeDoctor.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, Doctor!'**
  String get welcomeDoctor;

  /// No description provided for @performanceSummary.
  ///
  /// In en, this message translates to:
  /// **'Here\'s your performance summary for this week'**
  String get performanceSummary;

  /// No description provided for @assignedCases.
  ///
  /// In en, this message translates to:
  /// **'Assigned Cases'**
  String get assignedCases;

  /// No description provided for @pendingCases.
  ///
  /// In en, this message translates to:
  /// **'Pending Cases'**
  String get pendingCases;

  /// No description provided for @resolvedCases.
  ///
  /// In en, this message translates to:
  /// **'Resolved Cases'**
  String get resolvedCases;

  /// No description provided for @cureRate.
  ///
  /// In en, this message translates to:
  /// **'Cure Rate'**
  String get cureRate;

  /// No description provided for @viewCases.
  ///
  /// In en, this message translates to:
  /// **'View Cases'**
  String get viewCases;

  /// No description provided for @recentActivities.
  ///
  /// In en, this message translates to:
  /// **'Recent Activities'**
  String get recentActivities;

  /// No description provided for @latestInteractions.
  ///
  /// In en, this message translates to:
  /// **'Your latest interactions and updates'**
  String get latestInteractions;

  /// No description provided for @noRecentActivities.
  ///
  /// In en, this message translates to:
  /// **'No recent activities'**
  String get noRecentActivities;

  /// No description provided for @clinicalDetails.
  ///
  /// In en, this message translates to:
  /// **'Clinical Details'**
  String get clinicalDetails;

  /// No description provided for @animalType.
  ///
  /// In en, this message translates to:
  /// **'Animal Type'**
  String get animalType;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @fever.
  ///
  /// In en, this message translates to:
  /// **'Fever'**
  String get fever;

  /// No description provided for @appetite.
  ///
  /// In en, this message translates to:
  /// **'Appetite'**
  String get appetite;

  /// No description provided for @lesions.
  ///
  /// In en, this message translates to:
  /// **'Lesions'**
  String get lesions;

  /// No description provided for @additionalNotes.
  ///
  /// In en, this message translates to:
  /// **'Additional symptoms or notes'**
  String get additionalNotes;

  /// No description provided for @attachPhoto.
  ///
  /// In en, this message translates to:
  /// **'Attach Animal Photo'**
  String get attachPhoto;

  /// No description provided for @analyzeAndSubmit.
  ///
  /// In en, this message translates to:
  /// **'Analyze & Submit Case'**
  String get analyzeAndSubmit;

  /// No description provided for @updateSymptomsReanalyze.
  ///
  /// In en, this message translates to:
  /// **'Update Symptoms & Re-analyze'**
  String get updateSymptomsReanalyze;

  /// No description provided for @newAnimalCase.
  ///
  /// In en, this message translates to:
  /// **'New Animal'**
  String get newAnimalCase;

  /// No description provided for @updatingExistingCase.
  ///
  /// In en, this message translates to:
  /// **'Active case (Same animal) — update symptoms above or chat below'**
  String get updatingExistingCase;

  /// No description provided for @aiFollowUpChat.
  ///
  /// In en, this message translates to:
  /// **'AI Follow-up Chat'**
  String get aiFollowUpChat;

  /// No description provided for @aiChatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask about care, spread, medicine safety, or new symptoms'**
  String get aiChatSubtitle;

  /// No description provided for @askAiAboutDiagnosis.
  ///
  /// In en, this message translates to:
  /// **'Ask AI about this disease...'**
  String get askAiAboutDiagnosis;

  /// No description provided for @diagnosisReadyMsg.
  ///
  /// In en, this message translates to:
  /// **'AI diagnosis ready. Chat with AI below for follow-up questions!'**
  String get diagnosisReadyMsg;

  /// No description provided for @caseUpdatedMsg.
  ///
  /// In en, this message translates to:
  /// **'Same animal case updated and AI diagnosis refreshed!'**
  String get caseUpdatedMsg;

  /// No description provided for @updateSymptomsBtn.
  ///
  /// In en, this message translates to:
  /// **'Update Symptoms'**
  String get updateSymptomsBtn;

  /// No description provided for @differentAnimalBtn.
  ///
  /// In en, this message translates to:
  /// **'Different Animal'**
  String get differentAnimalBtn;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
