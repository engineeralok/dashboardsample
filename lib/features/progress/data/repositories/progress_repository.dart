import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/progress_model.dart';

class ProgressRepository {
  final SharedPreferences _prefs;
  static const String keyExerciseScores = 'exercise_scores';

  ProgressRepository(this._prefs);

  Future<ProgressModel> getProgress() async {
    try {
      final completedLessons = _prefs.getStringList(
            AppConstants.keyCompletedLessons,
          ) ??
          [];

      final quizScoresJson = _prefs.getString(AppConstants.keyQuizScores);
      final quizScores = quizScoresJson != null
          ? Map<String, int>.from(json.decode(quizScoresJson))
          : <String, int>{};

      final exerciseScoresJson = _prefs.getString(keyExerciseScores);
      final exerciseScores = exerciseScoresJson != null
          ? Map<String, Map<String, dynamic>>.from(
              (json.decode(exerciseScoresJson) as Map).map(
                (key, value) => MapEntry(
                  key.toString(),
                  Map<String, dynamic>.from(value),
                ),
              ),
            )
          : <String, Map<String, dynamic>>{};

      final currentStreak = _prefs.getInt(AppConstants.keyCurrentStreak) ?? 0;

      final lastAccessDateString = _prefs.getString(
        AppConstants.keyLastAccessDate,
      );
      final lastAccessDate = lastAccessDateString != null
          ? DateTime.parse(lastAccessDateString)
          : DateTime.now();

      final totalScore = _prefs.getInt(AppConstants.keyTotalScore) ?? 0;

      return ProgressModel(
        completedLessons: completedLessons,
        quizScores: quizScores,
        exerciseScores: exerciseScores,
        currentStreak: currentStreak,
        lastAccessDate: lastAccessDate,
        totalScore: totalScore,
      );
    } catch (e) {
      return ProgressModel.empty();
    }
  }

  Future<void> saveProgress(ProgressModel progress) async {
    try {
      await _prefs.setStringList(
        AppConstants.keyCompletedLessons,
        progress.completedLessons,
      );

      await _prefs.setString(
        AppConstants.keyQuizScores,
        json.encode(progress.quizScores),
      );

      await _prefs.setString(
        keyExerciseScores,
        json.encode(progress.exerciseScores),
      );

      await _prefs.setInt(
        AppConstants.keyCurrentStreak,
        progress.currentStreak,
      );

      await _prefs.setString(
        AppConstants.keyLastAccessDate,
        progress.lastAccessDate.toIso8601String(),
      );

      await _prefs.setInt(
        AppConstants.keyTotalScore,
        progress.totalScore,
      );
    } catch (e) {
      throw Exception('Failed to save progress: $e');
    }
  }

  Future<void> saveExerciseScore({
    required String characterId,
    required int totalExercises,
    required int correctAnswers,
  }) async {
    final progress = await getProgress();
    final updatedExerciseScores = Map<String, Map<String, dynamic>>.from(
      progress.exerciseScores,
    );

    updatedExerciseScores[characterId] = {
      'total_exercises': totalExercises,
      'correct_answers': correctAnswers,
      'completed_at': DateTime.now().toIso8601String(),
    };

    final updatedProgress = progress.copyWith(
      exerciseScores: updatedExerciseScores,
      totalScore: progress.totalScore + correctAnswers,
    );

    await saveProgress(updatedProgress);
  }

  Future<void> markLessonComplete(String lessonId) async {
    final progress = await getProgress();
    if (!progress.completedLessons.contains(lessonId)) {
      final updatedProgress = progress.copyWith(
        completedLessons: [...progress.completedLessons, lessonId],
      );
      await saveProgress(updatedProgress);
    }
  }

  Future<void> saveQuizScore(String quizId, int score) async {
    final progress = await getProgress();
    final updatedQuizScores = Map<String, int>.from(progress.quizScores);
    updatedQuizScores[quizId] = score;

    final updatedProgress = progress.copyWith(
      quizScores: updatedQuizScores,
      totalScore: progress.totalScore + score,
    );
    await saveProgress(updatedProgress);
  }

  Future<void> updateStreak() async {
    final progress = await getProgress();
    final now = DateTime.now();
    final lastAccess = progress.lastAccessDate;

    final daysDifference = now.difference(lastAccess).inDays;

    int newStreak;
    if (daysDifference == 0) {
      // Same day, no change
      newStreak = progress.currentStreak;
    } else if (daysDifference == 1) {
      // Consecutive day, increment streak
      newStreak = progress.currentStreak + 1;
    } else {
      // Streak broken, reset to 1
      newStreak = 1;
    }

    final updatedProgress = progress.copyWith(
      currentStreak: newStreak,
      lastAccessDate: now,
    );
    await saveProgress(updatedProgress);
  }
}

