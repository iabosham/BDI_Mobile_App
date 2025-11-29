# نظام التصميم المحدث - BDI Mobile App

## 🎨 فلسفة التصميم الجديدة

### المفهوم الأساسي
تصميم **مسطح تماماً** يركز على البساطة والوضوح مع استخدام محدود للألوان:
- **الأساس:** أبيض وأسود
- **اللمسة المميزة:** صفراء بسيطة وذكية
- **بدون:** ظلال، تجسيم، أو عمق بصري
- **الهدف:** تجربة نظيفة ومهنية

---

## 🌈 نظام الألوان

### الألوان الأساسية

```dart
class BDIColors {
  // الألوان الأساسية
  static const Color primary = Color(0xFFFFD700);     // صفراء ذهبية
  static const Color primaryLight = Color(0xFFFFF176); // صفراء فاتحة
  static const Color primaryDark = Color(0xFFFFC107);  // صفراء داكنة

  // الألوان المحايدة
  static const Color black = Color(0xFF000000);        // أسود خالص
  static const Color white = Color(0xFFFFFFFF);        // أبيض خالص
  static const Color grey50 = Color(0xFFFAFAFA);       // رمادي فاتح جداً
  static const Color grey100 = Color(0xFFF5F5F5);      // رمادي فاتح
  static const Color grey300 = Color(0xFFE0E0E0);      // رمادي متوسط
  static const Color grey600 = Color(0xFF757575);      // رمادي داكن
  static const Color grey900 = Color(0xFF212121);      // رمادي داكن جداً

  // ألوان الحالات (محدودة الاستخدام)
  static const Color success = Color(0xFF4CAF50);      // أخضر للنجاح فقط
  static const Color error = Color(0xFFE53E3E);        // أحمر للأخطاء فقط
}
```

### قواعد استخدام الألوان

```dart
// ✅ الاستخدامات الصحيحة
Container(
  color: BDIColors.white,           // خلفيات
  child: Text(
    'النص',
    style: TextStyle(color: BDIColors.black), // النصوص
  ),
)

// عناصر التفاعل المهمة فقط
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: BDIColors.primary, // الصفراء للأزرار المهمة فقط
    foregroundColor: BDIColors.black,
    elevation: 0, // بدون ظلال
  ),
)

// ❌ تجنب هذه الاستخدامات
Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(...),    // ممنوع استخدام التدرجات
    boxShadow: [...],                 // ممنوع استخدام الظلال
    borderRadius: BorderRadius.circular(20), // تجنب الدوائر المفرطة
  ),
)
```

---

## 🔤 نظام الطباعة

### خطوط محددة

```dart
class BDITextStyles {
  static const String _fontFamilyArabic = 'Cairo';
  static const String _fontFamilyEnglish = 'Inter';

  // العناوين
  static TextStyle get heading1 => TextStyle(
    fontFamily: _getCurrentFontFamily(),
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: BDIColors.black,
    height: 1.2,
  );

  static TextStyle get heading2 => TextStyle(
    fontFamily: _getCurrentFontFamily(),
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: BDIColors.black,
    height: 1.3,
  );

  static TextStyle get heading3 => TextStyle(
    fontFamily: _getCurrentFontFamily(),
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: BDIColors.black,
    height: 1.4,
  );

  // النصوص العادية
  static TextStyle get bodyLarge => TextStyle(
    fontFamily: _getCurrentFontFamily(),
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: BDIColors.black,
    height: 1.5,
  );

  static TextStyle get bodyMedium => TextStyle(
    fontFamily: _getCurrentFontFamily(),
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: BDIColors.grey900,
    height: 1.5,
  );

  static TextStyle get bodySmall => TextStyle(
    fontFamily: _getCurrentFontFamily(),
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: BDIColors.grey600,
    height: 1.4,
  );

  // النصوص التفاعلية
  static TextStyle get buttonText => TextStyle(
    fontFamily: _getCurrentFontFamily(),
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: BDIColors.black,
  );

  static TextStyle get linkText => TextStyle(
    fontFamily: _getCurrentFontFamily(),
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: BDIColors.black,
    decoration: TextDecoration.underline,
  );
}
```

---

## 🎛️ نظام الترجمة والتدويل

### إعداد المكتبات

```yaml
# pubspec.yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  intl: ^0.18.1
  easy_localization: ^3.0.3
  shared_preferences: ^2.2.2

flutter:
  generate: true
  assets:
    - assets/translations/
```

### ملفات الترجمة

