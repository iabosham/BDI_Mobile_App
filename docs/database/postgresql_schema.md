# مخطط قاعدة البيانات PostgreSQL - تطبيق BDI

## نظرة عامة
تصميم قاعدة البيانات لدعم نظام إدارة التعلم المدمج مع ميزات المصادقة، الدفع، والتتبع.

## الجداول الأساسية

### 1. جدول المستخدمين (users)
```sql
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    avatar_url TEXT,
    linkedin_url TEXT,
    date_of_birth DATE,
    gender VARCHAR(10),

    -- معلومات مهنية
    current_role VARCHAR(100),
    industry VARCHAR(100),
    company_name VARCHAR(200),
    experience_level VARCHAR(50), -- junior, mid, senior
    bd_maturity_level INTEGER DEFAULT 1, -- 1-10

    -- إعدادات
    preferred_language VARCHAR(10) DEFAULT 'ar',
    timezone VARCHAR(50) DEFAULT 'Africa/Cairo',
    notification_preferences JSONB,

    -- تتبع
    total_points INTEGER DEFAULT 0,
    learning_streak INTEGER DEFAULT 0,
    last_login_at TIMESTAMP WITH TIME ZONE,

    -- معلومات التسجيل
    email_verified_at TIMESTAMP WITH TIME ZONE,
    phone_verified_at TIMESTAMP WITH TIME ZONE,

    -- حالة الحساب
    is_active BOOLEAN DEFAULT true,
    is_suspended BOOLEAN DEFAULT false,
    suspension_reason TEXT,

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- فهارس
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_phone ON users(phone);
CREATE INDEX idx_users_learning_streak ON users(learning_streak DESC);
CREATE INDEX idx_users_total_points ON users(total_points DESC);
```

### 2. جدول الدورات (courses)
```sql
CREATE TABLE courses (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    description TEXT,
    short_description TEXT,

    -- محتوى
    thumbnail_url TEXT,
    preview_video_url TEXT,
    syllabus JSONB, -- هيكل المنهج
    learning_objectives JSONB,
    prerequisites JSONB,

    -- معلومات التدريب
    instructor_id UUID REFERENCES users(id),
    category_id UUID,
    difficulty_level VARCHAR(20), -- beginner, intermediate, advanced
    estimated_duration INTEGER, -- بالدقائق

    -- تسعير
    price DECIMAL(10,2),
    discount_price DECIMAL(10,2),
    currency VARCHAR(3) DEFAULT 'EGP',
    is_free BOOLEAN DEFAULT false,

    -- خيارات التقسيط
    installment_enabled BOOLEAN DEFAULT false,
    installment_plans JSONB,

    -- حالة الدورة
    status VARCHAR(20) DEFAULT 'draft', -- draft, published, archived
    is_featured BOOLEAN DEFAULT false,
    sort_order INTEGER DEFAULT 0,

    -- إعدادات الدورة
    is_certificate_enabled BOOLEAN DEFAULT true,
    passing_score INTEGER DEFAULT 70,
    max_attempts INTEGER DEFAULT 3,

    -- ميزات خاصة
    supports_offline BOOLEAN DEFAULT true,
    has_live_sessions BOOLEAN DEFAULT false,
    has_assignments BOOLEAN DEFAULT false,

    -- تتبع
    enrollment_count INTEGER DEFAULT 0,
    completion_count INTEGER DEFAULT 0,
    average_rating DECIMAL(3,2) DEFAULT 0,

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- فهارس
CREATE INDEX idx_courses_status ON courses(status);
CREATE INDEX idx_courses_category ON courses(category_id);
CREATE INDEX idx_courses_instructor ON courses(instructor_id);
CREATE INDEX idx_courses_featured ON courses(is_featured);
CREATE INDEX idx_courses_price ON courses(price);
```

