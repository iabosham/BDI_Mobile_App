// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'معهد تطوير الأعمال';

  @override
  String get welcome => 'مرحباً بك';

  @override
  String welcomeMessage(String appName) {
    return 'مرحباً بك في $appName';
  }

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailHint => 'أدخل عنوان بريدك الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get lastName => 'الاسم الأخير';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get home => 'الرئيسية';

  @override
  String get courses => 'الدورات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get settings => 'الإعدادات';

  @override
  String get greetingMorning => 'صباح الخير';

  @override
  String get greetingAfternoon => 'بعد الظهر الطيب';

  @override
  String get greetingEvening => 'مساء الخير';

  @override
  String personalizedGreeting(String timeOfDay, String userName) {
    return '$timeOfDay الطيب، $userName!';
  }

  @override
  String get continueWatching => 'متابعة المشاهدة';

  @override
  String get myCourses => 'دوراتي';

  @override
  String get newCourses => 'دورات جديدة';

  @override
  String get trending => 'الأكثر شيوعاً';

  @override
  String get recommendedForYou => 'موصى لك';

  @override
  String get progress => 'التقدم';

  @override
  String progressPercentage(int percentage) {
    return 'مكتمل $percentage%';
  }

  @override
  String get certificate => 'الشهادة';

  @override
  String get downloadCertificate => 'تحميل الشهادة';

  @override
  String get play => 'تشغيل';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get next => 'التالي';

  @override
  String get previous => 'السابق';

  @override
  String get complete => 'إكمال';

  @override
  String get quiz => 'اختبار';

  @override
  String get results => 'النتائج';

  @override
  String get score => 'النتيجة';

  @override
  String scoreDisplay(int score, int total) {
    return 'النتيجة: $score/$total';
  }

  @override
  String get lesson => 'درس';

  @override
  String get lessons => 'دروس';

  @override
  String lessonsCount(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString درس',
      many: '$countString درساً',
      few: '$countString دروس',
      two: 'درسان',
      one: 'درس واحد',
      zero: 'لا توجد دروس',
    );
    return '$countString $_temp0';
  }

  @override
  String get duration => 'المدة';

  @override
  String durationFormat(int hours, int minutes) {
    return '$hours ساعة و $minutes دقيقة';
  }

  @override
  String get instructor => 'المدرب';

  @override
  String get description => 'الوصف';

  @override
  String get requirements => 'المتطلبات';

  @override
  String get whatYouWillLearn => 'ما ستتعلمه';

  @override
  String get attendance => 'الحضور';

  @override
  String get scanQr => 'مسح رمز QR';

  @override
  String get checkIn => 'تسجيل الحضور';

  @override
  String get checkOut => 'تسجيل الانصراف';

  @override
  String get present => 'حاضر';

  @override
  String get absent => 'غائب';

  @override
  String get late => 'متأخر';

  @override
  String get aiBusinessModelGenerator => 'مولد نموذج الأعمال الذكي';

  @override
  String get partnershipDiscovery => 'اكتشاف الشراكات';

  @override
  String get processOptimizer => 'محسن العمليات';

  @override
  String get marketIntelligence => 'ذكاء السوق';

  @override
  String get negotiationSimulator => 'محاكي التفاوض';

  @override
  String get generate => 'إنشاء';

  @override
  String get analyze => 'تحليل';

  @override
  String get optimize => 'تحسين';

  @override
  String get simulate => 'محاكاة';

  @override
  String get language => 'اللغة';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get privacy => 'الخصوصية';

  @override
  String get termsAndConditions => 'الشروط والأحكام';

  @override
  String get contactUs => 'اتصل بنا';

  @override
  String get aboutApp => 'حول التطبيق';

  @override
  String get version => 'الإصدار';

  @override
  String versionNumber(String version) {
    return 'الإصدار $version';
  }

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get edit => 'تعديل';

  @override
  String get delete => 'حذف';

  @override
  String get share => 'مشاركة';

  @override
  String get search => 'بحث';

  @override
  String get searchHint => 'البحث عن دورات، مدربين...';

  @override
  String get filter => 'تصفية';

  @override
  String get sort => 'ترتيب';

  @override
  String get refresh => 'تحديث';

  @override
  String get close => 'إغلاق';

  @override
  String get ok => 'موافق';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get required => 'مطلوب';

  @override
  String get optional => 'اختياري';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get invalidEmail => 'يرجى إدخال عنوان بريد إلكتروني صحيح';

  @override
  String passwordTooShort(int minLength) {
    return 'يجب أن تحتوي كلمة المرور على $minLength أحرف على الأقل';
  }

  @override
  String get passwordsNotMatch => 'كلمات المرور غير متطابقة';

  @override
  String get networkError =>
      'خطأ في الاتصال بالشبكة. يرجى التحقق من اتصالك بالإنترنت.';

  @override
  String get serverError => 'حدث خطأ في الخادم. يرجى المحاولة مرة أخرى لاحقاً.';

  @override
  String get loginFailed => 'فشل تسجيل الدخول. يرجى التحقق من بيانات الاعتماد.';

  @override
  String get registrationFailed => 'فشل التسجيل. يرجى المحاولة مرة أخرى.';

  @override
  String get businessModelCanvas => 'نموذج الأعمال التجارية';

  @override
  String get marketAnalysis => 'تحليل السوق';

  @override
  String get competitiveAnalysis => 'التحليل التنافسي';

  @override
  String get partnershipStrategy => 'استراتيجية الشراكات';

  @override
  String get negotiationSkills => 'مهارات التفاوض';

  @override
  String get processMapping => 'خريطة العمليات';

  @override
  String get roiCalculation => 'حساب العائد على الاستثمار';

  @override
  String get marketEntry => 'دخول السوق';
}