```json
// assets/translations/ar.json
{
  "app_name": "معهد تطوير الأعمال",
  "welcome": "مرحباً بك",
  "login": "تسجيل الدخول",
  "register": "إنشاء حساب",
  "email": "البريد الإلكتروني",
  "password": "كلمة المرور",
  "confirm_password": "تأكيد كلمة المرور",
  "forgot_password": "نسيت كلمة المرور؟",
  "home": "الرئيسية",
  "courses": "الدورات",
  "profile": "الملف الشخصي",
  "settings": "الإعدادات",
  "language": "اللغة",
  "notifications": "الإشعارات",
  "continue_watching": "متابعة المشاهدة",
  "my_courses": "دوراتي",
  "progress": "التقدم",
  "certificate": "الشهادة",
  "download": "تحميل",
  "play": "تشغيل",
  "pause": "إيقاف مؤقت",
  "next": "التالي",
  "previous": "السابق",
  "complete": "إكمال",
  "quiz": "اختبار",
  "results": "النتائج",
  "score": "النتيجة",
  "attendance": "الحضور",
  "scan_qr": "مسح رمز QR",
  "success": "نجح",
  "error": "خطأ",
  "loading": "جاري التحميل...",
  "retry": "إعادة المحاولة"
}
```

```json
// assets/translations/en.json
{
  "app_name": "Business Development Institute",
  "welcome": "Welcome",
  "login": "Login",
  "register": "Register",
  "email": "Email",
  "password": "Password",
  "confirm_password": "Confirm Password",
  "forgot_password": "Forgot Password?",
  "home": "Home",
  "courses": "Courses",
  "profile": "Profile",
  "settings": "Settings",
  "language": "Language",
  "notifications": "Notifications",
  "continue_watching": "Continue Watching",
  "my_courses": "My Courses",
  "progress": "Progress",
  "certificate": "Certificate",
  "download": "Download",
  "play": "Play",
  "pause": "Pause",
  "next": "Next",
  "previous": "Previous",
  "complete": "Complete",
  "quiz": "Quiz",
  "results": "Results",
  "score": "Score",
  "attendance": "Attendance",
  "scan_qr": "Scan QR",
  "success": "Success",
  "error": "Error",
  "loading": "Loading...",
  "retry": "Retry"
}
```

### إعداد الترجمة الرئيسي

```dart
// lib/main.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: Locale('ar'),
      startLocale: Locale('ar'),
      child: BDIApp(),
    ),
  );
}

class BDIApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'app_name'.tr(),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: BDITheme.lightTheme,
      home: SplashScreen(),
    );
  }
}
```

---

## 🔄 مفتاح تبديل اللغة

### التصميم والوظيفة

```dart
class LanguageToggle extends StatefulWidget {
  @override
  _LanguageToggleState createState() => _LanguageToggleState();
}

class _LanguageToggleState extends State<LanguageToggle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  bool get isArabic => context.locale.languageCode == 'ar';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 200),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    if (isArabic) {
      _controller.value = 1.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleLanguage,
      child: Container(
        width: 60,
        height: 30,
        decoration: BoxDecoration(
          color: BDIColors.grey300,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          children: [
            // الخلفية النشطة
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Positioned(
                  left: _animation.value * 30,
                  right: (1 - _animation.value) * 30,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: BDIColors.primary,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                );
              },
            ),
            // النصوص
            Positioned(
              left: 5,
              top: 5,
              bottom: 5,
              width: 20,
              child: Center(
                child: Text(
                  'EN',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: isArabic ? BDIColors.grey600 : BDIColors.black,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 5,
              top: 5,
              bottom: 5,
              width: 20,
              child: Center(
                child: Text(
                  'ع',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isArabic ? BDIColors.black : BDIColors.grey600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleLanguage() async {
    final newLocale = isArabic ? Locale('en') : Locale('ar');
    await context.setLocale(newLocale);

    if (isArabic) {
      _controller.animateTo(0.0);
    } else {
      _controller.animateTo(1.0);
    }

    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

---

## 📱 مكونات التصميم المسطح

### الأزرار

```dart
class BDIButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final BDIButtonType type;
  final bool fullWidth;

  const BDIButton({
    required this.text,
    required this.onPressed,
    this.type = BDIButtonType.primary,
    this.fullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _getBackgroundColor(),
          foregroundColor: _getTextColor(),
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: _getBorderSide(),
          ),
        ),
        child: Text(
          text,
          style: BDITextStyles.buttonText.copyWith(
            color: _getTextColor(),
          ),
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    switch (type) {
      case BDIButtonType.primary:
        return BDIColors.primary;
      case BDIButtonType.secondary:
        return BDIColors.white;
      case BDIButtonType.text:
        return Colors.transparent;
    }
  }

  Color _getTextColor() {
    switch (type) {
      case BDIButtonType.primary:
        return BDIColors.black;
      case BDIButtonType.secondary:
        return BDIColors.black;
      case BDIButtonType.text:
        return BDIColors.black;
    }
  }

  BorderSide _getBorderSide() {
    switch (type) {
      case BDIButtonType.primary:
        return BorderSide.none;
      case BDIButtonType.secondary:
        return BorderSide(color: BDIColors.grey300);
      case BDIButtonType.text:
        return BorderSide.none;
    }
  }
}

