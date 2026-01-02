import 'package:equatable/equatable.dart';
import '../../data/models/exercise_model.dart';

abstract class ExerciseEvent extends Equatable {
  const ExerciseEvent();

  @override
  List<Object?> get props => [];
}

class LoadExercises extends ExerciseEvent {
  final List<ExerciseModel> exercises;

  const LoadExercises(this.exercises);

  @override
  List<Object?> get props => [exercises];
}

class AnswerExercise extends ExerciseEvent {
  final dynamic userAnswer; // Can be int (index), String, or List<String>

  const AnswerExercise(this.userAnswer);

  @override
  List<Object?> get props => [userAnswer];
}

class NextExercise extends ExerciseEvent {}

class RetryExercises extends ExerciseEvent {}

class CompleteExercises extends ExerciseEvent {}

