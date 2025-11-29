# مشغل الدورة التدريبية (Course Player)

## نظرة عامة
شاشة تشغيل المحتوى التعليمي الذي يدعم الفيديو، النصوص، والاختبارات مع إمكانيات دون اتصال وتتبع التقدم.

## التصميم المرئي

### شاشة مشغل الفيديو
```
┌─────────────────────────────────────┐
│ [← رجوع] محترف تطوير الأعمال [⋮ قائمة]│
├─────────────────────────────────────┤
│                                     │
│        ┌─ نافذة الفيديو ────┐        │
│        │                   │        │
│        │      ▶ 12:34      │        │
│        │                   │        │
│        │ ██████████░░ 75%  │        │
│        └───────────────────┘        │
│                                     │
│  [⏪10] [▶⏸] [⏩10] [📁] [🔄] [⚙️]    │
│                                     │
├─ تبويبات المحتوى ──────────────────┤
│ [📋 نظرة عامة] [📚 منهج] [📄 موارد] [💬 نقاش] │
├─────────────────────────────────────┤
│ الوحدة 3: ذكاء السوق                │
│ ┌─────────────────────────────────┐ │
│ │ 📝 في هذا الدرس ستتعلم:        │ │
│ │ • تحليل السوق المستهدف          │ │
│ │ • تحديد الفرص التجارية          │ │
│ │ • استخدام أدوات البحث           │ │
│ └─────────────────────────────────┘ │
│                                     │
│ 👨‍💼 المدرب: د. أحمد محمد          │
│ ⏱️ المدة: 25 دقيقة                │
│ 📅 آخر تحديث: 15 نوفمبر 2025      │
│                                     │
│ [✅ وضع علامة كمكتمل] [📝 بدء الاختبار] │
└─────────────────────────────────────┘
```

## الوظائف التقنية

### هيكل Widget الرئيسي
```dart
class CoursePlayerScreen extends StatefulWidget {
  final String courseId;
  final String moduleId;
  final String lessonId;

  const CoursePlayerScreen({
    required this.courseId,
    required this.moduleId,
    required this.lessonId,
  });

  @override
  _CoursePlayerScreenState createState() => _CoursePlayerScreenState();
}

class _CoursePlayerScreenState extends State<CoursePlayerScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {

  late VideoPlayerController _videoController;
  late ChewieController _chewieController;
  late TabController _tabController;

  Lesson? currentLesson;
  bool _isFullScreen = false;
  bool _isOfflineMode = false;
  double _playbackPosition = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tabController = TabController(length: 4, vsync: this);
    _loadLesson();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _isFullScreen ? null : _buildAppBar(),
      body: currentLesson == null
          ? _buildLoadingState()
          : Column(
              children: [
                _buildVideoPlayer(),
                _buildVideoControls(),
                Expanded(child: _buildContentTabs()),
              ],
            ),
      bottomNavigationBar: _isFullScreen ? null : _buildBottomActions(),
    );
  }
}
```

## مشغل الفيديو المتقدم

### تكامل Chewie للفيديو
```dart
Widget _buildVideoPlayer() {
  return Container(
    height: _isFullScreen
        ? MediaQuery.of(context).size.height
        : MediaQuery.of(context).size.height * 0.3,
    child: Stack(
      children: [
        // مشغل الفيديو
        _chewieController != null
            ? Chewie(controller: _chewieController!)
            : Container(
                color: Colors.black,
                child: Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),

        // تراكبات الفيديو
        if (!_isFullScreen) _buildVideoOverlays(),

        // مؤشر وضع عدم الاتصال
        if (_isOfflineMode) _buildOfflineIndicator(),
      ],
    ),
  );
}

void _initializeVideoPlayer(String videoUrl) async {
  try {
    _videoController = VideoPlayerController.network(videoUrl);
    await _videoController.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _videoController,
      aspectRatio: 16 / 9,
      autoPlay: false,
      looping: false,
      allowFullScreen: true,
      allowMuting: true,
      showControlsOnInitialize: false,
      placeholder: Container(
        color: Colors.black,
        child: Center(
          child: Image.asset('assets/images/video_placeholder.png'),
        ),
      ),
      errorBuilder: (context, errorMessage) {
        return _buildVideoError(errorMessage);
      },
    );

    // تتبع التقدم
    _videoController.addListener(_onVideoPositionChanged);

    setState(() {});
  } catch (e) {
    _showErrorMessage('فشل في تحميل الفيديو');
  }
}
```

