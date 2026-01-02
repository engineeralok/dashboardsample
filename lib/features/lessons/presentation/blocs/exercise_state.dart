import 'package:equatable/equatable.dart';
import '../../data/models/exercise_model.dart';

abstract class ExerciseState extends Equatable {
  const ExerciseState();

  @override
  List<Object?> get props => [];
}

class ExerciseInitial extends ExerciseState {}

class ExerciseLoading extends ExerciseState {}

class ExerciseInProgress extends ExerciseState {
  final List<ExerciseModel> exercises;
  final int currentIndex;
  final int score;
  final List<bool> results; // true for correct, false for incorrect
  final bool showFeedback;
  final bool? isCorrect;
  final dynamic selectedAnswer; // Can be int (index), String, or List<String>

  const ExerciseInProgress({
    required this.exercises,
    required this.currentIndex,
    required this.score,
    required this.results,
    this.showFeedback = false,
    this.isCorrect,
    this.selectedAnswer,
  });

  @override
  List<Object?> get props => [
        exercises,
        currentIndex,
        score,
        results,
        showFeedback,
        isCorrect,
        selectedAnswer,
      ];

  ExerciseInProgress copyWith({
    List<ExerciseModel>? exercises,
    int? currentIndex,
    int? score,
    List<bool>? results,
    bool? showFeedback,
    bool? isCorrect,
    dynamic selectedAnswer,
  }) {
    return ExerciseInProgress(
      exercises: exercises ?? this.exercises,
      currentIndex: currentIndex ?? this.currentIndex,
      score: score ?? this.score,
      results: results ?? this.results,
      showFeedback: showFeedback ?? this.showFeedback,
      isCorrect: isCorrect,
      selectedAnswer: selectedAnswer,
    );
  }
}

class ExerciseCompleted extends ExerciseState {
  final int totalExercises;
  final int score;
  final List<bool> results;

  const ExerciseCompleted({
    required this.totalExercises,
    required this.score,
    required this.results,
  });

  double get accuracy => score / totalExercises;

  @override
  List<Object?> get props => [totalExercises, score, results];
}

class ExerciseError extends ExerciseState {
  final String message;

  const ExerciseError(this.message);

  @override
  List<Object?> get props => [message];
}

