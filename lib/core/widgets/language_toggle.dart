import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// مكون تبديل اللغة الذكي مع تصميم مسطح احترافي
class LanguageToggle extends StatefulWidget {
  final Function(Locale)? onLanguageChanged;
  final double? width;
  final double? height;
  final bool showLabels;
  final bool hapticFeedback;

  const LanguageToggle({
    Key? key,
    this.onLanguageChanged,
    this.width = 80,
    this.height = 36,
    this.showLabels = true,
    this.hapticFeedback = true,
  }) : super(key: key);

  @override
  _LanguageToggleState createState() => _LanguageToggleState();
}

class _LanguageToggleState extends State<LanguageToggle>
    with SingleTickerProviderStateMixin {

  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<Color?> _colorAnimation;

  bool get _isArabic => Localizations.localeOf(context).languageCode == 'ar';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOutCubic,
    ));

    _colorAnimation = ColorTween(
      begin: BDIColors.grey300,
      end: BDIColors.primary,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    // تحديد الحالة الأولية
    if (_isArabic) {
      _animationController.value = 1.0;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // تحديث الأنيميشن عند تغيير اللغة من خارج المكون
    if (_isArabic && _animationController.value < 0.5) {
      _animationController.forward();
    } else if (!_isArabic && _animationController.value > 0.5) {
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: _toggleLanguage,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: BDIColors.grey100,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: BDIColors.grey300,
            width: 1,
          ),
        ),
        child: Stack(
          children: [
            // الخلفية المتحركة
            AnimatedBuilder(
              animation: _slideAnimation,
              builder: (context, child) {
                return Positioned(
                  left: _getSliderPosition(),
                  top: 2,
                  bottom: 2,
                  width: (widget.width! - 4) / 2,
                  child: AnimatedBuilder(
                    animation: _colorAnimation,
                    builder: (context, child) {
                      return Container(
                        decoration: BoxDecoration(
                          color: _colorAnimation.value,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            // Shadow مسطح جداً للتمييز فقط
                            BoxShadow(
                              color: BDIColors.black.withOpacity(0.05),
                              offset: const Offset(0, 1),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),

            // النصوص والعلامات
            Row(
              children: [
                _buildLanguageOption(
                  'EN',
                  '🇺🇸',
                  !_isArabic,
                  () => _switchToLanguage(const Locale('en', 'US')),
                ),
                _buildLanguageOption(
                  'عر',
                  '🇸🇦',
                  _isArabic,
                  () => _switchToLanguage(const Locale('ar', 'SA')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(
    String text,
    String flag,
    bool isSelected,
    VoidCallback onTap
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: widget.height,
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? BDIColors.black : BDIColors.grey600,
                fontFamily: _getFontFamily(text == 'عر'),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.showLabels) ...[
                    Text(flag),
                    const SizedBox(width: 2),
                  ],
                  Text(text),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  double _getSliderPosition() {
    final containerWidth = widget.width! - 4;
    final sliderWidth = containerWidth / 2;
    return _slideAnimation.value * sliderWidth + 2;
  }

  String _getFontFamily(bool isArabic) {
    return isArabic ? 'Cairo' : 'Inter';
  }

  void _toggleLanguage() {
    _switchToLanguage(_isArabic
        ? const Locale('en', 'US')
        : const Locale('ar', 'SA'));
  }

  void _switchToLanguage(Locale newLocale) async {
    if (widget.hapticFeedback) {
      HapticFeedback.lightImpact();
    }

    final currentLocale = Localizations.localeOf(context);
    if (currentLocale.languageCode == newLocale.languageCode) return;

    // تشغيل الأنيميشن
    if (newLocale.languageCode == 'ar') {
      await _animationController.forward();
    } else {
      await _animationController.reverse();
    }

    // إشعار المكون الأب
    widget.onLanguageChanged?.call(newLocale);

    // حفظ اللغة في التفضيلات
    await _saveLanguagePreference(newLocale);
  }

  Future<void> _saveLanguagePreference(Locale locale) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('selected_language', locale.languageCode);
      await prefs.setString('selected_country', locale.countryCode ?? '');
    } catch (e) {
      debugPrint('Error saving language preference: $e');
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}

/// ألوان BDI للتصميم المسطح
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

/// مساعدات الاتجاه والترجمة
extension LocaleExtension on BuildContext {
  bool get isRTL => Localizations.localeOf(this).languageCode == 'ar';

  String get currentLanguageCode => Localizations.localeOf(this).languageCode;

  TextDirection get textDirection => isRTL
      ? TextDirection.rtl
      : TextDirection.ltr;

  String get fontFamily => isRTL ? 'Cairo' : 'Inter';
}

/// مدير اللغة الذكي
class LanguageManager extends ChangeNotifier {
  static final LanguageManager _instance = LanguageManager._internal();
  factory LanguageManager() => _instance;
  LanguageManager._internal();

  Locale _currentLocale = const Locale('ar', 'SA');

  Locale get currentLocale => _currentLocale;

  bool get isArabic => _currentLocale.languageCode == 'ar';
  bool get isEnglish => _currentLocale.languageCode == 'en';

  TextDirection get textDirection => isArabic
      ? TextDirection.rtl
      : TextDirection.ltr;

  String get fontFamily => isArabic ? 'Cairo' : 'Inter';

  Future<void> initializeLanguage() async {
    final savedLocale = await _getSavedLocale();
    if (savedLocale != null) {
      _currentLocale = savedLocale;
    }
    notifyListeners();
  }

  Future<void> changeLanguage(Locale newLocale) async {
    if (_currentLocale.languageCode == newLocale.languageCode) return;

    _currentLocale = newLocale;
    await _saveLocale(newLocale);
    notifyListeners();
  }

  Future<Locale?> _getSavedLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final languageCode = prefs.getString('selected_language');
      final countryCode = prefs.getString('selected_country');

      if (languageCode != null) {
        return Locale(languageCode, countryCode);
      }
    } catch (e) {
      debugPrint('Error loading language preference: $e');
    }
    return null;
  }

  Future<void> _saveLocale(Locale locale) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('selected_language', locale.languageCode);
      await prefs.setString('selected_country', locale.countryCode ?? '');
    } catch (e) {
      debugPrint('Error saving language preference: $e');
    }
  }

  Locale toggleLanguage() {
    final newLocale = isArabic
        ? const Locale('en', 'US')
        : const Locale('ar', 'SA');
    changeLanguage(newLocale);
    return newLocale;
  }
}