# شاشة التعريف بالتطبيق (Onboarding)

## نظرة عامة
سلسلة من الشاشات التعريفية التي تقدم مميزات التطبيق للمستخدمين الجدد وتهيئهم لتجربة مثلى.

## التصميم المرئي

### الشاشة الأولى - مرحباً بكم
```
┌─────────────────────────────────────┐
│  [تخطي]                    ● ○ ○   │
│                                     │
│         📱 [رسم توضيحي]             │
│                                     │
│        مرحباً بك في                │
│      معهد تطوير الأعمال             │
│                                     │
│    تعلم مهارات تطوير الأعمال        │
│     من خبراء المجال والحصول         │
│        على شهادات معتمدة           │
│                                     │
│                [التالي >]          │
└─────────────────────────────────────┘
```

### الشاشة الثانية - التعلم الهجين
```
┌─────────────────────────────────────┐
│  [تخطي]                    ○ ● ○   │
│                                     │
│         🎓 [رسم توضيحي]             │
│                                     │
│        تعلم بالطريقة                │
│         التي تناسبك                │
│                                     │
│   • تعلم عبر الإنترنت في أي وقت     │
│   • حضور جلسات مباشرة في الحرم      │
│   • تفاعل مع المجتمع التعليمي        │
│                                     │
│                [التالي >]          │
└─────────────────────────────────────┘
```

### الشاشة الثالثة - المصادقة
```
┌─────────────────────────────────────┐
│  [تخطي]                    ○ ○ ●   │
│                                     │
│         🔐 [رسم توضيحي]             │
│                                     │
│         ابدأ رحلتك الآن             │
│                                     │
│    سجل الدخول للوصول إلى           │
│     دوراتك وتتبع تقدمك             │
│                                     │
│         [تسجيل الدخول]              │
│         [إنشاء حساب جديد]           │
│                                     │
│         [دخول كضيف]                │
└─────────────────────────────────────┘
```

## الوظائف التقنية

### Flutter Implementation
```dart
class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> pages = [
    OnboardingPage(
      title: "مرحباً بك في معهد تطوير الأعمال",
      description: "تعلم مهارات تطوير الأعمال من خبراء المجال",
      image: "assets/images/welcome.svg",
      backgroundColor: Color(0xFFF8FAFC),
    ),
    OnboardingPage(
      title: "تعلم بالطريقة التي تناسبك",
      description: "عبر الإنترنت أو في الحرم الجامعي",
      image: "assets/images/hybrid_learning.svg",
      backgroundColor: Color(0xFFEFF6FF),
    ),
    OnboardingPage(
      title: "ابدأ رحلتك الآن",
      description: "سجل الدخول للوصول إلى دوراتك",
      image: "assets/images/get_started.svg",
      backgroundColor: Color(0xFFFEF3C7),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // شريط علوي مع زر التخطي
          _buildTopBar(),

          // محتوى الصفحات
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: pages.length,
              itemBuilder: (context, index) {
                return _buildPage(pages[index]);
              },
            ),
          ),

          // مؤشرات الصفحات والأزرار
          _buildBottomSection(),
        ],
      ),
    );
  }
}
```

## عناصر التفاعل

### مؤشرات الصفحات
```dart
Widget _buildPageIndicators() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: List.generate(pages.length, (index) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        width: _currentPage == index ? 24 : 8,
        height: 8,
        decoration: BoxDecoration(
          color: _currentPage == index
            ? Theme.of(context).primaryColor
            : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(4),
        ),
      );
    }),
  );
}
```

### الحركات والانتقالات
- **التمرير الأفقي:** PageView مع smooth scrolling
- **مؤشرات متحركة:** AnimatedContainer للمؤشرات
- **انتقالات الصفحات:** Curve.easeInOut

## إدارة الحالات

### حفظ حالة Onboarding
```dart
class OnboardingService {
  static const String _onboardingKey = 'onboarding_completed';

  static Future<void> setOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }

  static Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? false;
  }
}
```

## التخصيص والمحتوى

### المحتوى النصي
- **العنوان الرئيسي:** خط Cairo Bold, 24px
- **الوصف:** خط Cairo Regular, 16px
- **دعم RTL كامل**

### الصور والرسوم
- **تنسيق:** SVG للجودة العالية
- **الحجم:** 300x200 px
- **الموقع:** `assets/images/onboarding/`

## اختبار تجربة المستخدم

### سيناريوهات الاستخدام
1. **المستخدم الجديد:** يمر عبر جميع الشاشات
2. **المستخدم المستعجل:** يضغط على "تخطي"
3. **العودة للخلف:** يمكن التنقل بين الشاشات

### قياس الفعالية
- نسبة إكمال الـ onboarding
- معدل النقر على "تخطي"
- الوقت المستغرق في كل شاشة

## إمكانية الوصول (Accessibility)

### دعم قارئ الشاشة
```dart
Semantics(
  label: "الصفحة ${_currentPage + 1} من ${pages.length}",
  child: PageView.builder(...),
)
```

### أحجام الخطوط
- دعم Dynamic Type في iOS
- دعم Font Scale في Android

## التحسينات المستقبلية

### الإضافات المخطط لها
- **فيديوهات قصيرة** بدلاً من الصور الثابتة
- **شخصنة المحتوى** حسب الملف الشخصي
- **اختبارات A/B** لتحسين معدلات التحويل

### التحليلات
- تتبع completion rate
- أماكن الخروج المبكر
- الوقت المستغرق في كل شاشة

---

**ملف التنفيذ:** `lib/screens/onboarding/onboarding_screen.dart`
**الملفات المساعدة:**
- `lib/models/onboarding_page.dart`
- `lib/services/onboarding_service.dart`
**التبعيات:** `shared_preferences`, `flutter_svg`