# لوحة القيادة الرئيسية (Home Dashboard)

## نظرة عامة
الشاشة الرئيسية المخصصة التي تعرض تقدم المستخدم، الإجراءات السريعة، والتوصيات المخصصة بواسطة الذكاء الاصطناعي.

## التصميم المرئي

### التخطيط العام
```
┌─────────────────────────────────────┐
│ صباح الخير، أحمد      🔔[3] [👤]    │
│ 🔥 5 أيام متتالية                   │
├─────────────────────────────────────┤
│ ┌─ متابعة التعلم ──────────────────┐ │
│ │ 📊 محترف تطوير الأعمال          │ │
│ │ ████████░░░░░ 65%                │ │
│ │ [استئناف الوحدة 3.2]             │ │
│ └─────────────────────────────────────┘ │
│                                     │
│ ┌── الإجراءات السريعة ──────────┐     │
│ │ [📝 اختبار] [📥 تحميل] [🎯 هدف] │ │
│ │ [🤖 AI] [📅 جدولي] [🎓 شهادات]  │ │
│ └─────────────────────────────────────┘ │
│                                     │
│ ┌── موصى لك ──────────────────────┐   │
│ │ بناءً على اهتمامك بـ "التفاوض"    │ │
│ │                                 │ │
│ │ ┌─────────────────────────────┐   │ │
│ │ │ 🎯 الشراكات الاستراتيجية   │   │ │
│ │ │ ⏱️ 15 دقيقة               │   │ │
│ │ └─────────────────────────────┘   │ │
│ └─────────────────────────────────────┘ │
│                                     │
│ ┌── الجلسات القادمة ──────────────┐   │
│ │ الجمعة، 10:00 ص @ BUE           │ │
│ │ 🎪 ورشة عمل التفاوض             │ │
│ │ [عرض التفاصيل]                 │ │
│ └─────────────────────────────────────┘ │
│                                     │
│ [🏠] [📚] [🏫] [👥] [👤]              │
└─────────────────────────────────────┘
```

## هيكل Widget الرئيسي

### الصفحة الرئيسية
```dart
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {

  late UserProgress userProgress;
  late List<Course> recommendedCourses;
  late List<UpcomingSession> upcomingSessions;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: _buildAppBar(),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildContinueLearning()),
            SliverToBoxAdapter(child: _buildQuickActions()),
            SliverToBoxAdapter(child: _buildRecommendations()),
            SliverToBoxAdapter(child: _buildUpcomingSessions()),
            SliverToBoxAdapter(child: _buildFooterSpacing()),
          ],
        ),
      ),
    );
  }
}
```

## قسم الرأس (Header)

### الترحيب وإحصائيات التعلم
```dart
Widget _buildHeader() {
  return Container(
    padding: EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _getGreetingMessage(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade800,
          ),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.local_fire_department,
                 color: Colors.orange, size: 20),
            SizedBox(width: 4),
            Text(
              '${userProgress.learningStreak} أيام متتالية',
              style: TextStyle(
                fontSize: 16,
                color: Colors.orange.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
            Spacer(),
            _buildPointsBadge(),
          ],
        ),
      ],
    ),
  );
}

String _getGreetingMessage() {
  final hour = DateTime.now().hour;
  final userName = AuthService.currentUser?.firstName ?? 'المتعلم';

  if (hour < 12) return 'صباح الخير، $userName';
  if (hour < 17) return 'مساء الخير، $userName';
  return 'مساء الخير، $userName';
}

Widget _buildPointsBadge() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.blue.shade400, Colors.blue.shade600],
      ),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star, color: Colors.white, size: 16),
        SizedBox(width: 4),
        Text(
          '${userProgress.totalPoints}',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}
```

## قسم متابعة التعلم

### بطاقة التقدم الحالي
```dart
Widget _buildContinueLearning() {
  if (userProgress.currentCourse == null) {
    return _buildStartLearningCard();
  }

  return Container(
    margin: EdgeInsets.all(20),
    child: Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade50,
              Colors.blue.shade100,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.play_circle_outline,
                     color: Colors.blue.shade700),
                SizedBox(width: 8),
                Text(
                  'متابعة التعلم',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade700,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              userProgress.currentCourse!.title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            _buildProgressBar(),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _continueLearning,
                icon: Icon(Icons.play_arrow),
                label: Text(
                  'استئناف ${userProgress.currentModule?.title ?? "التعلم"}',
                ),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildProgressBar() {
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${userProgress.completedLessons}/${userProgress.totalLessons} درس',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
          Text(
            '${userProgress.progressPercentage}%',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade700,
            ),
          ),
        ],
      ),
      SizedBox(height: 8),
      LinearProgressIndicator(
        value: userProgress.progressPercentage / 100,
        backgroundColor: Colors.grey.shade300,
        valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade600),
        minHeight: 8,
      ),
    ],
  );
}
```

## الإجراءات السريعة