### عناصر التحكم المخصصة
```dart
Widget _buildVideoControls() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.grey.shade100,
      border: Border(top: BorderSide(color: Colors.grey.shade300)),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildControlButton(
          icon: Icons.replay_10,
          label: 'رجوع 10ث',
          onPressed: () => _seekRelative(-10),
        ),
        _buildPlayPauseButton(),
        _buildControlButton(
          icon: Icons.forward_10,
          label: 'تقدم 10ث',
          onPressed: () => _seekRelative(10),
        ),
        _buildControlButton(
          icon: Icons.download_outlined,
          label: 'تحميل',
          onPressed: _isOfflineMode ? null : _downloadVideo,
        ),
        _buildControlButton(
          icon: Icons.speed,
          label: 'السرعة',
          onPressed: _showSpeedDialog,
        ),
        _buildControlButton(
          icon: Icons.settings,
          label: 'إعدادات',
          onPressed: _showVideoSettings,
        ),
      ],
    ),
  );
}

Widget _buildControlButton({
  required IconData icon,
  required String label,
  required VoidCallback? onPressed,
}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        icon: Icon(icon, size: 24),
        onPressed: onPressed,
        color: onPressed != null ? Colors.blue.shade600 : Colors.grey,
      ),
      Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: onPressed != null ? Colors.grey.shade700 : Colors.grey,
        ),
      ),
    ],
  );
}
```

## تبويبات المحتوى

### نظرة عامة على الدرس
```dart
Widget _buildOverviewTab() {
  return SingleChildScrollView(
    padding: EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // عنوان الدرس
        Text(
          currentLesson!.title,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 16),

        // أهداف التعلم
        _buildSectionCard(
          title: 'أهداف التعلم',
          icon: Icons.flag_outlined,
          child: Column(
            children: currentLesson!.learningObjectives.map((objective) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_outline,
                         color: Colors.green, size: 20),
                    SizedBox(width: 8),
                    Expanded(child: Text(objective)),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        SizedBox(height: 16),

        // معلومات المدرب
        _buildInstructorCard(),
        SizedBox(height: 16),

        // تفاصيل إضافية
        _buildLessonDetails(),
      ],
    ),
  );
}

Widget _buildSectionCard({
  required String title,
  required IconData icon,
  required Widget child,
}) {
  return Card(
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.blue.shade600),
              SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade600,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          child,
        ],
      ),
    ),
  );
}
```

### تبويب المنهج
```dart
Widget _buildCurriculumTab() {
  return ListView.builder(
    padding: EdgeInsets.all(16),
    itemCount: currentLesson!.course.modules.length,
    itemBuilder: (context, moduleIndex) {
      final module = currentLesson!.course.modules[moduleIndex];
      return ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: module.isCompleted
              ? Colors.green
              : Colors.grey.shade300,
          child: Icon(
            module.isCompleted
                ? Icons.check
                : Icons.play_arrow,
            color: module.isCompleted
                ? Colors.white
                : Colors.grey.shade600,
          ),
        ),
        title: Text(
          module.title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          '${module.completedLessons}/${module.totalLessons} دروس • ${module.duration} دقيقة',
          style: TextStyle(color: Colors.grey.shade600),
        ),
        children: module.lessons.map((lesson) {
          return _buildLessonListItem(lesson, moduleIndex);
        }).toList(),
      );
    },
  );
}

Widget _buildLessonListItem(Lesson lesson, int moduleIndex) {
  final isCurrentLesson = lesson.id == widget.lessonId;
  final canAccess = lesson.isUnlocked || lesson.isCompleted;

  return ListTile(
    contentPadding: EdgeInsets.symmetric(horizontal: 32, vertical: 4),
    leading: Icon(
      lesson.isCompleted
          ? Icons.check_circle
          : lesson.type == LessonType.video
              ? Icons.play_circle_outline
              : lesson.type == LessonType.quiz
                  ? Icons.quiz_outlined
                  : Icons.article_outlined,
      color: isCurrentLesson
          ? Colors.blue.shade600
          : lesson.isCompleted
              ? Colors.green
              : canAccess
                  ? Colors.grey.shade600
                  : Colors.grey.shade400,
    ),
    title: Text(
      lesson.title,
      style: TextStyle(
        color: isCurrentLesson
            ? Colors.blue.shade600
            : canAccess
                ? Colors.black87
                : Colors.grey.shade500,
        fontWeight: isCurrentLesson ? FontWeight.bold : FontWeight.normal,
      ),
    ),
    subtitle: Row(
      children: [
        if (lesson.duration > 0) ...[
          Icon(Icons.access_time, size: 14, color: Colors.grey),
          SizedBox(width: 4),
          Text('${lesson.duration} دقيقة'),
        ],
        if (lesson.hasDownload) ...[
          SizedBox(width: 12),
          Icon(Icons.download_done, size: 14, color: Colors.green),
          Text('متاح دون اتصال', style: TextStyle(color: Colors.green)),
        ],
      ],
    ),
    trailing: lesson.isLocked
        ? Icon(Icons.lock, color: Colors.grey)
        : isCurrentLesson
            ? Icon(Icons.play_arrow, color: Colors.blue.shade600)
            : null,
    onTap: canAccess ? () => _navigateToLesson(lesson) : null,
  );
}
```

