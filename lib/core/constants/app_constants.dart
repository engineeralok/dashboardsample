class AppConstants {
  // App Info
  static const String appName = 'Minako Dash';
  static const String appVersion = '1.0.0';

  // Learning Levels
  static const String levelBeginner = 'beginner';
  static const String levelIntermediate = 'intermediate';
  static const String levelAdvanced = 'advanced';

  // Categories
  static const String categoryHiragana = 'hiragana';
  static const String categoryKatakana = 'katakana';
  static const String categoryKanji = 'kanji';
  static const String categoryNumbers = 'numbers';
  static const String categoryGrammar = 'grammar';
  static const String categoryVocabulary = 'vocabulary';

  // Asset Paths
  static const String lessonsPath = 'assets/data/lessons/';
  static const String flashcardsPath = 'assets/data/flashcards/';
  static const String quizzesPath = 'assets/data/quizzes/';

  // SharedPreferences Keys
  static const String keyCompletedLessons = 'completed_lessons';
  static const String keyQuizScores = 'quiz_scores';
  static const String keyCurrentStreak = 'current_streak';
  static const String keyLastAccessDate = 'last_access_date';
  static const String keyTotalScore = 'total_score';
  static const String keySelectedLanguage = 'selected_language';
  static const String keyOnboardingCompleted = 'onboarding_completed';

  // Language Options
  static const String languageHindi = 'hindi';
  static const String languageHinglish = 'hinglish';
  static const String languageEnglish = 'english';

  // UI Hindi Text
  static const String welcomeMessage = 'स्वागत है, Minako Dash में!';
  static const String lessonsHindi = 'पाठ (Lessons)';
  static const String flashcardsHindi = 'फ्लैशकार्ड (Flashcards)';
  static const String quizHindi = 'क्विज़ (Quiz)';
  static const String progressHindi = 'प्रगति (Progress)';
  static const String beginnerHindi = 'शुरुआती (Beginner)';
  static const String intermediateHindi = 'मध्यवर्ती (Intermediate)';
  static const String advancedHindi = 'उन्नत (Advanced)';

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // Splash Screen Constants
  static const Duration splashDuration = Duration(milliseconds: 3500);
  static const Duration splashAnimationDuration = Duration(milliseconds: 800);
  static const Duration splashProgressDuration = Duration(milliseconds: 2500);

  // Splash Screen Colors - Dark Mode
  static const int splashBackgroundDark = 0xFF1A0F2E;
  static const int splashBackgroundLight = 0xFF2A1B4D;
  static const int splashMascotBg = 0xFFB3E5FC;
  static const int splashTextPrimary = 0xFFFFFFFF;
  static const int splashTextSecondary = 0xFFE0E0E0;
  static const int splashAccentTeal = 0xFF00BCD4;
  static const int splashAccentPink = 0xFFE91E63;

  // Splash Screen Colors - Light Mode
  static const int splashBackgroundLightTop = 0xFFF5F0FF; // Light purple top
  static const int splashBackgroundLightBottom = 0xFFFFFFFF; // White bottom
  static const int splashTextPrimaryLight = 0xFF1C1C1E; // Dark text
  static const int splashTextSecondaryLight = 0xFF3A3A3C; // Dark gray text

  // Splash Screen Asset Paths
  static const String splashMascotImage = 'assets/images/minako_maskot_img.png';

  // Development/Testing Configuration
  // Change this to test different screens during development
  // Available routes: splash, onboarding, languageSelection, login, home, lessons, flashcards, quiz, progress
  static const String initialRoute =
      'onboarding'; // Change this to test different screens
}
