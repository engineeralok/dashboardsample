import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/exercise_model.dart';
import 'exercise_event.dart';
import 'exercise_state.dart';

class ExerciseBloc extends Bloc<ExerciseEvent, ExerciseState> {
  ExerciseBloc() : super(ExerciseInitial()) {
    on<LoadExercises>(_onLoadExercises);
    on<AnswerExercise>(_onAnswerExercise);
    on<NextExercise>(_onNextExercise);
    on<RetryExercises>(_onRetryExercises);
    on<CompleteExercises>(_onCompleteExercises);
  }

  void _onLoadExercises(
    LoadExercises event,
    Emitter<ExerciseState> emit,
  ) {
    if (event.exercises.isEmpty) {
      emit(const ExerciseError('No exercises available'));
      return;
    }

    emit(ExerciseInProgress(
      exercises: event.exercises,
      currentIndex: 0,
      score: 0,
      results: [],
    ));
  }

  void _onAnswerExercise(
    AnswerExercise event,
    Emitter<ExerciseState> emit,
  ) {
    if (state is! ExerciseInProgress) return;

    final currentState = state as ExerciseInProgress;
    final currentExercise = currentState.exercises[currentState.currentIndex];

    bool isCorrect = false;

    // Check answer based on exercise type
    switch (currentExercise.type) {
      case ExerciseType.multipleChoiceVisual:
      case ExerciseType.multipleChoiceMeaning:
      case ExerciseType.fillBlank:
        if (event.userAnswer is int) {
          isCorrect = event.userAnswer == currentExercise.correctAnswer;
        }
        break;

      case ExerciseType.selectCharacter:
        if (event.userAnswer is String) {
          isCorrect = event.userAnswer == currentExercise.targetCharacter;
        }
        break;

      case ExerciseType.writingKeyboard:
        if (event.userAnswer is String) {
          // Check if the typed romaji matches (trim and compare case-insensitive)
          final userInput = (event.userAnswer as String).trim().toLowerCase();
          final correctAnswer = currentExercise.romaji?.trim().toLowerCase() ?? '';
          isCorrect = userInput == correctAnswer && correctAnswer.isNotEmpty;
        }
        break;

      case ExerciseType.matching:
        // For matching, userAnswer should be a list of matched indices
        if (event.userAnswer is List) {
          // Assume correct if user completes all matches
          isCorrect = true;
        }
        break;

      case ExerciseType.writingStroke:
        // For stroke order, assume correct if validation passes
        if (event.userAnswer is bool) {
          isCorrect = event.userAnswer;
        }
        break;
    }

    final newScore = isCorrect ? currentState.score + 1 : currentState.score;

    emit(currentState.copyWith(
      score: newScore,
      showFeedback: true,
      isCorrect: isCorrect,
      selectedAnswer: event.userAnswer,
    ));
  }

  void _onNextExercise(
    NextExercise event,
    Emitter<ExerciseState> emit,
  ) {
    if (state is! ExerciseInProgress) return;

    final currentState = state as ExerciseInProgress;
    final newResults = [...currentState.results, currentState.isCorrect ?? false];

    final nextIndex = currentState.currentIndex + 1;

    if (nextIndex < currentState.exercises.length) {
      emit(ExerciseInProgress(
        exercises: currentState.exercises,
        currentIndex: nextIndex,
        score: currentState.score,
        results: newResults,
        showFeedback: false,
        selectedAnswer: null,
      ));
    } else {
      // All exercises completed
      emit(ExerciseCompleted(
        totalExercises: currentState.exercises.length,
        score: currentState.score,
        results: newResults,
      ));
    }
  }

  void _onRetryExercises(
    RetryExercises event,
    Emitter<ExerciseState> emit,
  ) {
    if (state is ExerciseCompleted) {
      // Restart with same exercises
      emit(ExerciseInitial());
    }
  }

  void _onCompleteExercises(
    CompleteExercises event,
    Emitter<ExerciseState> emit,
  ) {
    if (state is ExerciseInProgress) {
      final currentState = state as ExerciseInProgress;
      emit(ExerciseCompleted(
        totalExercises: currentState.exercises.length,
        score: currentState.score,
        results: currentState.results,
      ));
    }
  }
}

