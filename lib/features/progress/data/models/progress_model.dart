import 'package:equatable/equatable.dart';

class ProgressModel extends Equatable {
  final List<String> completedLessons;
  final Map<String, int> quizScores;
  final Map<String, Map<String, dynamic>> exerciseScores;
  final int currentStreak;
  final DateTime lastAccessDate;
  final int totalScore;

  const ProgressModel({
    required this.completedLessons,
    required this.quizScores,
    required this.exerciseScores,
    required this.currentStreak,
    required this.lastAccessDate,
    required this.totalScore,
  });

  factory ProgressModel.empty() {
    return ProgressModel(
      completedLessons: const [],
      quizScores: const {},
      exerciseScores: const {},
      currentStreak: 0,
      lastAccessDate: DateTime.now(),
      totalScore: 0,
    );
  }

  factory ProgressModel.fromJson(Map<String, dynamic> json) {
    return ProgressModel(
      completedLessons: List<String>.from(json['completed_lessons'] ?? []),
      quizScores: Map<String, int>.from(json['quiz_scores'] ?? {}),
      exerciseScores: Map<String, Map<String, dynamic>>.from(
        (json['exercise_scores'] ?? {}).map(
          (key, value) => MapEntry(
            key,
            Map<String, dynamic>.from(value),
          ),
        ),
      ),
      currentStreak: json['current_streak'] ?? 0,
      lastAccessDate: DateTime.parse(
        json['last_access_date'] ?? DateTime.now().toIso8601String(),
      ),
      totalScore: json['total_score'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'completed_lessons': completedLessons,
      'quiz_scores': quizScores,
      'exercise_scores': exerciseScores,
      'current_streak': currentStreak,
      'last_access_date': lastAccessDate.toIso8601String(),
      'total_score': totalScore,
    };
  }

  ProgressModel copyWith({
    List<String>? completedLessons,
    Map<String, int>? quizScores,
    Map<String, Map<String, dynamic>>? exerciseScores,
    int? currentStreak,
    DateTime? lastAccessDate,
    int? totalScore,
  }) {
    return ProgressModel(
      completedLessons: completedLessons ?? this.completedLessons,
      quizScores: quizScores ?? this.quizScores,
      exerciseScores: exerciseScores ?? this.exerciseScores,
      currentStreak: currentStreak ?? this.currentStreak,
      lastAccessDate: lastAccessDate ?? this.lastAccessDate,
      totalScore: totalScore ?? this.totalScore,
    );
  }

  @override
  List<Object?> get props => [
        completedLessons,
        quizScores,
        exerciseScores,
        currentStreak,
        lastAccessDate,
        totalScore,
      ];
}