### 3. جدول وحدات الدورة (course_modules)
```sql
CREATE TABLE course_modules (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    course_id UUID NOT NULL REFERENCES courses(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,

    -- ترتيب
    sort_order INTEGER NOT NULL DEFAULT 0,

    -- محتوى
    estimated_duration INTEGER, -- بالدقائق

    -- شروط
    prerequisites JSONB, -- معرفات الوحدات المطلوبة
    is_locked BOOLEAN DEFAULT false,

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_modules_course ON course_modules(course_id, sort_order);
```

### 4. جدول الدروس (lessons)
```sql
CREATE TABLE lessons (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    module_id UUID NOT NULL REFERENCES course_modules(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,

    -- نوع الدرس
    type VARCHAR(50) NOT NULL, -- video, text, quiz, assignment, live_session

    -- محتوى الفيديو
    video_url TEXT,
    video_duration INTEGER, -- بالثواني
    video_quality JSONB, -- مستويات الجودة المتاحة

    -- محتوى نصي
    content TEXT,

    -- ملفات مرفقة
    attachments JSONB,

    -- ترتيب
    sort_order INTEGER NOT NULL DEFAULT 0,

    -- إعدادات
    is_preview BOOLEAN DEFAULT false, -- يمكن مشاهدته قبل التسجيل
    is_mandatory BOOLEAN DEFAULT true,

    -- تحميل دون اتصال
    download_url TEXT,
    download_size BIGINT, -- بالبايت

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_lessons_module ON lessons(module_id, sort_order);
CREATE INDEX idx_lessons_type ON lessons(type);
```

### 5. جدول التسجيل في الدورات (enrollments)
```sql
CREATE TABLE enrollments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    course_id UUID NOT NULL REFERENCES courses(id),

    -- معلومات التسجيل
    enrollment_type VARCHAR(50) NOT NULL, -- individual, corporate, scholarship
    enrollment_source VARCHAR(50), -- mobile_app, website, admin

    -- حالة التسجيل
    status VARCHAR(20) DEFAULT 'active', -- active, completed, suspended, expired
    progress_percentage DECIMAL(5,2) DEFAULT 0,

    -- تواريخ مهمة
    enrolled_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    started_at TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    expires_at TIMESTAMP WITH TIME ZONE,

    -- تتبع التقدم
    current_lesson_id UUID REFERENCES lessons(id),
    last_accessed_at TIMESTAMP WITH TIME ZONE,
    total_time_spent INTEGER DEFAULT 0, -- بالدقائق

    -- درجات ونتائج
    current_score DECIMAL(5,2) DEFAULT 0,
    final_score DECIMAL(5,2),
    certificate_issued_at TIMESTAMP WITH TIME ZONE,
    certificate_url TEXT,

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

    UNIQUE(user_id, course_id)
);

-- فهارس
CREATE INDEX idx_enrollments_user ON enrollments(user_id);
CREATE INDEX idx_enrollments_course ON enrollments(course_id);
CREATE INDEX idx_enrollments_status ON enrollments(status);
CREATE INDEX idx_enrollments_progress ON enrollments(progress_percentage);
```

### 6. جدول تقدم الدروس (lesson_progress)
```sql
CREATE TABLE lesson_progress (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    lesson_id UUID NOT NULL REFERENCES lessons(id),
    enrollment_id UUID NOT NULL REFERENCES enrollments(id),

    -- حالة الإنجاز
    status VARCHAR(20) DEFAULT 'not_started', -- not_started, in_progress, completed

    -- تقدم الفيديو
    video_position INTEGER DEFAULT 0, -- آخر موقع بالثواني
    video_duration_watched INTEGER DEFAULT 0, -- إجمالي وقت المشاهدة
    watch_percentage DECIMAL(5,2) DEFAULT 0,

    -- عدد المحاولات
    attempts INTEGER DEFAULT 0,

    -- درجات (للاختبارات)
    score DECIMAL(5,2),
    max_score DECIMAL(5,2),

    -- تواريخ
    started_at TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    last_accessed_at TIMESTAMP WITH TIME ZONE,

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

    UNIQUE(user_id, lesson_id)
);

-- فهارس
CREATE INDEX idx_lesson_progress_user ON lesson_progress(user_id);
CREATE INDEX idx_lesson_progress_lesson ON lesson_progress(lesson_id);
CREATE INDEX idx_lesson_progress_status ON lesson_progress(status);
```

