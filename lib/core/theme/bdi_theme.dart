import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// ثيم BDI المسطح الاحترافي - أبيض/أسود/صفراء
class BDITheme {

  /// الألوان الأساسية للتصميم المسطح
  static const Color primary = Color(0xFFFFD700);      // صفراء ذهبية
  static const Color primaryLight = Color(0xFFFFF176);  // صفراء فاتحة
  static const Color primaryDark = Color(0xFFFFC107);   // صفراء داكنة

  // الألوان المحايدة
  static const Color black = Color(0xFF000000);         // أسود خالص
  static const Color white = Color(0xFFFFFFFF);         // أبيض خالص
  static const Color grey50 = Color(0xFFFAFAFA);        // رمادي فاتح جداً
  static const Color grey100 = Color(0xFFF5F5F5);       // رمادي فاتح
  static const Color grey200 = Color(0xFFEEEEEE);       // رمادي فاتح متوسط
  static const Color grey300 = Color(0xFFE0E0E0);       // رمادي متوسط
  static const Color grey400 = Color(0xFFBDBDBD);       // رمادي
  static const Color grey500 = Color(0xFF9E9E9E);       // رمادي داكن متوسط
  static const Color grey600 = Color(0xFF757575);       // رمادي داكن
  static const Color grey700 = Color(0xFF616161);       // رمادي داكن أكثر
  static const Color grey800 = Color(0xFF424242);       // رمادي داكن جداً
  static const Color grey900 = Color(0xFF212121);       // رمادي أسود

  // ألوان الحالات (استخدام محدود)
  static const Color success = Color(0xFF4CAF50);       // أخضر للنجاح
  static const Color error = Color(0xFFE53E3E);         // أحمر للأخطاء
  static const Color warning = Color(0xFFFF9800);       // برتقالي للتحذير
  static const Color info = Color(0xFF2196F3);          // أزرق للمعلومات

  /// الثيم الفاتح المسطح
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      // اللون الأساسي
      primaryColor: primary,
      primaryColorLight: primaryLight,
      primaryColorDark: primaryDark,

