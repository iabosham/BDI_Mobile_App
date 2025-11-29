import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/app/presentation/bloc/app_bloc.dart';
import '../../features/app/presentation/pages/splash_screen.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/onboarding/presentation/pages/onboarding_screen.dart';
import 'routes.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();

  static GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    debugLogDiagnostics: true,
    initialLocation: Routes.splash,
    redirect: _redirect,
    routes: [
      GoRoute(
        path: Routes.splash,
        name: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.onboarding,
        name: Routes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: Routes.login,
        name: Routes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.register,
        name: Routes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: Routes.home,
        name: Routes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.profile,
        name: Routes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );

  static String? _redirect(BuildContext context, GoRouterState state) {
    final appState = context.read<AppBloc>().state;
    final authState = context.read<AuthBloc>().state;

    // إذا كان التطبيق في وضع التحميل
    if (appState is AppLoading) {
      return Routes.splash;
    }

    // إذا كان التطبيق في وضع الصيانة أو يحتاج تحديث
    if (appState is AppMaintenanceMode || appState is AppUpdateRequired) {
      return Routes.splash; // أو صفحة خاصة للصيانة/التحديث
    }

    // إذا كان التطبيق جاهز
    if (appState is AppReady) {
      final initData = appState.initData;

      // إذا كان أول تشغيل ولم يكمل المستخدم التعريف بالتطبيق
      if (initData.isFirstLaunch || !initData.hasCompletedOnboarding) {
        if (state.matchedLocation != Routes.onboarding) {
          return Routes.onboarding;
        }
      }
      // إذا لم يكن المستخدم مسجل دخول
      else if (!initData.isUserLoggedIn && authState is AuthUnauthenticated) {
        if (state.matchedLocation != Routes.login &&
            state.matchedLocation != Routes.register) {
          return Routes.login;
        }
      }
      // إذا كان المستخدم مسجل دخول
      else if (initData.isUserLoggedIn || authState is AuthAuthenticated) {
        if (state.matchedLocation == Routes.login ||
            state.matchedLocation == Routes.register ||
            state.matchedLocation == Routes.onboarding ||
            state.matchedLocation == Routes.splash) {
          return Routes.home;
        }
      }
    }

    return null;
  }
}

// Placeholder Screens - في التطبيق الحقيقي، يجب إنشاء هذه الشاشات

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: const Center(
        child: Text('Login Screen'),
      ),
    );
  }
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: const Center(
        child: Text('Register Screen'),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(
        child: Text('Home Screen'),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(
        child: Text('Profile Screen'),
      ),
    );
  }
}