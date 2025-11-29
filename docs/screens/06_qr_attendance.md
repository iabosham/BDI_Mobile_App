# شاشة الحضور بـ QR Code (QR Attendance)

## نظرة عامة
شاشة تسجيل الحضور للجلسات المباشرة باستخدام مسح QR Code مع التحقق من الموقع الجغرافي (Geofencing).

## التصميم المرئي

### شاشة ماسح QR Code
```
┌─────────────────────────────────────┐
│ [← رجوع] تسجيل الحضور               │
├─────────────────────────────────────┤
│                                     │
│        ┌───────────────────┐        │
│        │                   │        │
│        │   📷 الكاميرا     │        │
│        │                   │        │
│        │   ┌─────────────┐ │        │
│        │   │   [QR BOX]  │ │        │
│        │   └─────────────┘ │        │
│        │                   │        │
│        └───────────────────┘        │
│                                     │
│         وجه الكاميرا نحو            │
│           رمز QR المعروض            │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ 📍 الجلسة: ورشة التفاوض        │ │
│ │ 🕐 الوقت: 10:00 ص - 12:00 م   │ │
│ │ 📍 المكان: قاعة A - BUE       │ │
│ │ 👥 الحضور: 25/30              │ │
│ └─────────────────────────────────┘ │
│                                     │
│          [🎯 تسجيل يدوي]            │
│          [📍 عرض الخريطة]           │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ ✅ آخر تسجيل حضور:              │ │
│ │ درس البحث والتطوير - أمس        │ │
│ └─────────────────────────────────┘ │
└─────────────────────────────────────┘
```

### شاشة نجاح التسجيل
```
┌─────────────────────────────────────┐
│                                     │
│              ✅                     │
│         تم التسجيل بنجاح            │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ 📝 ورشة عمل التفاوض            │ │
│ │ ⏰ تم التسجيل في: 10:03 ص      │ │
│ │ 📍 قاعة A - الجامعة البريطانية  │ │
│ │                                 │ │
│ │ ✨ +10 نقاط حضور               │ │
│ │ 🏆 إنجاز: حضور منتظم            │ │
│ └─────────────────────────────────┘ │
│                                     │
│     [📱 مشاركة في LinkedIn]        │
│     [📋 عرض سجل الحضور]             │
│     [🏠 العودة للرئيسية]           │
│                                     │
│ ┌─ المواد والموارد ──────────────┐  │
│ │ 📄 عرض تقديمي الجلسة            │ │
│ │ 📝 ملاحظات إضافية              │ │
│ │ 🔗 روابط مفيدة                 │ │
│ └─────────────────────────────────┘ │
└─────────────────────────────────────┘
```

## الوظائف التقنية

### هيكل Widget الرئيسي
```dart
class QRAttendanceScreen extends StatefulWidget {
  final String sessionId;

  const QRAttendanceScreen({required this.sessionId});

  @override
  _QRAttendanceScreenState createState() => _QRAttendanceScreenState();
}

class _QRAttendanceScreenState extends State<QRAttendanceScreen>
    with WidgetsBindingObserver {

  QRViewController? qrController;
  Session? currentSession;
  bool _isScanning = false;
  bool _hasPermission = false;
  bool _isLocationValid = false;
  Position? _currentPosition;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeScanner();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _hasPermission
          ? _buildScannerContent()
          : _buildPermissionRequest(),
    );
  }

  Future<void> _initializeScanner() async {
    await _requestPermissions();
    await _loadSessionData();
    await _checkLocationPermission();
  }
}
```

## إعدادات الكاميرا وماسح QR

### تكوين QR Scanner
```dart
Widget _buildQRScanner() {
  return Container(
    height: 300,
    child: QRView(
      key: GlobalKey(debugLabel: 'QR'),
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
        borderColor: Colors.blue,
        borderRadius: 16,
        borderLength: 30,
        borderWidth: 8,
        cutOutSize: 250,
      ),
      onPermissionSet: (ctrl, p) => _onPermissionSet(ctrl, p),
    ),
  );
}

void _onQRViewCreated(QRViewController controller) {
  setState(() {
    qrController = controller;
  });

  controller.scannedDataStream.listen((scanData) {
    if (!_isScanning) {
      setState(() => _isScanning = true);
      _processQRCode(scanData.code);
    }
  });
}

Future<void> _processQRCode(String? qrData) async {
  try {
    if (qrData == null) {
      _showErrorMessage('رمز QR غير صالح');
      return;
    }

    // التحقق من صحة QR Code
    final qrInfo = QRCodeParser.parse(qrData);
    if (qrInfo.sessionId != widget.sessionId) {
      _showErrorMessage('رمز QR غير متطابق مع الجلسة');
      return;
    }

    // التحقق من الموقع الجغرافي
    final isLocationValid = await _validateLocation();
    if (!isLocationValid) {
      _showLocationError();
      return;
    }

    // التحقق من صحة التوقيت
    if (!qrInfo.isValidTime()) {
      _showErrorMessage('انتهت صلاحية رمز QR');
      return;
    }

    // تسجيل الحضور
    await _markAttendance(qrInfo);

  } catch (e) {
    _showErrorMessage('خطأ في معالجة الرمز');
  } finally {
    setState(() => _isScanning = false);
  }
}
```

