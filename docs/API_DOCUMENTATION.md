# توثيق API - تطبيق معهد تطوير الأعمال

## نظرة عامة

API RESTful لدعم تطبيق معهد تطوير الأعمال المحمول، يدعم المصادقة، إدارة الدورات، المدفوعات، والحضور.

**Base URL**: `https://api.bdinstitute.net/v1`

## المصادقة (Authentication)

### تسجيل الدخول
```http
POST /auth/login
```

**طلب:**
```json
{
  "email": "user@example.com",
  "password": "password123",
  "device_info": {
    "device_id": "uuid-device-id",
    "platform": "android",
    "app_version": "1.0.0"
  }
}
```

**استجابة ناجحة (200):**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "uuid",
      "email": "user@example.com",
      "first_name": "أحمد",
      "last_name": "محمد",
      "phone": "+201234567890",
      "profile_complete": true,
      "total_points": 150,
      "learning_streak": 5
    },
    "tokens": {
      "access_token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9...",
      "refresh_token": "def50200...",
      "expires_at": "2025-12-01T10:00:00Z"
    }
  }
}
```

### تسجيل حساب جديد
```http
POST /auth/register
```

**طلب:**
```json
{
  "email": "newuser@example.com",
  "password": "password123",
  "first_name": "محمد",
  "last_name": "أحمد",
  "phone": "+201234567890",
  "terms_accepted": true,
  "marketing_consent": true
}
```

### تجديد الرمز المميز
```http
POST /auth/refresh
```

**Headers:**
```
Authorization: Bearer {refresh_token}
```

## إدارة المستخدمين

### الحصول على بيانات المستخدم
```http
GET /user/profile
```

**Headers:**
```
Authorization: Bearer {access_token}
```

**استجابة (200):**
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "email": "user@example.com",
    "first_name": "أحمد",
    "last_name": "محمد",
    "phone": "+201234567890",
    "avatar_url": "https://cdn.bdinstitute.net/avatars/user.jpg",
    "linkedin_url": "https://linkedin.com/in/user",
    "current_role": "Business Analyst",
    "industry": "Technology",
    "company_name": "Tech Corp",
    "experience_level": "mid",
    "bd_maturity_level": 5,
    "total_points": 1250,
    "learning_streak": 12,
    "created_at": "2024-01-15T10:30:00Z"
  }
}
```

### تحديث بيانات المستخدم
```http
PUT /user/profile
```

**طلب:**
```json
{
  "first_name": "محمد",
  "last_name": "أحمد",
  "current_role": "Senior Business Developer",
  "industry": "Finance",
  "linkedin_url": "https://linkedin.com/in/newprofile"
}
```

## الدورات التدريبية

### قائمة جميع الدورات
```http
GET /courses
```

**معاملات الاستعلام:**
- `category` - فلترة حسب الفئة
- `difficulty` - مستوى الصعوبة (beginner, intermediate, advanced)
- `price_range` - نطاق السعر (free, paid, premium)
- `sort` - ترتيب (newest, popular, rating, price)
- `search` - البحث في العنوان والوصف
- `page` - رقم الصفحة
- `limit` - عدد النتائج لكل صفحة

**مثال:**
```http
GET /courses?category=business-development&difficulty=intermediate&sort=popular&page=1&limit=10
```

**استجابة (200):**
```json
{
  "success": true,
  "data": {
    "courses": [
      {
        "id": "uuid",
        "title": "محترف تطوير الأعمال",
        "slug": "business-development-professional",
        "description": "دورة شاملة لتطوير مهارات الأعمال",
        "thumbnail_url": "https://cdn.bdinstitute.net/thumbnails/course1.jpg",
        "instructor": {
          "id": "uuid",
          "name": "د. أحمد محمد",
          "avatar_url": "https://cdn.bdinstitute.net/instructors/ahmed.jpg",
          "bio": "خبير في تطوير الأعمال"
        },
        "category": "Business Development",
        "difficulty_level": "intermediate",
        "estimated_duration": 1800, // بالدقائق
        "price": 17500.00,
        "currency": "EGP",
        "discount_price": 15000.00,
        "is_featured": true,
        "average_rating": 4.8,
        "enrollment_count": 245,
        "has_certificate": true,
        "supports_offline": true,
        "has_live_sessions": true,
        "created_at": "2024-01-15T08:00:00Z"
      }
    ],
    "pagination": {
      "current_page": 1,
      "total_pages": 5,
      "total_count": 45,
      "has_next": true,
      "has_previous": false
    }
  }
}
```

### تفاصيل دورة محددة
```http
GET /courses/{course_id}
```

