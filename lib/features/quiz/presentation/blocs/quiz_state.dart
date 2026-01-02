import 'package:equatable/equatable.dart';
import '../../data/models/quiz_model.dart';

abstract class QuizState extends Equatable {
  const QuizState();

  @override
  List<Object?> get props => [];
}

class QuizInitial extends QuizState {}

class QuizLoading extends QuizState {}

class QuizInProgress extends QuizState {
  final QuizSet quizSet;
  final int currentQuestionIndex;
  final int score;
  final List<int?> userAnswers;
  final int? selectedAnswer;
  final bool showAnswer;

  const QuizInProgress({
    required this.quizSet,
    required this.currentQuestionIndex,
    required this.score,
    required this.userAnswers,
    this.selectedAnswer,
    this.showAnswer = false,
  });

  @override
  List<Object?> get props => [
        quizSet,
        currentQuestionIndex,
        score,
        userAnswers,
        selectedAnswer,
        showAnswer,
      ];

  QuizInProgress copyWith({
    QuizSet? quizSet,
    int? currentQuestionIndex,
    int? score,
    List<int?>? userAnswers,
    int? selectedAnswer,
    bool? showAnswer,
  }) {
    return QuizInProgress(
      quizSet: quizSet ?? this.quizSet,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      score: score ?? this.score,
      userAnswers: userAnswers ?? this.userAnswers,
      selectedAnswer: selectedAnswer,
      showAnswer: showAnswer ?? this.showAnswer,
    );
  }
}

class QuizCompleted extends QuizState {
  final QuizSet quizSet;
  final int score;
  final List<int?> userAnswers;

  const QuizCompleted({
    required this.quizSet,
    required this.score,
    required this.userAnswers,
  });

  @override
  List<Object?> get props => [quizSet, score, userAnswers];
}

class QuizError extends QuizState {
  final String message;

  const QuizError(this.message);

  @override
  List<Object?> get props => [message];
}

