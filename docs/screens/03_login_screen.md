# شاشة تسجيل الدخول (Login Screen)

## نظرة عامة
شاشة تسجيل الدخول التي تدعم طرق متعددة للمصادقة بما في ذلك التسجيل التقليدي والاجتماعي مع SSO للشركات.

## التصميم المرئي

### الشاشة الرئيسية
```
┌─────────────────────────────────────┐
│  [← رجوع]                           │
│                                     │
│         🏢 معهد تطوير الأعمال        │
│            مرحباً بعودتك           │
│                                     │
│  ┌─────────────────────────────────┐ │
│  │ 📧 البريد الإلكتروني           │ │
│  └─────────────────────────────────┘ │
│                                     │
│  ┌─────────────────────────────────┐ │
│  │ 🔒 كلمة المرور        [👁]     │ │
│  └─────────────────────────────────┘ │
│                                     │
│  ☐ تذكرني    [نسيت كلمة المرور؟]    │
│                                     │
│       ┌───────────────────────┐     │
│       │    تسجيل الدخول      │     │
│       └───────────────────────┘     │
│                                     │
│          ── أو سجل بـ ──            │
│                                     │
│  [🔵 LinkedIn] [🔴 Google] [⚫ Apple]│
│                                     │
│       ليس لديك حساب؟                │
│         [إنشاء حساب جديد]           │
└─────────────────────────────────────┘
```

### الألوان والتصميم
- **اللون الأساسي:** #1E40AF (أزرق BDI)
- **لون النجاح:** #059669 (أخضر)
- **لون الخطأ:** #DC2626 (أحمر)
- **خلفية الحقول:** #F8FAFC
- **النص الرئيسي:** #1F2937
- **النص الثانوي:** #6B7280

## الوظائف التقنية

### Flutter Implementation
```dart
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildHeader(),
                SizedBox(height: 40),
                _buildEmailField(),
                SizedBox(height: 16),
                _buildPasswordField(),
                SizedBox(height: 16),
                _buildRememberMeRow(),
                SizedBox(height: 32),
                _buildLoginButton(),
                SizedBox(height: 24),
                _buildDivider(),
                SizedBox(height: 24),
                _buildSocialButtons(),
                Spacer(),
                _buildSignUpLink(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

## حقول الإدخال والتحقق

### حقل البريد الإلكتروني
```dart
Widget _buildEmailField() {
  return TextFormField(
    controller: _emailController,
    keyboardType: TextInputType.emailAddress,
    textDirection: TextDirection.ltr,
    decoration: InputDecoration(
      labelText: 'البريد الإلكتروني',
      prefixIcon: Icon(Icons.email_outlined),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      filled: true,
      fillColor: Colors.grey.shade50,
    ),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return 'يرجى إدخال البريد الإلكتروني';
      }
      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
        return 'يرجى إدخال بريد إلكتروني صحيح';
      }
      return null;
    },
  );
}
```

### حقل كلمة المرور
```dart
Widget _buildPasswordField() {
  return TextFormField(
    controller: _passwordController,
    obscureText: !_isPasswordVisible,
    decoration: InputDecoration(
      labelText: 'كلمة المرور',
      prefixIcon: Icon(Icons.lock_outline),
      suffixIcon: IconButton(
        icon: Icon(
          _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
        ),
        onPressed: () {
          setState(() {
            _isPasswordVisible = !_isPasswordVisible;
          });
        },
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      filled: true,
      fillColor: Colors.grey.shade50,
    ),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return 'يرجى إدخال كلمة المرور';
      }
      if (value.length < 8) {
        return 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
      }
      return null;
    },
  );
}
```

## أزرار التسجيل الاجتماعي

### LinkedIn Integration
```dart
Widget _buildLinkedInButton() {
  return SocialLoginButton(
    text: 'LinkedIn',
    icon: 'assets/icons/linkedin.svg',
    color: Color(0xFF0077B5),
    onPressed: () async {
      try {
        setState(() => _isLoading = true);
        await AuthService.signInWithLinkedIn();
        Navigator.pushReplacementNamed(context, '/home');
      } catch (e) {
        _showErrorSnackBar('فشل تسجيل الدخول عبر LinkedIn');
      } finally {
        setState(() => _isLoading = false);
      }
    },
  );
}
```

### Google Integration
```dart
Widget _buildGoogleButton() {
  return SocialLoginButton(
    text: 'Google',
    icon: 'assets/icons/google.svg',
    color: Color(0xFF4285F4),
    onPressed: () async {
      try {
        setState(() => _isLoading = true);
        final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
        if (googleUser != null) {
          await AuthService.signInWithGoogle(googleUser);
          Navigator.pushReplacementNamed(context, '/home');
        }
      } catch (e) {
        _showErrorSnackBar('فشل تسجيل الدخول عبر Google');
      } finally {
        setState(() => _isLoading = false);
      }
    },
  );
}
```

## معالجة الأخطاء

### رسائل الخطأ
```dart
void _showErrorSnackBar(String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(Icons.error_outline, color: Colors.white),
          SizedBox(width: 8),
          Text(message),
        ],
      ),
      backgroundColor: Colors.red.shade600,
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  );
}
```

### حالات الخطأ المختلفة
- **بيانات غير صحيحة:** عرض رسالة تحت الحقل
- **عدم وجود اتصال:** رسالة منبثقة للمحاولة لاحقاً
- **حساب محظور:** توجيه لصفحة الدعم
- **كثرة المحاولات:** عرض Captcha أو تأخير زمني

## الأمان والحماية

### تشفير البيانات
```dart
class SecureStorage {
  static const _storage = FlutterSecureStorage();

