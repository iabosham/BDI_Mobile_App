// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Business Development Institute';

  @override
  String get welcome => 'Welcome';

  @override
  String welcomeMessage(String appName) {
    return 'Welcome to $appName';
  }

  @override
  String get getStarted => 'Get Started';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'Enter your email address';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get home => 'Home';

  @override
  String get courses => 'Courses';

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get greetingMorning => 'Good Morning';

  @override
  String get greetingAfternoon => 'Good Afternoon';

  @override
  String get greetingEvening => 'Good Evening';

  @override
  String personalizedGreeting(String timeOfDay, String userName) {
    return 'Good $timeOfDay, $userName!';
  }

  @override
  String get continueWatching => 'Continue Watching';

  @override
  String get myCourses => 'My Courses';

  @override
  String get newCourses => 'New Courses';

  @override
  String get trending => 'Trending';

  @override
  String get recommendedForYou => 'Recommended for You';

  @override
  String get progress => 'Progress';

  @override
  String progressPercentage(int percentage) {
    return '$percentage% Complete';
  }

  @override
  String get certificate => 'Certificate';

  @override
  String get downloadCertificate => 'Download Certificate';

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String get next => 'Next';

  @override
  String get previous => 'Previous';

  @override
  String get complete => 'Complete';

  @override
  String get quiz => 'Quiz';

  @override
  String get results => 'Results';

  @override
  String get score => 'Score';

  @override
  String scoreDisplay(int score, int total) {
    return 'Score: $score/$total';
  }

  @override
  String get lesson => 'Lesson';

  @override
  String get lessons => 'Lessons';

  @override
  String lessonsCount(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lessons',
      one: 'Lesson',
    );
    return '$countString $_temp0';
  }

  @override
  String get duration => 'Duration';

  @override
  String durationFormat(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get instructor => 'Instructor';

  @override
  String get description => 'Description';

  @override
  String get requirements => 'Requirements';

  @override
  String get whatYouWillLearn => 'What You Will Learn';

  @override
  String get attendance => 'Attendance';

  @override
  String get scanQr => 'Scan QR Code';

  @override
  String get checkIn => 'Check In';

  @override
  String get checkOut => 'Check Out';

  @override
  String get present => 'Present';

  @override
  String get absent => 'Absent';

  @override
  String get late => 'Late';

  @override
  String get aiBusinessModelGenerator => 'AI Business Model Generator';

  @override
  String get partnershipDiscovery => 'Partnership Discovery';

  @override
  String get processOptimizer => 'Process Optimizer';

  @override
  String get marketIntelligence => 'Market Intelligence';

  @override
  String get negotiationSimulator => 'Negotiation Simulator';

  @override
  String get generate => 'Generate';

  @override
  String get analyze => 'Analyze';

  @override
  String get optimize => 'Optimize';

  @override
  String get simulate => 'Simulate';

  @override
  String get language => 'Language';

  @override
  String get notifications => 'Notifications';

  @override
  String get privacy => 'Privacy';

  @override
  String get termsAndConditions => 'Terms & Conditions';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get aboutApp => 'About App';

  @override
  String get version => 'Version';

  @override
  String versionNumber(String version) {
    return 'Version $version';
  }

  @override
  String get loading => 'Loading...';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get share => 'Share';

  @override
  String get search => 'Search';

  @override
  String get searchHint => 'Search for courses, instructors...';

  @override
  String get filter => 'Filter';

  @override
  String get sort => 'Sort';

  @override
  String get refresh => 'Refresh';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get required => 'Required';

  @override
  String get optional => 'Optional';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get invalidEmail => 'Please enter a valid email address';

  @override
  String passwordTooShort(int minLength) {
    return 'Password must be at least $minLength characters';
  }

  @override
  String get passwordsNotMatch => 'Passwords do not match';

  @override
  String get networkError =>
      'Network connection error. Please check your internet connection.';

  @override
  String get serverError => 'Server error occurred. Please try again later.';

  @override
  String get loginFailed => 'Login failed. Please check your credentials.';

  @override
  String get registrationFailed => 'Registration failed. Please try again.';

  @override
  String get businessModelCanvas => 'Business Model Canvas';

  @override
  String get marketAnalysis => 'Market Analysis';

  @override
  String get competitiveAnalysis => 'Competitive Analysis';

  @override
  String get partnershipStrategy => 'Partnership Strategy';

  @override
  String get negotiationSkills => 'Negotiation Skills';

  @override
  String get processMapping => 'Process Mapping';

  @override
  String get roiCalculation => 'ROI Calculation';

  @override
  String get marketEntry => 'Market Entry';
}
