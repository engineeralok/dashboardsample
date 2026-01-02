// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuizSet _$QuizSetFromJson(Map<String, dynamic> json) => QuizSet(
  id: json['id'] as String,
  category: json['category'] as String,
  level: json['level'] as String,
  title: json['title'] as String,
  questions: (json['questions'] as List<dynamic>)
      .map((e) => QuizQuestion.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$QuizSetToJson(QuizSet instance) => <String, dynamic>{
  'id': instance.id,
  'category': instance.category,
  'level': instance.level,
  'title': instance.title,
  'questions': instance.questions,
};

QuizQuestion _$QuizQuestionFromJson(Map<String, dynamic> json) => QuizQuestion(
  question: json['question'] as String,
  options: (json['options'] as List<dynamic>).map((e) => e as String).toList(),
  correctAnswer: (json['correct_answer'] as num).toInt(),
  explanation: json['explanation'] as String,
);

Map<String, dynamic> _$QuizQuestionToJson(QuizQuestion instance) =>
    <String, dynamic>{
      'question': instance.question,
      'options': instance.options,
      'correct_answer': instance.correctAnswer,
      'explanation': instance.explanation,
    };