      // نظام الألوان
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: black,
        surface: white,
        background: white,
        error: error,
        onPrimary: black,
        onSecondary: white,
        onSurface: black,
        onBackground: black,
        onError: white,
        brightness: Brightness.light,
      ),

      // خلفية التطبيق
      scaffoldBackgroundColor: white,
      canvasColor: white,

      // شريط التطبيق
      appBarTheme: const AppBarTheme(
        backgroundColor: white,
        foregroundColor: black,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: TextStyle(
          color: black,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          fontFamily: 'Cairo', // سيتم تحديدها ديناميكياً
        ),
        iconTheme: IconThemeData(
          color: black,
          size: 24,
        ),
      ),

      // الأزرار المرفوعة
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: black,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // الأزرار المحددة
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: black,
          elevation: 0,
          shadowColor: Colors.transparent,
          side: const BorderSide(color: grey300, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // الأزرار النصية
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: black,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // حقول الإدخال
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: white,
        hintStyle: const TextStyle(
          color: grey600,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        labelStyle: const TextStyle(
          color: grey700,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: grey300, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: grey300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: black, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: error, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: error, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),

      // البطاقات
      cardTheme: CardTheme(
        color: white,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: grey300, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),

      // شريط التنقل السفلي
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: white,
        selectedItemColor: primary,
        unselectedItemColor: grey600,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ),

      // الأيقونات
      iconTheme: const IconThemeData(
        color: grey700,
        size: 24,
      ),

      // الفاصل
      dividerTheme: const DividerThemeData(
        color: grey300,
        thickness: 1,
        space: 1,
      ),

      // مؤشرات التقدم
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: grey200,
        circularTrackColor: grey200,
      ),

      // النوافذ المنبثقة
      dialogTheme: DialogTheme(
        backgroundColor: white,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: grey300, width: 1),
        ),
        titleTextStyle: const TextStyle(
          color: black,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        contentTextStyle: const TextStyle(
          color: grey700,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ),

      // الشرائح (Tabs)
      tabBarTheme: const TabBarTheme(
        labelColor: black,
        unselectedLabelColor: grey600,
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(color: primary, width: 2),
        ),
        labelStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
      ),

      // مفاتيح التبديل
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return black;
          }
          return grey400;
        }),
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primary;
          }
          return grey300;
        }),
      ),

      // مربعات التحديد
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primary;
          }
          return Colors.transparent;
        }),
        checkColor: MaterialStateProperty.all(black),
        side: const BorderSide(color: grey400, width: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2),
        ),
      ),

      // أزرار الراديو
      radioTheme: RadioThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primary;
          }
          return grey400;
        }),
      ),

      // المنزلقات
      sliderTheme: SliderThemeData(
        activeTrackColor: primary,
        inactiveTrackColor: grey300,
        thumbColor: black,
        overlayColor: primary.withOpacity(0.1),
        valueIndicatorColor: black,
        valueIndicatorTextStyle: const TextStyle(
          color: white,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),

      // النصوص
      textTheme: _buildTextTheme(),
    );
  }

  /// بناء نظام النصوص المسطح
  static TextTheme _buildTextTheme() {
    return const TextTheme(
      // العناوين الكبيرة
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: black,
        height: 1.2,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: black,
        height: 1.2,
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: black,
        height: 1.3,
      ),

      // العناوين المتوسطة
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: black,
        height: 1.3,
      ),
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: black,
        height: 1.4,
      ),
      titleSmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: black,
        height: 1.4,
      ),

      // النصوص الأساسية
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: black,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: grey900,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: grey600,
        height: 1.4,
      ),

      // تسميات العناصر
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: black,
        height: 1.4,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: grey700,
        height: 1.3,
      ),
      labelSmall: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: grey600,
        height: 1.2,
      ),
    );
  }

  /// حصول على ثيم مخصص حسب اللغة
  static ThemeData getLocalizedTheme(String languageCode) {
    final baseTheme = lightTheme;
    final fontFamily = languageCode == 'ar' ? 'Cairo' : 'Inter';

    return baseTheme.copyWith(
      textTheme: _buildLocalizedTextTheme(fontFamily),
      appBarTheme: baseTheme.appBarTheme.copyWith(
        titleTextStyle: baseTheme.appBarTheme.titleTextStyle?.copyWith(
          fontFamily: fontFamily,
        ),
      ),
    );
  }

  /// بناء نصوص مخصصة للغة
  static TextTheme _buildLocalizedTextTheme(String fontFamily) {
    final baseTextTheme = _buildTextTheme();

    return TextTheme(
      headlineLarge: baseTextTheme.headlineLarge?.copyWith(fontFamily: fontFamily),
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(fontFamily: fontFamily),
      headlineSmall: baseTextTheme.headlineSmall?.copyWith(fontFamily: fontFamily),
      titleLarge: baseTextTheme.titleLarge?.copyWith(fontFamily: fontFamily),
      titleMedium: baseTextTheme.titleMedium?.copyWith(fontFamily: fontFamily),
      titleSmall: baseTextTheme.titleSmall?.copyWith(fontFamily: fontFamily),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(fontFamily: fontFamily),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(fontFamily: fontFamily),
      bodySmall: baseTextTheme.bodySmall?.copyWith(fontFamily: fontFamily),
      labelLarge: baseTextTheme.labelLarge?.copyWith(fontFamily: fontFamily),
      labelMedium: baseTextTheme.labelMedium?.copyWith(fontFamily: fontFamily),
      labelSmall: baseTextTheme.labelSmall?.copyWith(fontFamily: fontFamily),
    );
  }

  /// أنماط نصوص مخصصة إضافية
  static const TextStyle buttonText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: black,
    height: 1.2,
  );

  static const TextStyle linkText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: black,
    decoration: TextDecoration.underline,
    height: 1.4,
  );

  static const TextStyle captionText = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: grey600,
    height: 1.3,
  );

  static const TextStyle overlineText = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: grey700,
    letterSpacing: 0.5,
    height: 1.2,
  );

  /// مسافات موحدة للتطبيق
  static const EdgeInsets paddingXS = EdgeInsets.all(4);
  static const EdgeInsets paddingSM = EdgeInsets.all(8);
  static const EdgeInsets paddingMD = EdgeInsets.all(16);
  static const EdgeInsets paddingLG = EdgeInsets.all(24);
  static const EdgeInsets paddingXL = EdgeInsets.all(32);

  /// حدود مدورة موحدة
  static const BorderRadius radiusXS = BorderRadius.all(Radius.circular(4));
  static const BorderRadius radiusSM = BorderRadius.all(Radius.circular(6));
  static const BorderRadius radiusMD = BorderRadius.all(Radius.circular(8));
  static const BorderRadius radiusLG = BorderRadius.all(Radius.circular(12));
  static const BorderRadius radiusXL = BorderRadius.all(Radius.circular(16));

  /// ظلال مسطحة (للاستخدام النادر جداً)
  static const List<BoxShadow> shadowSM = [
    BoxShadow(
      color: Color(0x08000000),
      offset: Offset(0, 1),
      blurRadius: 2,
    ),
  ];

  static const List<BoxShadow> shadowMD = [
    BoxShadow(
      color: Color(0x0A000000),
      offset: Offset(0, 2),
      blurRadius: 4,
    ),
  ];
}