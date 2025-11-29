# شاشة بوابة الدفع (Payment Gateway)

## نظرة عامة
شاشة الدفع المتكاملة التي تدعم طرق الدفع المحلية المصرية مع خيارات التقسيط والدفع النقدي عبر فوري.

## التصميم المرئي

### شاشة اختيار طريقة الدفع
```
┌─────────────────────────────────────┐
│ [← رجوع] إتمام عملية الشراء          │
├─────────────────────────────────────┤
│ ┌─ ملخص الطلب ─────────────────────┐ │
│ │ 📚 شهادة محترف تطوير الأعمال      │ │
│ │ 💰 17,500 ج.م                   │ │
│ │ 🎯 خصم الطلاب: -500 ج.م          │ │
│ │ ═══════════════════════════       │ │
│ │ 💵 الإجمالي: 17,000 ج.م         │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌─ طرق الدفع ──────────────────────┐ │
│ │ ○ 💳 بطاقة ائتمان/خصم           │ │
│ │   Visa • Mastercard              │ │
│ │                                 │ │
│ │ ○ 📱 المحفظة الرقمية             │ │
│ │   فودافون كاش • اتصالات كاش       │ │
│ │                                 │ │
│ │ ● 💰 تقسيط                      │ │
│ │   ValU • Shahry • CIB           │ │
│ │   ━━━━ 6 أشهر بدون فوائد ━━━━    │ │
│ │                                 │ │
│ │ ○ 🏪 دفع نقدي عبر فوري          │ │
│ │   ادفع في أي منفذ فوري           │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌── تفاصيل التقسيط ─────────────────┐ │
│ │ 📊 قسط شهري: 2,833 ج.م         │ │
│ │ 📅 6 أشهر • 0% فوائد            │ │
│ │ 💡 أول قسط اليوم               │ │
│ └─────────────────────────────────┘ │
│                                     │
│        [🔒 متابعة الدفع الآمن]       │
│                                     │
│ 🔐 دفعاتك محمية بأعلى معايير الأمان │
└─────────────────────────────────────┘
```

### شاشة بطاقة الائتمان
```
┌─────────────────────────────────────┐
│ [← رجوع] بطاقة ائتمان              │
├─────────────────────────────────────┤
│                                     │
│ ┌─ معلومات البطاقة ────────────────┐ │
│ │                                 │ │
│ │ ┌─────────────────────────────┐   │ │
│ │ │ رقم البطاقة                 │   │ │
│ │ │ 1234 5678 9012 3456        │   │ │
│ │ └─────────────────────────────┘   │ │
│ │                                 │ │
│ │ ┌──────────────┐ ┌──────────────┐ │ │
│ │ │ MM/YY        │ │ CVV          │ │ │
│ │ │ 12/26        │ │ •••          │ │ │
│ │ └──────────────┘ └──────────────┘ │ │
│ │                                 │ │
│ │ ┌─────────────────────────────┐   │ │
│ │ │ اسم حامل البطاقة            │   │ │
│ │ │ AHMED MOHAMED              │   │ │
│ │ └─────────────────────────────┘   │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ☐ حفظ البطاقة للدفعات المستقبلية    │
│                                     │
│ ┌─ عنوان الفوترة ──────────────────┐ │
│ │ ☐ نفس العنوان المسجل            │ │
│ │ ☐ عنوان مختلف                   │ │
│ └─────────────────────────────────┘ │
│                                     │
│       [💳 ادفع 17,000 ج.م]         │
│                                     │
│ 🔒 معاملتك مشفرة بـ SSL 256-bit    │
└─────────────────────────────────────┘
```

