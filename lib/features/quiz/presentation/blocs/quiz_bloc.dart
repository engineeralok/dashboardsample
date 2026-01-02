import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/quiz_repository.dart';
import '../../../progress/data/repositories/progress_repository.dart';
import 'quiz_event.dart';
import 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final QuizRepository quizRepository;
  final ProgressRepository progressRepository;

  QuizBloc({
    required this.quizRepository,
    required this.progressRepository,
  }) : super(QuizInitial()) {
    on<LoadQuizSet>(_onLoadQuizSet);
    on<AnswerQuestion>(_onAnswerQuestion);
    on<NextQuestion>(_onNextQuestion);
    on<ResetQuiz>(_onResetQuiz);
  }

  Future<void> _onLoadQuizSet(
    LoadQuizSet event,
    Emitter<QuizState> emit,
  ) async {
    emit(QuizLoading());
    try {
      final quizSet = await quizRepository.getQuizSet(
        event.level,
        event.category,
      );
      emit(QuizInProgress(
        quizSet: quizSet,
        currentQuestionIndex: 0,
        score: 0,
        userAnswers: List.filled(quizSet.questions.length, null),
      ));
    } catch (e) {
      emit(QuizError(e.toString()));
    }
  }

  void _onAnswerQuestion(
    AnswerQuestion event,
    Emitter<QuizState> emit,
  ) {
    if (state is QuizInProgress) {
      final currentState = state as QuizInProgress;
      final currentQuestion =
          currentState.quizSet.questions[currentState.currentQuestionIndex];
      final isCorrect = event.selectedAnswer == currentQuestion.correctAnswer;

      final updatedAnswers = List<int?>.from(currentState.userAnswers);
      updatedAnswers[currentState.currentQuestionIndex] = event.selectedAnswer;

      final newScore = isCorrect ? currentState.score + 1 : currentState.score;

      emit(currentState.copyWith(
        selectedAnswer: event.selectedAnswer,
        showAnswer: true,
        score: newScore,
        userAnswers: updatedAnswers,
      ));
    }
  }

  Future<void> _onNextQuestion(
    NextQuestion event,
    Emitter<QuizState> emit,
  ) async {
    if (state is QuizInProgress) {
      final currentState = state as QuizInProgress;
      final nextIndex = currentState.currentQuestionIndex + 1;

      if (nextIndex < currentState.quizSet.questions.length) {
        emit(currentState.copyWith(
          currentQuestionIndex: nextIndex,
          selectedAnswer: null,
          showAnswer: false,
        ));
      } else {
        // Quiz completed, save score
        await progressRepository.saveQuizScore(
          currentState.quizSet.id,
          currentState.score,
        );
        
        emit(QuizCompleted(
          quizSet: currentState.quizSet,
          score: currentState.score,
          userAnswers: currentState.userAnswers,
        ));
      }
    }
  }

  void _onResetQuiz(
    ResetQuiz event,
    Emitter<QuizState> emit,
  ) {
    if (state is QuizCompleted) {
      final currentState = state as QuizCompleted;
      emit(QuizInProgress(
        quizSet: currentState.quizSet,
        currentQuestionIndex: 0,
        score: 0,
        userAnswers: List.filled(currentState.quizSet.questions.length, null),
      ));
    }
  }
}

