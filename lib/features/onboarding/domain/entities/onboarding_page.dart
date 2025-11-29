import 'package:equatable/equatable.dart';

class OnboardingPage extends Equatable {
  final String id;
  final String titleAr;
  final String titleEn;
  final String descriptionAr;
  final String descriptionEn;
  final String illustration;
  final List<String> features;

  const OnboardingPage({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.illustration,
    required this.features,
  });

  String getTitle(String languageCode) {
    return languageCode == 'ar' ? titleAr : titleEn;
  }

  String getDescription(String languageCode) {
    return languageCode == 'ar' ? descriptionAr : descriptionEn;
  }

  @override
  List<Object?> get props => [
        id,
        titleAr,
        titleEn,
        descriptionAr,
        descriptionEn,
        illustration,
        features,
      ];

  static const List<OnboardingPage> pages = [
    OnboardingPage(
      id: 'welcome',
      titleAr: 'مرحباً بك في معهد تطوير الأعمال',
      titleEn: 'Welcome to Business Development Institute',
      descriptionAr: 'منصة تعليمية متكاملة لتطوير مهاراتك في ريادة الأعمال والإدارة مع تطبيقات الذكاء الاصطناعي',
      descriptionEn: 'Complete learning platform to develop your entrepreneurship and management skills with AI applications',
      illustration: 'welcome',
      features: ['تعلم تفاعلي', 'أدوات ذكية', 'مجتمع ريادي'],
    ),
    OnboardingPage(
      id: 'learning',
      titleAr: 'تعلم بطريقة عملية وتفاعلية',
      titleEn: 'Learn Practically and Interactively',
      descriptionAr: 'دورات تعليمية متقدمة مع مختبرات عملية وتطبيقات مباشرة لكل ما تتعلمه',
      descriptionEn: 'Advanced courses with practical labs and direct applications for everything you learn',
      illustration: 'learning',
      features: ['دورات متخصصة', 'مختبرات عملية', 'شهادات معتمدة'],
    ),
    OnboardingPage(
      id: 'ai_tools',
      titleAr: 'أدوات ذكية لتطوير مشروعك',
      titleEn: 'Smart Tools for Your Business',
      descriptionAr: 'مجموعة من أدوات الذكاء الاصطناعي لمساعدتك في إنشاء وتطوير مشروعك بطريقة احترافية',
      descriptionEn: 'AI-powered tools to help you create and develop your business professionally',
      illustration: 'ai_tools',
      features: ['Business Canvas', 'تحليل السوق', 'استراتيجيات الذكاء الاصطناعي'],
    ),
    OnboardingPage(
      id: 'community',
      titleAr: 'انضم لمجتمع رواد الأعمال',
      titleEn: 'Join the Entrepreneurship Community',
      descriptionAr: 'تواصل مع رواد أعمال آخرين، شارك تجربتك، واحصل على الدعم والإرشاد من الخبراء',
      descriptionEn: 'Connect with other entrepreneurs, share your experience, and get support from experts',
      illustration: 'community',
      features: ['شبكة تواصل', 'إرشاد مهني', 'فرص استثمار'],
    ),
  ];
}