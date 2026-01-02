// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExerciseModel _$ExerciseModelFromJson(Map<String, dynamic> json) =>
    ExerciseModel(
      type: $enumDecode(_$ExerciseTypeEnumMap, json['type']),
      question: json['question'] as String?,
      instruction: json['instruction'] as String?,
      options: (json['options'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      correctAnswer: (json['correct_answer'] as num?)?.toInt(),
      explanation: json['explanation'] as String?,
      pairs: (json['pairs'] as List<dynamic>?)
          ?.map((e) => MatchingPair.fromJson(e as Map<String, dynamic>))
          .toList(),
      sentence: json['sentence'] as String?,
      meaning: json['meaning'] as String?,
      word: json['word'] as String?,
      targetCharacter: json['target_character'] as String?,
      character: json['character'] as String?,
      strokes: (json['strokes'] as List<dynamic>?)
          ?.map((e) => StrokeData.fromJson(e as Map<String, dynamic>))
          .toList(),
      romaji: json['romaji'] as String?,
    );

Map<String, dynamic> _$ExerciseModelToJson(ExerciseModel instance) =>
    <String, dynamic>{
      'type': _$ExerciseTypeEnumMap[instance.type]!,
      'question': instance.question,
      'instruction': instance.instruction,
      'options': instance.options,
      'correct_answer': instance.correctAnswer,
      'explanation': instance.explanation,
      'pairs': instance.pairs,
      'sentence': instance.sentence,
      'meaning': instance.meaning,
      'word': instance.word,
      'target_character': instance.targetCharacter,
      'character': instance.character,
      'strokes': instance.strokes,
      'romaji': instance.romaji,
    };

const _$ExerciseTypeEnumMap = {
  ExerciseType.multipleChoiceVisual: 'multiple_choice_visual',
  ExerciseType.multipleChoiceMeaning: 'multiple_choice_meaning',
  ExerciseType.matching: 'matching',
  ExerciseType.fillBlank: 'fill_blank',
  ExerciseType.selectCharacter: 'select_character',
  ExerciseType.writingStroke: 'writing_stroke',
  ExerciseType.writingKeyboard: 'writing_keyboard',
};

MatchingPair _$MatchingPairFromJson(Map<String, dynamic> json) =>
    MatchingPair(left: json['left'] as String, right: json['right'] as String);

Map<String, dynamic> _$MatchingPairToJson(MatchingPair instance) =>
    <String, dynamic>{'left': instance.left, 'right': instance.right};

StrokeData _$StrokeDataFromJson(Map<String, dynamic> json) => StrokeData(
  path: json['path'] as String,
  order: (json['order'] as num).toInt(),
);

Map<String, dynamic> _$StrokeDataToJson(StrokeData instance) =>
    <String, dynamic>{'path': instance.path, 'order': instance.order};