**استجابة (200):**
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "title": "محترف تطوير الأعمال",
    "description": "دورة شاملة لتطوير مهارات الأعمال...",
    "learning_objectives": [
      "فهم أساسيات تطوير الأعمال",
      "تحليل السوق والمنافسين",
      "بناء استراتيجيات النمو"
    ],
    "prerequisites": [
      "خلفية أساسية في الأعمال",
      "اللغة الإنجليزية متوسطة"
    ],
    "modules": [
      {
        "id": "uuid",
        "title": "مقدمة في تطوير الأعمال",
        "description": "الأساسيات والمفاهيم",
        "sort_order": 1,
        "estimated_duration": 300,
        "lessons_count": 5,
        "is_locked": false
      }
    ],
    "instructor": {
      "id": "uuid",
      "name": "د. أحمد محمد",
      "bio": "خبير في تطوير الأعمال لأكثر من 15 سنة",
      "credentials": ["PhD Business Administration", "MBA"],
      "social_links": {
        "linkedin": "https://linkedin.com/in/ahmed-mohamed"
      }
    },
    "price": 17500.00,
    "installment_plans": [
      {
        "provider": "valu",
        "months": 6,
        "monthly_amount": 2916.67,
        "total_amount": 17500.00,
        "interest_rate": 0
      }
    ]
  }
}
```

## التسجيل في الدورات

### التسجيل في دورة
```http
POST /enrollments
```

**طلب:**
```json
{
  "course_id": "uuid",
  "enrollment_type": "individual",
  "payment_method": "installment",
  "installment_plan": {
    "provider": "valu",
    "months": 6
  }
}
```

**استجابة (201):**
```json
{
  "success": true,
  "data": {
    "enrollment_id": "uuid",
    "course_id": "uuid",
    "status": "pending_payment",
    "payment_url": "https://payment.bdinstitute.net/checkout/uuid",
    "expires_at": "2025-12-01T15:00:00Z"
  }
}
```

### دوراتي المسجلة
```http
GET /enrollments/my-courses
```

**معاملات الاستعلام:**
- `status` - حالة التسجيل (active, completed, suspended)
- `sort` - ترتيب (newest, progress, deadline)

**استجابة (200):**
```json
{
  "success": true,
  "data": [
    {
      "enrollment_id": "uuid",
      "course": {
        "id": "uuid",
        "title": "محترف تطوير الأعمال",
        "thumbnail_url": "https://cdn.bdinstitute.net/thumbnails/course1.jpg"
      },
      "status": "active",
      "progress_percentage": 65.5,
      "current_lesson": {
        "id": "uuid",
        "title": "تحليل السوق المستهدف"
      },
      "enrolled_at": "2024-11-01T10:00:00Z",
      "last_accessed_at": "2024-11-28T14:30:00Z",
      "estimated_completion": "2025-01-15T00:00:00Z"
    }
  ]
}
```

## تشغيل المحتوى

### تفاصيل الدرس
```http
GET /lessons/{lesson_id}
```

**استجابة (200):**
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "title": "تحليل السوق المستهدف",
    "description": "تعلم كيفية تحليل السوق بفعالية",
    "type": "video",
    "video_url": "https://cdn.bdinstitute.net/videos/lesson1.mp4",
    "video_duration": 1500, // بالثواني
    "video_qualities": [
      {"quality": "720p", "url": "https://cdn.bdinstitute.net/videos/lesson1_720p.mp4"},
      {"quality": "480p", "url": "https://cdn.bdinstitute.net/videos/lesson1_480p.mp4"}
    ],
    "attachments": [
      {
        "title": "مرجع تحليل السوق",
        "type": "pdf",
        "url": "https://cdn.bdinstitute.net/attachments/market_analysis.pdf",
        "size": 2048000
      }
    ],
    "is_downloadable": true,
    "download_url": "https://cdn.bdinstitute.net/downloads/lesson1.zip"
  }
}
```

### تحديث تقدم الدرس
```http
POST /lessons/{lesson_id}/progress
```

**طلب:**
```json
{
  "video_position": 750, // الموقع الحالي بالثواني
  "watch_percentage": 50.0,
  "status": "in_progress" // not_started, in_progress, completed
}
```

### وضع علامة إنجاز
```http
POST /lessons/{lesson_id}/complete
```

**استجابة (200):**
```json
{
  "success": true,
  "data": {
    "lesson_completed": true,
    "points_earned": 10,
    "next_lesson_id": "uuid",
    "module_progress": 80.0,
    "course_progress": 65.5
  }
}
```

## الجلسات المباشرة والحضور

### الجلسات القادمة
```http
GET /live-sessions/upcoming
```

