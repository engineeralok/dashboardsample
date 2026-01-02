import '../../features/lessons/data/models/lesson_model.dart';
import '../../features/progress/data/models/progress_model.dart';
import '../constants/app_constants.dart';

class LevelUnlockService {
  static const double unlockThreshold = 0.8; // 80% completion required

  /// Check if a specific level is unlocked
  static bool isLevelUnlocked(
    String level,
    ProgressModel progress,
    List<LessonModel> allLessons,
  ) {
    // Beginner is always unlocked
    if (level == AppConstants.levelBeginner) {
      return true;
    }

    // For intermediate, check beginner completion
    if (level == AppConstants.levelIntermediate) {
      final beginnerLessons = allLessons
          .where((lesson) => lesson.level == AppConstants.levelBeginner)
          .toList();
      final completionPercentage =
          getLevelCompletionPercentage(AppConstants.levelBeginner, progress, beginnerLessons);
      return completionPercentage >= unlockThreshold;
    }

    // For advanced, check intermediate completion
    if (level == AppConstants.levelAdvanced) {
      final intermediateLessons = allLessons
          .where((lesson) => lesson.level == AppConstants.levelIntermediate)
          .toList();
      final completionPercentage = getLevelCompletionPercentage(
        AppConstants.levelIntermediate,
        progress,
        intermediateLessons,
      );
      return completionPercentage >= unlockThreshold;
    }

    return false;
  }

  /// Calculate completion percentage for a specific level
  static double getLevelCompletionPercentage(
    String level,
    ProgressModel progress,
    List<LessonModel> lessons,
  ) {
    if (lessons.isEmpty) return 0.0;

    final completedCount = lessons
        .where((lesson) => progress.completedLessons.contains(lesson.id))
        .length;

    return completedCount / lessons.length;
  }

  /// Get all unlocked levels
  static List<String> getUnlockedLevels(
    ProgressModel progress,
    List<LessonModel> allLessons,
  ) {
    final unlockedLevels = <String>[];

    // Beginner is always unlocked
    unlockedLevels.add(AppConstants.levelBeginner);

    // Check intermediate
    if (isLevelUnlocked(AppConstants.levelIntermediate, progress, allLessons)) {
      unlockedLevels.add(AppConstants.levelIntermediate);
    }

    // Check advanced
    if (isLevelUnlocked(AppConstants.levelAdvanced, progress, allLessons)) {
      unlockedLevels.add(AppConstants.levelAdvanced);
    }

    return unlockedLevels;
  }

  /// Get completion percentage for a level (0.0 to 1.0)
  static double getLevelProgress(
    String level,
    ProgressModel progress,
    List<LessonModel> allLessons,
  ) {
    final levelLessons = allLessons
        .where((lesson) => lesson.level == level)
        .toList();

    return getLevelCompletionPercentage(level, progress, levelLessons);
  }

  /// Check if a specific lesson is unlocked
  static bool isLessonUnlocked(
    LessonModel lesson,
    ProgressModel progress,
    List<LessonModel> allLessons,
  ) {
    // If the level is unlocked, all lessons in that level are unlocked
    return isLevelUnlocked(lesson.level, progress, allLessons);
  }
}