### شاشة فوري (النقدي)
```
┌─────────────────────────────────────┐
│ [← رجوع] الدفع النقدي - فوري        │
├─────────────────────────────────────┤
│                                     │
│        📱 رمز الدفع جاهز           │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │         فوري للدفع              │ │
│ │                                 │ │
│ │       📋 987 654 321            │ │
│ │                                 │ │
│ │    [📋 نسخ الرمز] [📤 مشاركة]    │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ⏰ صالح لمدة 48 ساعة               │
│ 💰 المبلغ: 17,000 ج.م              │
│                                     │
│ ┌── خطوات الدفع ───────────────────┐ │
│ │ 1️⃣ اذهب لأي منفذ فوري          │ │
│ │ 2️⃣ قل "دفع فوري"               │ │
│ │ 3️⃣ أعط الرمز: 987654321         │ │
│ │ 4️⃣ ادفع المبلغ واحتفظ بالإيصال   │ │
│ └─────────────────────────────────┘ │
│                                     │
│ 🗺️ [البحث عن أقرب منفذ فوري]      │
│                                     │
│ ┌─ البدائل ─────────────────────────┐ │
│ │ • سوبر ماركت                    │ │
│ │ • صيدليات                       │ │
│ │ • محطات الوقود                  │ │
│ │ • مكاتب البريد                  │ │
│ └─────────────────────────────────┘ │
│                                     │
│     [🔄 تحديث حالة الدفع]           │
└─────────────────────────────────────┘
```

## التكامل التقني

### تكامل Paymob SDK
```dart
class PaymobService {
  static const String apiKey = 'YOUR_API_KEY';
  static const String integrationId = 'YOUR_INTEGRATION_ID';

  static Future<PaymentResult> processCardPayment({
    required double amount,
    required String currency,
    required CreditCard cardData,
    required BillingData billingData,
  }) async {
    try {
      // 1. الحصول على Authentication Token
      final authToken = await _getAuthToken();

      // 2. إنشاء Order
      final orderId = await _createOrder(authToken, amount, currency);

      // 3. الحصول على Payment Key
      final paymentKey = await _getPaymentKey(
        authToken,
        orderId,
        amount,
        billingData,
      );

      // 4. معالجة الدفع
      final result = await _processPayment(paymentKey, cardData);

      return PaymentResult.success(
        transactionId: result['id'].toString(),
        amount: amount,
        currency: currency,
      );

    } catch (e) {
      return PaymentResult.failure(
        error: e.toString(),
        errorCode: _getErrorCode(e),
      );
    }
  }

  static Future<String> _getAuthToken() async {
    final response = await dio.post(
      'https://accept.paymob.com/api/auth/tokens',
      data: {'api_key': apiKey},
    );

    return response.data['token'];
  }

  static Future<int> _createOrder(
    String authToken,
    double amount,
    String currency,
  ) async {
    final response = await dio.post(
      'https://accept.paymob.com/api/ecommerce/orders',
      data: {
        'auth_token': authToken,
        'delivery_needed': false,
        'amount_cents': (amount * 100).toInt(),
        'currency': currency,
        'items': [],
      },
    );

    return response.data['id'];
  }
}
```