## الوضع دون اتصال

### تحميل وإدارة المحتوى
```dart
class OfflineVideoManager {
  static const String _downloadPath = 'downloads/videos';

  static Future<void> downloadVideo({
    required String videoUrl,
    required String lessonId,
    required Function(double) onProgress,
  }) async {
    try {
      final dio = Dio();
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/$_downloadPath/$lessonId.mp4';

      await dio.download(
        videoUrl,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            onProgress(received / total);
          }
        },
      );

      // حفظ معلومات التحميل في قاعدة البيانات المحلية
      await _saveDownloadInfo(lessonId, filePath);

    } catch (e) {
      throw Exception('فشل في تحميل الفيديو: $e');
    }
  }

  static Future<String?> getOfflineVideoPath(String lessonId) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/$_downloadPath/$lessonId.mp4';

      if (await File(filePath).exists()) {
        return filePath;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<void> deleteOfflineVideo(String lessonId) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/$_downloadPath/$lessonId.mp4';
      final file = File(filePath);

      if (await file.exists()) {
        await file.delete();
        await _removeDownloadInfo(lessonId);
      }
    } catch (e) {
      print('فشل في حذف الفيديو: $e');
    }
  }
}
```

## تتبع التقدم والإحصائيات

### مزامنة التقدم
```dart
class ProgressTracker {
  static Timer? _progressTimer;

  static void startTracking(String lessonId, VideoPlayerController controller) {
    _progressTimer?.cancel();

    _progressTimer = Timer.periodic(Duration(seconds: 5), (timer) async {
      if (!controller.value.isPlaying) return;

      final position = controller.value.position.inSeconds;
      final duration = controller.value.duration.inSeconds;
      final progressPercent = (position / duration * 100).clamp(0, 100);

      // حفظ التقدم محلياً
      await _saveProgressLocally(lessonId, position, progressPercent);

      // مزامنة مع الخادم إذا كان متصلاً
      if (await ConnectivityService.hasConnection()) {
        await _syncProgressWithServer(lessonId, position, progressPercent);
      }
    });
  }

  static void stopTracking() {
    _progressTimer?.cancel();
  }

  static Future<void> _saveProgressLocally(
      String lessonId, int position, double percent) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('lesson_position_$lessonId', position);
    await prefs.setDouble('lesson_progress_$lessonId', percent);
    await prefs.setInt('lesson_timestamp_$lessonId',
        DateTime.now().millisecondsSinceEpoch);
  }

  static Future<void> _syncProgressWithServer(
      String lessonId, int position, double percent) async {
    try {
      await ApiService.updateLessonProgress(
        lessonId: lessonId,
        position: position,
        progressPercent: percent,
      );
    } catch (e) {
      print('فشل في مزامنة التقدم: $e');
    }
  }
}
```

## معالجة الأخطاء والحالات الاستثنائية

### خطأ تشغيل الفيديو
```dart
Widget _buildVideoError(String errorMessage) {
  return Container(
    color: Colors.black,
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            color: Colors.white,
            size: 64,
          ),
          SizedBox(height: 16),
          Text(
            'خطأ في تشغيل الفيديو',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            errorMessage,
            style: TextStyle(color: Colors.white70),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: _retryVideoLoad,
                icon: Icon(Icons.refresh),
                label: Text('إعادة المحاولة'),
              ),
              SizedBox(width: 16),
              if (_hasOfflineVersion())
                ElevatedButton.icon(
                  onPressed: _playOfflineVersion,
                  icon: Icon(Icons.download),
                  label: Text('تشغيل دون اتصال'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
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

**ملف التنفيذ:** `lib/screens/course/course_player_screen.dart`
**الملفات المساعدة:**
- `lib/services/offline_video_manager.dart`
- `lib/services/progress_tracker.dart`
- `lib/models/lesson.dart`
- `lib/widgets/video_controls.dart`
**التبعيات:**
- `video_player`
- `chewie`
- `dio`
- `path_provider`