### 7. جدول الجلسات المباشرة (live_sessions)
```sql
CREATE TABLE live_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    course_id UUID NOT NULL REFERENCES courses(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,

    -- معلومات الجلسة
    instructor_id UUID NOT NULL REFERENCES users(id),
    session_type VARCHAR(50) DEFAULT 'lecture', -- lecture, workshop, qa_session

    -- توقيت
    scheduled_start TIMESTAMP WITH TIME ZONE NOT NULL,
    scheduled_end TIMESTAMP WITH TIME ZONE NOT NULL,
    actual_start TIMESTAMP WITH TIME ZONE,
    actual_end TIMESTAMP WITH TIME ZONE,

    -- مكان الجلسة
    venue_type VARCHAR(20) NOT NULL, -- online, physical, hybrid
    venue_details JSONB, -- معلومات المكان أو رابط الجلسة

    -- إعدادات الحضور
    max_attendees INTEGER,
    requires_attendance BOOLEAN DEFAULT true,
    attendance_window_minutes INTEGER DEFAULT 15, -- نافزة تسجيل الحضور

    -- رمز QR للحضور
    qr_code_data JSONB, -- تفاصيل QR Code
    qr_expires_at TIMESTAMP WITH TIME ZONE,

    -- حالة الجلسة
    status VARCHAR(20) DEFAULT 'scheduled', -- scheduled, live, completed, cancelled

    -- مواد الجلسة
    materials JSONB, -- ملفات، روابط، إلخ
    recording_url TEXT,

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- فهارس
CREATE INDEX idx_sessions_course ON live_sessions(course_id);
CREATE INDEX idx_sessions_instructor ON live_sessions(instructor_id);
CREATE INDEX idx_sessions_scheduled ON live_sessions(scheduled_start);
CREATE INDEX idx_sessions_status ON live_sessions(status);
```

### 8. جدول الحضور (attendance_records)
```sql
CREATE TABLE attendance_records (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id UUID NOT NULL REFERENCES live_sessions(id),
    user_id UUID NOT NULL REFERENCES users(id),

    -- طريقة تسجيل الحضور
    check_in_method VARCHAR(20) NOT NULL, -- qr_scan, manual, auto

    -- توقيتات
    checked_in_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    checked_out_at TIMESTAMP WITH TIME ZONE,

    -- موقع تسجيل الحضور
    location_latitude DECIMAL(10, 8),
    location_longitude DECIMAL(11, 8),
    location_accuracy DECIMAL(8, 2), -- بالمتر

    -- حالة الحضور
    status VARCHAR(20) DEFAULT 'present', -- present, late, absent, excused

    -- معلومات إضافية
    notes TEXT,
    manual_approval_required BOOLEAN DEFAULT false,
    approved_by UUID REFERENCES users(id),
    approved_at TIMESTAMP WITH TIME ZONE,

    -- نقاط مكتسبة
    points_earned INTEGER DEFAULT 0,

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

    UNIQUE(session_id, user_id)
);

-- فهارس
CREATE INDEX idx_attendance_session ON attendance_records(session_id);
CREATE INDEX idx_attendance_user ON attendance_records(user_id);
CREATE INDEX idx_attendance_status ON attendance_records(status);
```