### تكامل FawryPay
```dart
class FawryPayService {
  static const String merchantCode = 'YOUR_MERCHANT_CODE';
  static const String securityKey = 'YOUR_SECURITY_KEY';

  static Future<FawryPaymentResult> generatePaymentCode({
    required double amount,
    required String customerEmail,
    required String customerMobile,
    required String description,
  }) async {
    try {
      final referenceNumber = _generateReferenceNumber();
      final signature = _generateSignature(referenceNumber, amount);

      final response = await dio.post(
        'https://atfawry.fawrystaging.com/ECommerceWeb/Fawry/payments/charge',
        data: {
          'merchantCode': merchantCode,
          'merchantRefNum': referenceNumber,
          'customerProfileId': customerEmail,
          'customerMobile': customerMobile,
          'customerEmail': customerEmail,
          'paymentMethod': 'PAYATFAWRY',
          'amount': amount,
          'currencyCode': 'EGP',
          'language': 'ar-eg',
          'chargeItems': [
            {
              'itemId': 'course_001',
              'description': description,
              'price': amount,
              'quantity': 1,
            }
          ],
          'signature': signature,
        },
      );

      return FawryPaymentResult.success(
        referenceNumber: referenceNumber,
        paymentCode: response.data['referenceNumber'],
        expiryDate: DateTime.now().add(Duration(hours: 48)),
      );

    } catch (e) {
      return FawryPaymentResult.failure(error: e.toString());
    }
  }

  static String _generateReferenceNumber() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = Random().nextInt(9999);
    return 'BDI$timestamp$random';
  }

  static String _generateSignature(String refNum, double amount) {
    final data = '$merchantCode$refNum${amount.toInt()}EGP$securityKey';
    return sha256.convert(utf8.encode(data)).toString();
  }

  static Future<PaymentStatus> checkPaymentStatus(String refNum) async {
    final signature = _generateStatusSignature(refNum);

    final response = await dio.get(
      'https://atfawry.fawrystaging.com/ECommerceWeb/Fawry/payments/status',
      queryParameters: {
        'merchantCode': merchantCode,
        'merchantRefNumber': refNum,
        'signature': signature,
      },
    );

    return PaymentStatus.fromJson(response.data);
  }
}
```

## شاشات التقسيط (ValU Integration)

### اختيار خطة التقسيط
```dart
Widget _buildInstallmentPlans() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'اختر خطة التقسيط',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(height: 16),
      ...installmentPlans.map((plan) => _buildInstallmentPlanCard(plan)),
    ],
  );
}

Widget _buildInstallmentPlanCard(InstallmentPlan plan) {
  return Card(
    margin: EdgeInsets.only(bottom: 12),
    child: RadioListTile<InstallmentPlan>(
      value: plan,
      groupValue: selectedPlan,
      onChanged: (value) {
        setState(() {
          selectedPlan = value;
        });
      },
      title: Text('${plan.months} أشهر'),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('قسط شهري: ${plan.monthlyAmount} ج.م'),
          if (plan.interestRate > 0)
            Text(
              'نسبة الفوائد: ${plan.interestRate}%',
              style: TextStyle(color: Colors.orange),
            )
          else
            Text(
              'بدون فوائد 🎉',
              style: TextStyle(color: Colors.green),
            ),
        ],
      ),
    ),
  );
}

class ValUService {
  static Future<ValUResult> processInstallment({
    required double amount,
    required int months,
    required String phoneNumber,
  }) async {
    try {
      // تكامل مع ValU API
      final response = await dio.post(
        'https://api.valu.com.eg/installment',
        headers: {
          'Authorization': 'Bearer $valuToken',
          'Content-Type': 'application/json',
        },
        data: {
          'amount': amount,
          'tenure': months,
          'phone_number': phoneNumber,
          'merchant_id': valuMerchantId,
        },
      );

      if (response.statusCode == 200) {
        return ValUResult.success(
          installmentId: response.data['installment_id'],
          monthlyAmount: response.data['monthly_amount'],
          totalAmount: response.data['total_amount'],
        );
      } else {
        return ValUResult.failure(
          error: response.data['error'],
        );
      }

    } catch (e) {
      return ValUResult.failure(error: e.toString());
    }
  }
}
```

## معالجة الأخطاء وحالات الفشل