enum BDIButtonType { primary, secondary, text }
```

### بطاقات المحتوى

```dart
class BDICard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  const BDICard({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: BDIColors.white,
          border: Border.all(
            color: BDIColors.grey300,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: child,
      ),
    );
  }
}
```

### حقول الإدخال

```dart
class BDITextField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? errorText;

  const BDITextField({
    required this.label,
    required this.controller,
    this.hint,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: BDITextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: isPassword,
          keyboardType: keyboardType,
          style: BDITextStyles.bodyMedium,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: BDITextStyles.bodyMedium.copyWith(
              color: BDIColors.grey600,
            ),
            filled: true,
            fillColor: BDIColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: BDIColors.grey300,
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: BDIColors.grey300,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: BDIColors.black,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: BDIColors.error,
                width: 1,
              ),
            ),
            contentPadding: EdgeInsets.all(16),
          ),
        ),
        if (errorText != null) ...[
          SizedBox(height: 4),
          Text(
            errorText!,
            style: BDITextStyles.bodySmall.copyWith(
              color: BDIColors.error,
            ),
          ),
        ],
      ],
    );
  }
}
```

---

## 🌍 دعم RTL

### إعداد الاتجاهات

```dart
class BDITheme {
  static ThemeData get lightTheme {
    return ThemeData(
      fontFamily: _getCurrentFontFamily(),
      colorScheme: ColorScheme.fromSeed(
        seedColor: BDIColors.primary,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: BDIColors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: BDIColors.white,
        foregroundColor: BDIColors.black,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: BDITextStyles.heading3,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shadowColor: Colors.transparent,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  static String _getCurrentFontFamily() {
    // تحديد الخط حسب اللغة الحالية
    return 'Cairo'; // يمكن تطوير هذا ليكون ديناميكي
  }
}
```

### مساعدات RTL

```dart
class RTLHelper {
  static TextDirection getTextDirection(BuildContext context) {
    return context.locale.languageCode == 'ar'
        ? TextDirection.rtl
        : TextDirection.ltr;
  }

  static EdgeInsets getDirectionalPadding({
    double start = 0,
    double end = 0,
    double top = 0,
    double bottom = 0,
  }) {
    return EdgeInsetsDirectional.fromSTEB(start, top, end, bottom);
  }

  static BorderRadius getDirectionalBorderRadius({
    double topStart = 0,
    double topEnd = 0,
    double bottomStart = 0,
    double bottomEnd = 0,
  }) {
    return BorderRadiusDirectional.only(
      topStart: Radius.circular(topStart),
      topEnd: Radius.circular(topEnd),
      bottomStart: Radius.circular(bottomStart),
      bottomEnd: Radius.circular(bottomEnd),
    );
  }
}
```

---

## 📐 نظام المسافات

```dart
class BDISpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}
```

---

## 🎯 إرشادات الاستخدام

### ✅ الممارسات الصحيحة
1. استخدام الألوان الثلاثة الأساسية فقط
2. عدم إضافة ظلال أو تأثيرات بصرية
3. الحفاظ على التباعد المتسق
4. استخدام الخطوط المحددة فقط
5. دعم RTL في جميع العناصر

### ❌ الممارسات الخاطئة
1. إضافة ألوان خارج النظام المحدد
2. استخدام الظلال أو التدرجات
3. تجاهل دعم RTL
4. استخدام خطوط غير معتمدة
5. إنشاء مكونات مخصصة بدون اتباع النظام

---

**الإصدار:** 2.0
**آخر تحديث:** نوفمبر 2025
**النمط:** تصميم مسطح أبيض/أسود/صفراء مع دعم i18n كامل