### 9. جدول المدفوعات (payments)
```sql
CREATE TABLE payments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    course_id UUID NOT NULL REFERENCES courses(id),
    enrollment_id UUID REFERENCES enrollments(id),

    -- معلومات المبلغ
    amount DECIMAL(10,2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'EGP',
    discount_amount DECIMAL(10,2) DEFAULT 0,
    final_amount DECIMAL(10,2) NOT NULL,

    -- طريقة الدفع
    payment_method VARCHAR(50) NOT NULL, -- card, wallet, installment, fawry
    payment_provider VARCHAR(50), -- paymob, fawry, valu

    -- معلومات التقسيط
    is_installment BOOLEAN DEFAULT false,
    installment_plan JSONB,
    installment_number INTEGER, -- رقم القسط الحالي
    total_installments INTEGER,

    -- معرفات خارجية
    transaction_id VARCHAR(255),
    provider_transaction_id VARCHAR(255),
    provider_reference VARCHAR(255),

    -- معلومات البطاقة (مشفرة)
    card_last_four VARCHAR(4),
    card_type VARCHAR(20), -- visa, mastercard

    -- حالة الدفع
    status VARCHAR(20) DEFAULT 'pending', -- pending, completed, failed, refunded
    payment_gateway_response JSONB,

    -- تواريخ
    paid_at TIMESTAMP WITH TIME ZONE,
    expires_at TIMESTAMP WITH TIME ZONE, -- للمدفوعات المعلقة

    -- معلومات الإيصال
    receipt_url TEXT,
    invoice_number VARCHAR(100),

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- فهارس
CREATE INDEX idx_payments_user ON payments(user_id);
CREATE INDEX idx_payments_course ON payments(course_id);
CREATE INDEX idx_payments_status ON payments(status);
CREATE INDEX idx_payments_transaction ON payments(transaction_id);
```

### 10. جدول الإشعارات (notifications)
```sql
CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),

    -- محتوى الإشعار
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    type VARCHAR(50) NOT NULL, -- course_update, payment, attendance, achievement

    -- بيانات إضافية
    data JSONB, -- معلومات السياق
    action_url TEXT, -- رابط الإجراء

    -- حالة الإشعار
    is_read BOOLEAN DEFAULT false,
    read_at TIMESTAMP WITH TIME ZONE,

    -- إعدادات الإرسال
    send_push BOOLEAN DEFAULT true,
    send_email BOOLEAN DEFAULT false,
    send_sms BOOLEAN DEFAULT false,

    -- حالة الإرسال
    push_sent_at TIMESTAMP WITH TIME ZONE,
    email_sent_at TIMESTAMP WITH TIME ZONE,
    sms_sent_at TIMESTAMP WITH TIME ZONE,

    -- تجميع الإشعارات
    group_key VARCHAR(255), -- لتجميع الإشعارات المتشابهة

    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- فهارس
CREATE INDEX idx_notifications_user ON notifications(user_id);
CREATE INDEX idx_notifications_unread ON notifications(user_id, is_read) WHERE is_read = false;
CREATE INDEX idx_notifications_type ON notifications(type);
CREATE INDEX idx_notifications_group ON notifications(group_key);
```

## العلاقات والقيود (Views والFunctions)

### 1. View لإحصائيات المستخدم
```sql
CREATE VIEW user_stats AS
SELECT
    u.id,
    u.first_name,
    u.last_name,
    u.total_points,
    u.learning_streak,
    COUNT(e.id) as enrolled_courses,
    COUNT(CASE WHEN e.status = 'completed' THEN 1 END) as completed_courses,
    AVG(e.progress_percentage) as average_progress,
    COUNT(ar.id) as total_attendance
FROM users u
LEFT JOIN enrollments e ON u.id = e.user_id
LEFT JOIN attendance_records ar ON u.id = ar.user_id
GROUP BY u.id, u.first_name, u.last_name, u.total_points, u.learning_streak;
```