### شاشة فشل الدفع
```dart
Widget _buildPaymentFailureScreen(String errorMessage) {
  return Container(
    padding: EdgeInsets.all(24),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.error_outline,
          size: 80,
          color: Colors.red.shade400,
        ),
        SizedBox(height: 24),
        Text(
          'فشلت عملية الدفع',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.red.shade600,
          ),
        ),
        SizedBox(height: 16),
        Text(
          errorMessage,
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back),
              label: Text('العودة'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade600,
              ),
            ),
            ElevatedButton.icon(
              onPressed: _retryPayment,
              icon: Icon(Icons.refresh),
              label: Text('إعادة المحاولة'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
              ),
            ),
          ],
        ),
        SizedBox(height: 24),
        TextButton.icon(
          onPressed: _contactSupport,
          icon: Icon(Icons.support_agent),
          label: Text('تواصل مع الدعم'),
        ),
      ],
    ),
  );
}

void _handlePaymentError(PaymentError error) {
  String message;

  switch (error.type) {
    case PaymentErrorType.cardDeclined:
      message = 'تم رفض البطاقة. يرجى التحقق من بياناتك أو استخدام بطاقة أخرى';
      break;
    case PaymentErrorType.insufficientFunds:
      message = 'الرصيد غير كافي. يرجى التحقق من رصيد البطاقة';
      break;
    case PaymentErrorType.networkError:
      message = 'خطأ في الاتصال. يرجى المحاولة مرة أخرى';
      break;
    case PaymentErrorType.serverError:
      message = 'خطأ في الخادم. يرجى المحاولة لاحقاً';
      break;
    default:
      message = 'حدث خطأ غير متوقع. يرجى المحاولة مرة أخرى';
  }

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => PaymentFailureScreen(message: message),
    ),
  );
}
```

## الأمان والحماية

### تشفير البيانات الحساسة
```dart
class PaymentSecurity {
  static String encryptCardData(String cardNumber) {
    // تشفير رقم البطاقة قبل الإرسال
    final key = encrypt.Key.fromSecureRandom(32);
    final iv = encrypt.IV.fromSecureRandom(16);
    final encrypter = encrypt.Encrypter(encrypt.AES(key));

    return encrypter.encrypt(cardNumber, iv: iv).base64;
  }

  static bool validateCardNumber(String cardNumber) {
    // خوارزمية Luhn للتحقق من صحة رقم البطاقة
    cardNumber = cardNumber.replaceAll(' ', '');

    if (cardNumber.length < 13 || cardNumber.length > 19) {
      return false;
    }

    int sum = 0;
    bool alternate = false;

    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int digit = int.parse(cardNumber[i]);

      if (alternate) {
        digit *= 2;
        if (digit > 9) digit -= 9;
      }

      sum += digit;
      alternate = !alternate;
    }

    return sum % 10 == 0;
  }

  static CardType getCardType(String cardNumber) {
    cardNumber = cardNumber.replaceAll(' ', '');

    if (cardNumber.startsWith('4')) return CardType.visa;
    if (cardNumber.startsWith('5')) return CardType.mastercard;
    if (cardNumber.startsWith('2')) return CardType.mastercard;

    return CardType.unknown;
  }
}
```

## إشعارات الدفع والتأكيد

### شاشة نجاح الدفع
```dart
Widget _buildPaymentSuccessScreen(PaymentResult result) {
  return Scaffold(
    appBar: AppBar(
      title: Text('تم الدفع بنجاح'),
      automaticallyImplyLeading: false,
    ),
    body: Container(
      padding: EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/animations/payment_success.json',
            width: 200,
            height: 200,
            repeat: false,
          ),
          SizedBox(height: 24),
          Text(
            'تم الدفع بنجاح! 🎉',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.green.shade600,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'تم تسجيلك في الدورة بنجاح',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 32),
          _buildReceiptCard(result),
          SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _navigateToCourse(),
              icon: Icon(Icons.play_arrow),
              label: Text('ابدأ التعلم الآن'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton.icon(
                onPressed: _downloadReceipt,
                icon: Icon(Icons.download),
                label: Text('تحميل الإيصال'),
              ),
              TextButton.icon(
                onPressed: _sharePayment,
                icon: Icon(Icons.share),
                label: Text('مشاركة'),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
```

---

**ملف التنفيذ:** `lib/screens/payment/payment_gateway_screen.dart`
**الملفات المساعدة:**
- `lib/services/paymob_service.dart`
- `lib/services/fawry_service.dart`
- `lib/services/valu_service.dart`
- `lib/models/payment_result.dart`
- `lib/utils/payment_security.dart`
**التبعيات:**
- `dio`
- `crypto`
- `encrypt`
- `lottie`