### فحص الموقع الجغرافي (Geofencing)
```dart
class GeofenceValidator {
  static const double allowedRadius = 200.0; // 200 متر

  static Future<bool> validateLocation({
    required double targetLat,
    required double targetLng,
    required Position currentPosition,
  }) async {
    try {
      final distance = Geolocator.distanceBetween(
        currentPosition.latitude,
        currentPosition.longitude,
        targetLat,
        targetLng,
      );

      return distance <= allowedRadius;
    } catch (e) {
      return false;
    }
  }

  static Future<Position?> getCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return null;
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 10),
      );
    } catch (e) {
      return null;
    }
  }
}

Future<bool> _validateLocation() async {
  try {
    final position = await GeofenceValidator.getCurrentLocation();
    if (position == null) return false;

    setState(() => _currentPosition = position);

    return await GeofenceValidator.validateLocation(
      targetLat: currentSession!.venue.latitude,
      targetLng: currentSession!.venue.longitude,
      currentPosition: position,
    );
  } catch (e) {
    return false;
  }
}
```

## معالجة تسجيل الحضور

### API لتسجيل الحضور
```dart
class AttendanceService {
  static Future<AttendanceResult> markAttendance({
    required String sessionId,
    required String qrToken,
    required Position location,
  }) async {
    try {
      final response = await ApiClient.post(
        '/attendance/mark',
        data: {
          'session_id': sessionId,
          'qr_token': qrToken,
          'latitude': location.latitude,
          'longitude': location.longitude,
          'timestamp': DateTime.now().toIso8601String(),
        },
      );

      return AttendanceResult.fromJson(response.data);
    } catch (e) {
      throw AttendanceException('فشل في تسجيل الحضور: $e');
    }
  }

  static Future<List<AttendanceRecord>> getAttendanceHistory({
    required String userId,
    int? limit,
  }) async {
    try {
      final response = await ApiClient.get(
        '/attendance/history/$userId',
        queryParameters: {'limit': limit},
      );

      return (response.data['records'] as List)
          .map((record) => AttendanceRecord.fromJson(record))
          .toList();
    } catch (e) {
      throw AttendanceException('فشل في جلب سجل الحضور');
    }
  }
}

Future<void> _markAttendance(QRCodeInfo qrInfo) async {
  try {
    _showLoadingDialog('جاري تسجيل الحضور...');

    final result = await AttendanceService.markAttendance(
      sessionId: widget.sessionId,
      qrToken: qrInfo.token,
      location: _currentPosition!,
    );

    Navigator.pop(context); // إغلاق dialog التحميل

    if (result.success) {
      _showSuccessScreen(result);
      _updateUserPoints(result.pointsEarned);
    } else {
      _showErrorMessage(result.message);
    }

  } catch (e) {
    Navigator.pop(context);
    _showErrorMessage('فشل في تسجيل الحضور');
  }
}
```

## شاشة نجاح التسجيل

### عرض تفاصيل الحضور
```dart
Widget _buildSuccessScreen(AttendanceResult result) {
  return Container(
    padding: EdgeInsets.all(24),
    child: Column(
      children: [
        // رمز النجاح المتحرك
        _buildSuccessAnimation(),
        SizedBox(height: 24),

        Text(
          'تم التسجيل بنجاح!',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.green.shade600,
          ),
        ),
        SizedBox(height: 24),

        // تفاصيل الجلسة
        _buildSessionCard(result),
        SizedBox(height: 24),

        // النقاط والإنجازات
        if (result.pointsEarned > 0) _buildPointsCard(result),
        SizedBox(height: 24),

        // أزرار الإجراءات
        _buildActionButtons(),
      ],
    ),
  );
}

Widget _buildSuccessAnimation() {
  return Container(
    width: 120,
    height: 120,
    child: Lottie.asset(
      'assets/animations/success_checkmark.json',
      repeat: false,
    ),
  );
}

Widget _buildSessionCard(AttendanceResult result) {
  return Card(
    elevation: 3,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.event, color: Colors.blue.shade600),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  currentSession!.title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          _buildDetailRow(
            icon: Icons.access_time,
            label: 'وقت التسجيل',
            value: DateFormat('hh:mm a', 'ar').format(result.timestamp),
          ),
          _buildDetailRow(
            icon: Icons.location_on,
            label: 'المكان',
            value: currentSession!.venue.name,
          ),
          if (result.isEarlyBird)
            _buildDetailRow(
              icon: Icons.star,
              label: 'حضور مبكر',
              value: '+5 نقاط إضافية',
              valueColor: Colors.orange,
            ),
        ],
      ),
    ),
  );
}

Widget _buildPointsCard(AttendanceResult result) {
  return Card(
    elevation: 3,
    color: Colors.amber.shade50,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.stars, color: Colors.amber, size: 32),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '+${result.pointsEarned} نقطة حضور',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber.shade700,
                  ),
                ),
                if (result.badgeEarned != null)
                  Text(
                    '🏆 حصلت على: ${result.badgeEarned!.name}',
                    style: TextStyle(color: Colors.amber.shade600),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
```