**استجابة (200):**
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid",
      "title": "ورشة عمل التفاوض",
      "description": "تطبيق عملي لمهارات التفاوض",
      "course": {
        "id": "uuid",
        "title": "إتقان التفاوض"
      },
      "instructor": {
        "name": "د. سارة أحمد",
        "avatar_url": "https://cdn.bdinstitute.net/instructors/sara.jpg"
      },
      "scheduled_start": "2025-12-05T10:00:00Z",
      "scheduled_end": "2025-12-05T12:00:00Z",
      "venue": {
        "type": "physical",
        "name": "قاعة A - الجامعة البريطانية",
        "address": "التجمع الخامس، القاهرة الجديدة",
        "latitude": 29.9722,
        "longitude": 31.5019
      },
      "max_attendees": 30,
      "registered_count": 25,
      "materials": [
        {
          "title": "دليل الورشة",
          "url": "https://cdn.bdinstitute.net/materials/workshop_guide.pdf"
        }
      ]
    }
  ]
}
```

### تسجيل الحضور
```http
POST /attendance/check-in
```

**طلب:**
```json
{
  "session_id": "uuid",
  "qr_token": "encrypted_qr_data",
  "location": {
    "latitude": 29.9722,
    "longitude": 31.5019,
    "accuracy": 5.0
  },
  "check_in_method": "qr_scan"
}
```

**استجابة ناجحة (200):**
```json
{
  "success": true,
  "data": {
    "attendance_id": "uuid",
    "status": "present",
    "checked_in_at": "2025-12-05T10:03:00Z",
    "points_earned": 10,
    "is_early_bird": true,
    "session_materials": [
      {
        "title": "عرض تقديمي",
        "url": "https://cdn.bdinstitute.net/presentations/session1.pdf"
      }
    ]
  }
}
```

### تسجيل حضور يدوي
```http
POST /attendance/manual-check-in
```

**طلب:**
```json
{
  "session_id": "uuid",
  "manual_code": "123456",
  "location": {
    "latitude": 29.9722,
    "longitude": 31.5019
  }
}
```

## المدفوعات

### إنشاء عملية دفع
```http
POST /payments/create
```

**طلب:**
```json
{
  "course_id": "uuid",
  "amount": 17500.00,
  "currency": "EGP",
  "payment_method": "card", // card, wallet, installment, fawry
  "payment_provider": "paymob",
  "installment_plan": {
    "provider": "valu",
    "months": 6
  }
}
```

**استجابة (201):**
```json
{
  "success": true,
  "data": {
    "payment_id": "uuid",
    "checkout_url": "https://payment.paymob.com/checkout/token",
    "fawry_reference": "987654321", // إذا كان الدفع عبر فوري
    "expires_at": "2025-12-01T15:00:00Z"
  }
}
```

### حالة الدفع
```http
GET /payments/{payment_id}/status
```

**استجابة (200):**
```json
{
  "success": true,
  "data": {
    "payment_id": "uuid",
    "status": "completed",
    "amount": 17500.00,
    "currency": "EGP",
    "transaction_id": "TXN123456789",
    "paid_at": "2025-12-01T14:30:00Z",
    "receipt_url": "https://cdn.bdinstitute.net/receipts/payment_uuid.pdf"
  }
}
```

## الإشعارات

### قائمة الإشعارات
```http
GET /notifications
```

**معاملات الاستعلام:**
- `type` - نوع الإشعار
- `read` - مقروء/غير مقروء
- `page` - رقم الصفحة

**استجابة (200):**
```json
{
  "success": true,
  "data": {
    "notifications": [
      {
        "id": "uuid",
        "title": "درس جديد متاح",
        "message": "درس 'استراتيجيات النمو' متاح الآن للمشاهدة",
        "type": "course_update",
        "is_read": false,
        "action_url": "/courses/uuid/lessons/uuid",
        "created_at": "2025-11-29T10:00:00Z"
      }
    ],
    "unread_count": 3
  }
}
```

### وضع علامة كمقروء
```http
POST /notifications/{notification_id}/mark-read
```

## رموز الخطأ

### أخطاء المصادقة (401)
```json
{
  "success": false,
  "error": {
    "code": "INVALID_CREDENTIALS",
    "message": "بيانات الدخول غير صحيحة",
    "details": "البريد الإلكتروني أو كلمة المرور غير صحيحة"
  }
}
```

### أخطاء التحقق (422)
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "خطأ في البيانات المدخلة",
    "details": {
      "email": ["يجب أن يكون البريد الإلكتروني صالحاً"],
      "password": ["كلمة المرور يجب أن تكون 8 أحرف على الأقل"]
    }
  }
}
```

### أخطاء النظام (500)
```json
{
  "success": false,
  "error": {
    "code": "INTERNAL_ERROR",
    "message": "خطأ داخلي في الخادم",
    "request_id": "req_uuid_123"
  }
}
```

## معدلات الطلب (Rate Limiting)

- **المصادقة**: 5 طلبات في الدقيقة
- **API العادي**: 60 طلب في الدقيقة
- **تحميل الملفات**: 10 طلبات في الدقيقة

**Headers للتحكم في المعدل:**
```
X-RateLimit-Limit: 60
X-RateLimit-Remaining: 45
X-RateLimit-Reset: 1638360000
```

## البيئات

### بيئة التطوير
```
Base URL: https://api-dev.bdinstitute.net/v1
```

### بيئة الاختبار
```
Base URL: https://api-staging.bdinstitute.net/v1
```

### بيئة الإنتاج
```
Base URL: https://api.bdinstitute.net/v1
```

---

**آخر تحديث:** نوفمبر 2025
**إصدار API:** v1.0
**الدعم الفني:** api-support@bdinstitute.net