  static Future<void> saveCredentials(String email, String token) async {
    await _storage.write(key: 'email', value: email);
    await _storage.write(key: 'access_token', value: token);
  }

  static Future<void> saveRefreshToken(String refreshToken) async {
    await _storage.write(key: 'refresh_token', value: refreshToken);
  }
}
```

### حماية من هجمات Brute Force
```dart
class LoginAttemptService {
  static const int maxAttempts = 5;
  static const Duration lockoutDuration = Duration(minutes: 15);

  static Future<bool> canAttemptLogin(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final attempts = prefs.getInt('login_attempts_$email') ?? 0;
    final lastAttempt = prefs.getInt('last_attempt_$email') ?? 0;

    if (attempts >= maxAttempts) {
      final timeSinceLastAttempt = DateTime.now().millisecondsSinceEpoch - lastAttempt;
      return timeSinceLastAttempt > lockoutDuration.inMilliseconds;
    }

    return true;
  }
}
```

## تذكر المستخدم

### حفظ بيانات التسجيل
```dart
void _handleRememberMe() async {
  if (_rememberMe) {
    await SecureStorage.saveCredentials(
      _emailController.text,
      _authResponse.accessToken,
    );
    await SecureStorage.saveBiometricPreference(true);
  }
}
```

### التسجيل البيومتري
```dart
Future<bool> authenticateWithBiometrics() async {
  try {
    final LocalAuthentication localAuth = LocalAuthentication();

    final bool canCheckBiometrics = await localAuth.canCheckBiometrics;
    if (!canCheckBiometrics) return false;

    final bool didAuthenticate = await localAuth.authenticate(
      localizedFallbackTitle: 'يرجى إدخال كلمة المرور',
      biometricOnly: true,
    );

    return didAuthenticate;
  } catch (e) {
    return false;
  }
}
```

## SSO للشركات

### Microsoft Azure AD
```dart
Widget _buildEnterpriseLoginSection() {
  return Column(
    children: [
      Divider(),
      SizedBox(height: 16),
      Text('تسجيل دخول الموظفين'),
      SizedBox(height: 8),
      ElevatedButton.icon(
        icon: Icon(Icons.business),
        label: Text('تسجيل الدخول عبر شركتك'),
        onPressed: _handleEnterpriseLogin,
      ),
    ],
  );
}

void _handleEnterpriseLogin() async {
  // Microsoft Azure AD integration
  final result = await AzureAD.signIn(
    tenantId: 'your-tenant-id',
    clientId: 'your-client-id',
  );

  if (result.isSuccess) {
    await AuthService.signInWithAzureAD(result.accessToken);
    Navigator.pushReplacementNamed(context, '/home');
  }
}
```

## اختبار تجربة المستخدم

### سيناريوهات الاختبار
1. **تسجيل دخول ناجح:** التحقق من التوجه للشاشة الرئيسية
2. **بيانات خاطئة:** عرض رسالة خطأ مناسبة
3. **فقدان الاتصال:** عرض رسالة للمحاولة لاحقاً
4. **تذكر المستخدم:** عدم طلب البيانات مرة أخرى

### قياس الأداء
- وقت تحميل الشاشة
- وقت الاستجابة لطلب التسجيل
- معدل نجاح تسجيل الدخول

---

**ملف التنفيذ:** `lib/screens/auth/login_screen.dart`
**الملفات المساعدة:**
- `lib/services/auth_service.dart`
- `lib/widgets/social_login_button.dart`
- `lib/services/secure_storage.dart`
**التبعيات:**
- `flutter_secure_storage`
- `google_sign_in`
- `local_auth`
- `shared_preferences`