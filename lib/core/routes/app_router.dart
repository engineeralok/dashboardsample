import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/cupertino_colors.dart';
import '../constants/app_constants.dart';
import '../di/injection.dart';
import '../../screens/splash_screen.dart';
import '../../screens/language_selection_screen.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/lessons/presentation/pages/lessons_page.dart';
import '../../features/lessons/presentation/pages/lesson_detail_page.dart';
import '../../features/flashcards/presentation/pages/flashcards_page.dart';
import '../../features/quiz/presentation/pages/quiz_page.dart';
import '../../features/quiz/presentation/pages/quiz_result_page.dart';
import '../../features/progress/presentation/pages/progress_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';

class AppRouter {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String languageSelection = '/language-selection';
  static const String login = '/login';
  static const String home = '/';
  static const String lessons = '/lessons';
  static const String lessonDetail = '/lessons/:lessonId';
  static const String flashcards = '/flashcards';
  static const String quiz = '/quiz';
  static const String quizResult = '/quiz/result';
  static const String progress = '/progress';

  /// Redirect guard to check if language is selected before accessing protected routes
  static Future<String?> _redirectGuard(
    BuildContext context,
    GoRouterState state,
  ) async {
    // Allow splash, onboarding, language selection, and login screens without check
    if (state.uri.path == splash ||
        state.uri.path == onboarding ||
        state.uri.path == languageSelection ||
        state.uri.path == login) {
      return null;
    }

    // Check if language is selected for all other routes
    try {
      final prefs = getIt<SharedPreferences>();
      final selectedLanguage = prefs.getString(
        AppConstants.keySelectedLanguage,
      );

      if (selectedLanguage == null) {
        // Redirect to language selection if not selected
        return languageSelection;
      }
    } catch (e) {
      // If there's an error accessing SharedPreferences, redirect to language selection
      return languageSelection;
    }

    return null; // No redirect needed
  }

  /// Maps route names to their actual paths for initial route configuration
  static String _getInitialRoutePath() {
    switch (AppConstants.initialRoute) {
      case 'splash':
        return splash;
      case 'onboarding':
        return onboarding;
      case 'languageSelection':
        return languageSelection;
      case 'login':
        return login;
      case 'home':
        return home;
      case 'lessons':
        return lessons;
      case 'flashcards':
        return flashcards;
      case 'quiz':
        return quiz;
      case 'progress':
        return progress;
      default:
        return splash; // Fallback to splash if invalid route name
    }
  }

  static final GoRouter router = GoRouter(
    initialLocation: _getInitialRoutePath(),
    redirect: _redirectGuard,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: languageSelection,
        name: 'languageSelection',
        builder: (context, state) => const LanguageSelectionScreen(),
      ),
      GoRoute(
        path: login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: lessons,
        name: 'lessons',
        builder: (context, state) => const LessonsPage(),
      ),
      GoRoute(
        path: '/lessons/:lessonId',
        name: 'lessonDetail',
        builder: (context, state) {
          final lessonId = state.pathParameters['lessonId']!;
          return LessonDetailPage(lessonId: lessonId);
        },
      ),
      GoRoute(
        path: flashcards,
        name: 'flashcards',
        builder: (context, state) {
          final level = state.uri.queryParameters['level'] ?? 'beginner';
          final category = state.uri.queryParameters['category'] ?? 'hiragana';
          return FlashcardsPage(level: level, category: category);
        },
      ),
      GoRoute(
        path: quiz,
        name: 'quiz',
        builder: (context, state) {
          final level = state.uri.queryParameters['level'] ?? 'beginner';
          final category = state.uri.queryParameters['category'] ?? 'hiragana';
          return QuizPage(level: level, category: category);
        },
      ),
      GoRoute(
        path: quizResult,
        name: 'quizResult',
        builder: (context, state) {
          final score = int.parse(state.uri.queryParameters['score'] ?? '0');
          final total = int.parse(state.uri.queryParameters['total'] ?? '0');
          return QuizResultPage(score: score, total: total);
        },
      ),
      GoRoute(
        path: progress,
        name: 'progress',
        builder: (context, state) => const ProgressPage(),
      ),
    ],
    errorBuilder: (context, state) => CupertinoPageScaffold(
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                CupertinoIcons.exclamationmark_triangle,
                size: 64,
                color: CupertinoAppColors.errorRed,
              ),
              const SizedBox(height: 16),
              Text(
                'Page not found',
                style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
              ),
              const SizedBox(height: 8),
              Text(
                state.uri.toString(),
                style: CupertinoTheme.of(context).textTheme.textStyle,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
