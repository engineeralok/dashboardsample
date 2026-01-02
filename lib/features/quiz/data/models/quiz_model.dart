import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'quiz_model.g.dart';

@JsonSerializable()
class QuizSet extends Equatable {
  final String id;
  final String category;
  final String level;
  final String title;
  final List<QuizQuestion> questions;

  const QuizSet({
    required this.id,
    required this.category,
    required this.level,
    required this.title,
    required this.questions,
  });

  factory QuizSet.fromJson(Map<String, dynamic> json) =>
      _$QuizSetFromJson(json);

  Map<String, dynamic> toJson() => _$QuizSetToJson(this);

  @override
  List<Object?> get props => [id, category, level, title, questions];
}

@JsonSerializable()
class QuizQuestion extends Equatable {
  final String question;
  final List<String> options;
  @JsonKey(name: 'correct_answer')
  final int correctAnswer;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) =>
      _$QuizQuestionFromJson(json);

  Map<String, dynamic> toJson() => _$QuizQuestionToJson(this);

  @override
  List<Object?> get props => [question, options, correctAnswer, explanation];
}

