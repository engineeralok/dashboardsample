// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LessonModel _$LessonModelFromJson(Map<String, dynamic> json) => LessonModel(
  id: json['id'] as String,
  level: json['level'] as String,
  category: json['category'] as String,
  titleHindi: json['title_hindi'] as String,
  titleJapanese: json['title_japanese'] as String,
  description: json['description'] as String,
  content: (json['content'] as List<dynamic>)
      .map((e) => LessonContent.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$LessonModelToJson(LessonModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'level': instance.level,
      'category': instance.category,
      'title_hindi': instance.titleHindi,
      'title_japanese': instance.titleJapanese,
      'description': instance.description,
      'content': instance.content,
    };

LessonContent _$LessonContentFromJson(Map<String, dynamic> json) =>
    LessonContent(
      character: json['character'] as String,
      romanization: json['romanization'] as String,
      hindi: json['hindi'] as String,
      example: json['example'] as String?,
      exampleHindi: json['exampleHindi'] as String?,
      exercises: (json['exercises'] as List<dynamic>?)
          ?.map((e) => ExerciseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LessonContentToJson(LessonContent instance) =>
    <String, dynamic>{
      'character': instance.character,
      'romanization': instance.romanization,
      'hindi': instance.hindi,
      'example': instance.example,
      'exampleHindi': instance.exampleHindi,
      'exercises': instance.exercises?.map((e) => e.toJson()).toList(),
    };
