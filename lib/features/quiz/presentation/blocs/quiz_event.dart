import 'package:equatable/equatable.dart';

abstract class QuizEvent extends Equatable {
  const QuizEvent();

  @override
  List<Object?> get props => [];
}

class LoadQuizSet extends QuizEvent {
  final String level;
  final String category;

  const LoadQuizSet(this.level, this.category);

  @override
  List<Object?> get props => [level, category];
}

class AnswerQuestion extends QuizEvent {
  final int selectedAnswer;

  const AnswerQuestion(this.selectedAnswer);

  @override
  List<Object?> get props => [selectedAnswer];
}

class NextQuestion extends QuizEvent {}

class ResetQuiz extends QuizEvent {}