## التسجيل اليدوي كخيار احتياطي

### نموذج الإدخال اليدوي
```dart
void _showManualEntryDialog() {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('تسجيل الحضور يدوياً'),
        content: _buildManualEntryForm(),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: _submitManualEntry,
            child: Text('تأكيد التسجيل'),
          ),
        ],
      );
    },
  );
}

Widget _buildManualEntryForm() {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        'في حالة وجود مشكلة في مسح الرمز، يمكنك إدخال الكود المعطى من المدرب',
        style: TextStyle(color: Colors.grey.shade600),
      ),
      SizedBox(height: 16),
      TextField(
        controller: _manualCodeController,
        decoration: InputDecoration(
          labelText: 'كود الحضور (6 أرقام)',
          border: OutlineInputBorder(),
          prefixIcon: Icon(Icons.pin),
        ),
        keyboardType: TextInputType.number,
        maxLength: 6,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 24,
          letterSpacing: 8,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  );
}

Future<void> _submitManualEntry() async {
  final code = _manualCodeController.text.trim();

  if (code.length != 6) {
    _showErrorMessage('يرجى إدخال الكود المكون من 6 أرقام');
    return;
  }

  try {
    final result = await AttendanceService.markManualAttendance(
      sessionId: widget.sessionId,
      manualCode: code,
      location: _currentPosition!,
    );

    Navigator.pop(context); // إغلاق dialog الإدخال اليدوي

    if (result.success) {
      if (result.requiresApproval) {
        _showPendingApprovalMessage();
      } else {
        _showSuccessScreen(result);
      }
    } else {
      _showErrorMessage(result.message);
    }

  } catch (e) {
    _showErrorMessage('فشل في تسجيل الحضور اليدوي');
  }
}
```

## سجل الحضور والإحصائيات

### عرض سجل الحضور
```dart
Widget _buildAttendanceHistory() {
  return FutureBuilder<List<AttendanceRecord>>(
    future: AttendanceService.getAttendanceHistory(
      userId: AuthService.currentUser!.id,
      limit: 10,
    ),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return _buildLoadingList();
      }

      if (snapshot.hasError) {
        return _buildErrorWidget('فشل في تحميل سجل الحضور');
      }

      final records = snapshot.data ?? [];

      return ListView.builder(
        itemCount: records.length,
        itemBuilder: (context, index) {
          return _buildAttendanceRecordItem(records[index]);
        },
      );
    },
  );
}

Widget _buildAttendanceRecordItem(AttendanceRecord record) {
  return Card(
    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: record.status == AttendanceStatus.present
            ? Colors.green.shade100
            : record.status == AttendanceStatus.late
                ? Colors.orange.shade100
                : Colors.red.shade100,
        child: Icon(
          record.status == AttendanceStatus.present
              ? Icons.check
              : record.status == AttendanceStatus.late
                  ? Icons.schedule
                  : Icons.close,
          color: record.status == AttendanceStatus.present
              ? Colors.green
              : record.status == AttendanceStatus.late
                  ? Colors.orange
                  : Colors.red,
        ),
      ),
      title: Text(record.sessionTitle),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(DateFormat('dd MMM yyyy - hh:mm a', 'ar')
              .format(record.timestamp)),
          Text(record.venue),
        ],
      ),
      trailing: record.pointsEarned > 0
          ? Chip(
              label: Text('+${record.pointsEarned}'),
              backgroundColor: Colors.amber.shade100,
              avatar: Icon(Icons.star, color: Colors.amber, size: 16),
            )
          : null,
    ),
  );
}
```

---

**ملف التنفيذ:** `lib/screens/attendance/qr_attendance_screen.dart`
**الملفات المساعدة:**
- `lib/services/attendance_service.dart`
- `lib/utils/geofence_validator.dart`
- `lib/models/qr_code_info.dart`
- `lib/widgets/attendance_success.dart`
**التبعيات:**
- `qr_code_scanner`
- `geolocator`
- `permission_handler`
- `lottie`