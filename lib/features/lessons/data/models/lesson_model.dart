import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'exercise_model.dart';

part 'lesson_model.g.dart';

@JsonSerializable()
class LessonModel extends Equatable {
  final String id;
  final String level;
  final String category;
  @JsonKey(name: 'title_hindi')
  final String titleHindi;
  @JsonKey(name: 'title_japanese')
  final String titleJapanese;
  final String description;
  final List<LessonContent> content;

  const LessonModel({
    required this.id,
    required this.level,
    required this.category,
    required this.titleHindi,
    required this.titleJapanese,
    required this.description,
    required this.content,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) =>
      _$LessonModelFromJson(json);

  Map<String, dynamic> toJson() => _$LessonModelToJson(this);

  @override
  List<Object?> get props => [
        id,
        level,
        category,
        titleHindi,
        titleJapanese,
        description,
        content,
      ];
}

@JsonSerializable(explicitToJson: true)
class LessonContent extends Equatable {
  final String character;
  final String romanization;
  final String hindi;
  final String? example;
  final String? exampleHindi;
  final List<ExerciseModel>? exercises;

  const LessonContent({
    required this.character,
    required this.romanization,
    required this.hindi,
    this.example,
    this.exampleHindi,
    this.exercises,
  });

  factory LessonContent.fromJson(Map<String, dynamic> json) =>
      _$LessonContentFromJson(json);

  Map<String, dynamic> toJson() => _$LessonContentToJson(this);

  @override
  List<Object?> get props => [
        character,
        romanization,
        hindi,
        example,
        exampleHindi,
        exercises,
      ];
}