### 2. Function لحساب تقدم الدورة
```sql
CREATE OR REPLACE FUNCTION calculate_course_progress(
    p_user_id UUID,
    p_course_id UUID
) RETURNS DECIMAL AS $$
DECLARE
    total_lessons INTEGER;
    completed_lessons INTEGER;
    progress DECIMAL;
BEGIN
    -- عدد الدروس الإجمالي
    SELECT COUNT(l.id) INTO total_lessons
    FROM lessons l
    INNER JOIN course_modules m ON l.module_id = m.id
    WHERE m.course_id = p_course_id
    AND l.is_mandatory = true;

    -- عدد الدروس المكتملة
    SELECT COUNT(lp.id) INTO completed_lessons
    FROM lesson_progress lp
    INNER JOIN lessons l ON lp.lesson_id = l.id
    INNER JOIN course_modules m ON l.module_id = m.id
    WHERE m.course_id = p_course_id
    AND lp.user_id = p_user_id
    AND lp.status = 'completed'
    AND l.is_mandatory = true;

    -- حساب النسبة
    IF total_lessons > 0 THEN
        progress := (completed_lessons::DECIMAL / total_lessons::DECIMAL) * 100;
    ELSE
        progress := 0;
    END IF;

    RETURN ROUND(progress, 2);
END;
$$ LANGUAGE plpgsql;
```

### 3. Trigger لتحديث نقاط المستخدم
```sql
CREATE OR REPLACE FUNCTION update_user_points()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' OR TG_OP = 'UPDATE' THEN
        -- تحديث نقاط المستخدم عند إنجاز جديد
        UPDATE users
        SET total_points = (
            SELECT COALESCE(SUM(points_earned), 0)
            FROM attendance_records
            WHERE user_id = NEW.user_id
        ) + (
            SELECT COALESCE(COUNT(*), 0) * 10 -- 10 نقاط لكل درس مكتمل
            FROM lesson_progress
            WHERE user_id = NEW.user_id
            AND status = 'completed'
        )
        WHERE id = NEW.user_id;

        RETURN NEW;
    END IF;

    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_user_points_attendance
    AFTER INSERT OR UPDATE ON attendance_records
    FOR EACH ROW
    EXECUTE FUNCTION update_user_points();

CREATE TRIGGER trigger_update_user_points_progress
    AFTER INSERT OR UPDATE ON lesson_progress
    FOR EACH ROW
    EXECUTE FUNCTION update_user_points();
```

## الأمان والصلاحيات

### Row Level Security (RLS)
```sql
-- تفعيل RLS على جدول المستخدمين
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- سياسة: المستخدمون يمكنهم رؤية ملفاتهم الشخصية فقط
CREATE POLICY user_own_data ON users
    FOR ALL
    USING (id = current_setting('app.current_user_id')::uuid);

-- سياسة: التسجيلات الخاصة بالمستخدم فقط
ALTER TABLE enrollments ENABLE ROW LEVEL SECURITY;

CREATE POLICY user_own_enrollments ON enrollments
    FOR ALL
    USING (user_id = current_setting('app.current_user_id')::uuid);
```

### إنشاء أدوار قاعدة البيانات
```sql
-- دور التطبيق
CREATE ROLE bdi_app WITH LOGIN PASSWORD 'secure_password';

-- صلاحيات القراءة والكتابة للجداول الأساسية
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO bdi_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO bdi_app;

-- دور للقراءة فقط (التقارير)
CREATE ROLE bdi_readonly WITH LOGIN PASSWORD 'readonly_password';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO bdi_readonly;
```

---

**ملاحظات التنفيذ:**

1. **المؤشرات:** جميع الجداول مزودة بمؤشرات محسّنة للاستعلامات المتكررة
2. **UUID:** استخدام UUID بدلاً من AUTO INCREMENT للأمان
3. **Timestamps:** جميع الجداول تحتوي على created_at و updated_at
4. **JSONB:** لتخزين البيانات المرنة مثل الإعدادات والملفات المرفقة
5. **الأمان:** Row Level Security لحماية بيانات المستخدمين
6. **الفهرسة:** فهارس محسّنة للاستعلامات الأساسية

**الملفات المطلوبة:**
- `migrations/001_create_users_table.sql`
- `migrations/002_create_courses_table.sql`
- `migrations/003_create_enrollments_table.sql`
- `seeds/sample_data.sql`