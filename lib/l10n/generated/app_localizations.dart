import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('ar'),
    Locale('en')
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Business Development Institute'**
  String get appTitle;

  /// Welcome message
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// Welcome message with app name
  ///
  /// In en, this message translates to:
  /// **'Welcome to {appName}'**
  String welcomeMessage(String appName);

  /// Button to start using the app
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// Login button and page title
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Register button and page title
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// Email input field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Email input field hint
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get emailHint;

  /// Password input field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Password input field hint
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// Confirm password field label
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// First name input field
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// Last name input field
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// Phone number input field
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// Forgot password link
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// Home navigation item
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Courses navigation item
  ///
  /// In en, this message translates to:
  /// **'Courses'**
  String get courses;

  /// Profile navigation item
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Settings navigation item
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Morning greeting
  ///
  /// In en, this message translates to:
  /// **'Good Morning'**
  String get greetingMorning;

  /// Afternoon greeting
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon'**
  String get greetingAfternoon;

  /// Evening greeting
  ///
  /// In en, this message translates to:
  /// **'Good Evening'**
  String get greetingEvening;

  /// Personalized greeting with time and name
  ///
  /// In en, this message translates to:
  /// **'Good {timeOfDay}, {userName}!'**
  String personalizedGreeting(String timeOfDay, String userName);

  /// Continue watching section
  ///
  /// In en, this message translates to:
  /// **'Continue Watching'**
  String get continueWatching;

  /// My courses section
  ///
  /// In en, this message translates to:
  /// **'My Courses'**
  String get myCourses;

  /// New courses section
  ///
  /// In en, this message translates to:
  /// **'New Courses'**
  String get newCourses;

  /// Trending courses section
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get trending;

  /// Personalized recommendations
  ///
  /// In en, this message translates to:
  /// **'Recommended for You'**
  String get recommendedForYou;

  /// Course progress
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// Progress percentage display
  ///
  /// In en, this message translates to:
  /// **'{percentage}% Complete'**
  String progressPercentage(int percentage);

  /// Certificate section
  ///
  /// In en, this message translates to:
  /// **'Certificate'**
  String get certificate;

  /// Download certificate button
  ///
  /// In en, this message translates to:
  /// **'Download Certificate'**
  String get downloadCertificate;

  /// Play video button
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// Pause video button
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// Next button
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Previous button
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// Complete button
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;

  /// Quiz section
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quiz;

  /// Results section
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get results;

  /// Quiz score
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// Score display format
  ///
  /// In en, this message translates to:
  /// **'Score: {score}/{total}'**
  String scoreDisplay(int score, int total);

  /// Single lesson
  ///
  /// In en, this message translates to:
  /// **'Lesson'**
  String get lesson;

  /// Multiple lessons
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get lessons;

  /// Lessons count with proper pluralization
  ///
  /// In en, this message translates to:
  /// **'{count} {count, plural, =1{Lesson} other{Lessons}}'**
  String lessonsCount(num count);

  /// Content duration
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// Duration format display
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String durationFormat(int hours, int minutes);

  /// Course instructor
  ///
  /// In en, this message translates to:
  /// **'Instructor'**
  String get instructor;

  /// Content description
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// Course requirements
  ///
  /// In en, this message translates to:
  /// **'Requirements'**
  String get requirements;

  /// Learning outcomes section
  ///
  /// In en, this message translates to:
  /// **'What You Will Learn'**
  String get whatYouWillLearn;

  /// Attendance section
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attendance;

  /// Scan QR code for attendance
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQr;

  /// Check in for attendance
  ///
  /// In en, this message translates to:
  /// **'Check In'**
  String get checkIn;

  /// Check out for attendance
  ///
  /// In en, this message translates to:
  /// **'Check Out'**
  String get checkOut;

  /// Present status
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get present;

  /// Absent status
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get absent;

  /// Late status
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get late;

  /// AI tool for generating business models
  ///
  /// In en, this message translates to:
  /// **'AI Business Model Generator'**
  String get aiBusinessModelGenerator;

  /// AI tool for finding partnerships
  ///
  /// In en, this message translates to:
  /// **'Partnership Discovery'**
  String get partnershipDiscovery;

  /// AI tool for optimizing processes
  ///
  /// In en, this message translates to:
  /// **'Process Optimizer'**
  String get processOptimizer;

  /// AI market intelligence tool
  ///
  /// In en, this message translates to:
  /// **'Market Intelligence'**
  String get marketIntelligence;

  /// AI negotiation simulator
  ///
  /// In en, this message translates to:
  /// **'Negotiation Simulator'**
  String get negotiationSimulator;

  /// Generate button for AI tools
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get generate;

  /// Analyze button
  ///
  /// In en, this message translates to:
  /// **'Analyze'**
  String get analyze;

  /// Optimize button
  ///
  /// In en, this message translates to:
  /// **'Optimize'**
  String get optimize;

  /// Simulate button
  ///
  /// In en, this message translates to:
  /// **'Simulate'**
  String get simulate;

  /// Language setting
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Notifications setting
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Privacy setting
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// Terms and conditions
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndConditions;

  /// Contact us option
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUs;

  /// About app section
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get aboutApp;

  /// App version
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// App version display
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionNumber(String version);

  /// Loading indicator text
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// Retry button
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Save button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Edit button
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Delete button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Share button
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// Search functionality
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Search input hint
  ///
  /// In en, this message translates to:
  /// **'Search for courses, instructors...'**
  String get searchHint;

  /// Filter button
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// Sort button
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// Refresh button
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// Close button
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// OK button
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// Yes button
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No button
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// Required field indicator
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// Optional field indicator
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// Required field validation message
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// Invalid email validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get invalidEmail;

  /// Password length validation
  ///
  /// In en, this message translates to:
  /// **'Password must be at least {minLength} characters'**
  String passwordTooShort(int minLength);

  /// Password confirmation validation
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsNotMatch;

  /// Network error message
  ///
  /// In en, this message translates to:
  /// **'Network connection error. Please check your internet connection.'**
  String get networkError;

  /// Server error message
  ///
  /// In en, this message translates to:
  /// **'Server error occurred. Please try again later.'**
  String get serverError;

  /// Login failure message
  ///
  /// In en, this message translates to:
  /// **'Login failed. Please check your credentials.'**
  String get loginFailed;

  /// Registration failure message
  ///
  /// In en, this message translates to:
  /// **'Registration failed. Please try again.'**
  String get registrationFailed;

  /// Business development concept
  ///
  /// In en, this message translates to:
  /// **'Business Model Canvas'**
  String get businessModelCanvas;

  /// Market analysis concept
  ///
  /// In en, this message translates to:
  /// **'Market Analysis'**
  String get marketAnalysis;

  /// Competitive analysis concept
  ///
  /// In en, this message translates to:
  /// **'Competitive Analysis'**
  String get competitiveAnalysis;

  /// Partnership strategy concept
  ///
  /// In en, this message translates to:
  /// **'Partnership Strategy'**
  String get partnershipStrategy;

  /// Negotiation skills concept
  ///
  /// In en, this message translates to:
  /// **'Negotiation Skills'**
  String get negotiationSkills;

  /// Process mapping concept
  ///
  /// In en, this message translates to:
  /// **'Process Mapping'**
  String get processMapping;

  /// Return on investment calculation
  ///
  /// In en, this message translates to:
  /// **'ROI Calculation'**
  String get roiCalculation;

  /// Market entry strategy
  ///
  /// In en, this message translates to:
  /// **'Market Entry'**
  String get marketEntry;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