### أزرار الوصول السريع
```dart
Widget _buildQuickActions() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الإجراءات السريعة',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12),
        GridView.count(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1,
          children: [
            _buildQuickActionButton(
              icon: Icons.quiz_outlined,
              title: 'اختبار سريع',
              color: Colors.purple,
              onTap: () => Navigator.pushNamed(context, '/quick-quiz'),
            ),
            _buildQuickActionButton(
              icon: Icons.download_outlined,
              title: 'تحميل المواد',
              color: Colors.green,
              onTap: () => Navigator.pushNamed(context, '/downloads'),
            ),
            _buildQuickActionButton(
              icon: Icons.track_changes,
              title: 'تتبع الهدف',
              color: Colors.orange,
              onTap: () => Navigator.pushNamed(context, '/goals'),
            ),
            _buildQuickActionButton(
              icon: Icons.smart_toy,
              title: 'مساعد AI',
              color: Colors.blue,
              onTap: () => _showAIAssistant(),
            ),
            _buildQuickActionButton(
              icon: Icons.calendar_today,
              title: 'جدولي',
              color: Colors.red,
              onTap: () => Navigator.pushNamed(context, '/schedule'),
            ),
            _buildQuickActionButton(
              icon: Icons.workspace_premium,
              title: 'شهاداتي',
              color: Colors.amber,
              onTap: () => Navigator.pushNamed(context, '/certificates'),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _buildQuickActionButton({
  required IconData icon,
  required String title,
  required Color color,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 32),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}
```

## التوصيات المدعومة بالذكاء الاصطناعي

### قسم المحتوى المقترح
```dart
Widget _buildRecommendations() {
  return Container(
    margin: EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.auto_awesome, color: Colors.purple),
            SizedBox(width: 8),
            Text(
              'موصى لك',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Text(
          'بناءً على اهتمامك بـ "${userProgress.lastTopic}"',
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
        ),
        SizedBox(height: 16),
        Container(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: recommendedCourses.length,
            itemBuilder: (context, index) {
              return _buildRecommendationCard(recommendedCourses[index]);
            },
          ),
        ),
      ],
    ),
  );
}

Widget _buildRecommendationCard(Course course) {
  return Container(
    width: 200,
    margin: EdgeInsets.only(right: 16),
    child: Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              course.thumbnailUrl,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 100,
                  color: Colors.grey.shade200,
                  child: Icon(Icons.image_not_supported),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 14, color: Colors.grey),
                    SizedBox(width: 4),
                    Text(
                      '${course.duration} دقيقة',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => _navigateToCourse(course),
                    child: Text('ابدأ الآن'),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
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

## شريط التنقل السفلي

### Bottom Navigation
```dart
Widget _buildBottomNavigation() {
  return BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    currentIndex: 0, // Home is selected
    selectedItemColor: Theme.of(context).primaryColor,
    unselectedItemColor: Colors.grey,
    items: [
      BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: 'الرئيسية',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.school),
        label: 'الدورات',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.location_on),
        label: 'الحرم',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.people),
        label: 'المجتمع',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.person),
        label: 'الملف',
      ),
    ],
    onTap: (index) {
      // Navigate to different tabs
      switch (index) {
        case 1:
          Navigator.pushNamed(context, '/courses');
          break;
        case 2:
          Navigator.pushNamed(context, '/campus');
          break;
        case 3:
          Navigator.pushNamed(context, '/community');
          break;
        case 4:
          Navigator.pushNamed(context, '/profile');
          break;
      }
    },
  );
}
```

## إدارة البيانات والحالة

### تحميل بيانات لوحة القيادة
```dart
Future<void> _loadDashboardData() async {
  try {
    setState(() => _isLoading = true);

    final futures = await Future.wait([
      UserService.getUserProgress(),
      CourseService.getRecommendedCourses(),
      ScheduleService.getUpcomingSessions(),
    ]);

    setState(() {
      userProgress = futures[0] as UserProgress;
      recommendedCourses = futures[1] as List<Course>;
      upcomingSessions = futures[2] as List<UpcomingSession>;
      _isLoading = false;
    });

  } catch (e) {
    setState(() => _isLoading = false);
    _showErrorMessage('فشل في تحميل البيانات');
  }
}

Future<void> _refreshData() async {
  await _loadDashboardData();
}
```

## الإشعارات والتحديثات

### مؤشر الإشعارات
```dart
Widget _buildNotificationIcon() {
  return Stack(
    children: [
      IconButton(
        icon: Icon(Icons.notifications_outlined),
        onPressed: () => Navigator.pushNamed(context, '/notifications'),
      ),
      if (notificationCount > 0)
        Positioned(
          right: 8,
          top: 8,
          child: Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(10),
            ),
            constraints: BoxConstraints(minWidth: 16, minHeight: 16),
            child: Text(
              notificationCount > 99 ? '99+' : '$notificationCount',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
    ],
  );
}
```

## الأداء والتحسين

### Lazy Loading للتوصيات
```dart
class RecommendationsList extends StatefulWidget {
  @override
  _RecommendationsListState createState() => _RecommendationsListState();
}

class _RecommendationsListState extends State<RecommendationsList> {
  List<Course> recommendations = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadRecommendations();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading && recommendations.isEmpty) {
      return _buildLoadingShimmer();
    }

    return ListView.builder(
      itemCount: recommendations.length,
      itemBuilder: (context, index) {
        return _buildRecommendationCard(recommendations[index]);
      },
    );
  }

  Widget _buildLoadingShimmer() {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Card(
            child: Container(height: 200),
          ),
        );
      },
    );
  }
}
```

---

**ملف التنفيذ:** `lib/screens/home/home_screen.dart`
**الملفات المساعدة:**
- `lib/models/user_progress.dart`
- `lib/models/course.dart`
- `lib/services/user_service.dart`
- `lib/widgets/quick_action_button.dart`
**التبعيات:**
- `shimmer`
- `cached_network_image`
- `flutter_staggered_animations`