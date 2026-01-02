import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exercise_model.g.dart';

// Exercise Types Enum
enum ExerciseType {
  @JsonValue('multiple_choice_visual')
  multipleChoiceVisual,
  @JsonValue('multiple_choice_meaning')
  multipleChoiceMeaning,
  @JsonValue('matching')
  matching,
  @JsonValue('fill_blank')
  fillBlank,
  @JsonValue('select_character')
  selectCharacter,
  @JsonValue('writing_stroke')
  writingStroke,
  @JsonValue('writing_keyboard')
  writingKeyboard,
}

// Base Exercise Model
@JsonSerializable()
class ExerciseModel extends Equatable {
  final ExerciseType type;
  final String? question;
  final String? instruction;
  final List<String>? options;
  @JsonKey(name: 'correct_answer')
  final int? correctAnswer;
  final String? explanation;
  
  // For matching exercises
  final List<MatchingPair>? pairs;
  
  // For fill blank exercises
  final String? sentence;
  final String? meaning;
  
  // For select character exercises
  final String? word;
  @JsonKey(name: 'target_character')
  final String? targetCharacter;
  
  // For writing exercises
  final String? character;
  final List<StrokeData>? strokes;
  final String? romaji;

  const ExerciseModel({
    required this.type,
    this.question,
    this.instruction,
    this.options,
    this.correctAnswer,
    this.explanation,
    this.pairs,
    this.sentence,
    this.meaning,
    this.word,
    this.targetCharacter,
    this.character,
    this.strokes,
    this.romaji,
  });

  factory ExerciseModel.fromJson(Map<String, dynamic> json) =>
      _$ExerciseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExerciseModelToJson(this);

  @override
  List<Object?> get props => [
        type,
        question,
        instruction,
        options,
        correctAnswer,
        explanation,
        pairs,
        sentence,
        meaning,
        word,
        targetCharacter,
        character,
        strokes,
        romaji,
      ];
}

// Matching Pair Model
@JsonSerializable()
class MatchingPair extends Equatable {
  final String left;
  final String right;

  const MatchingPair({
    required this.left,
    required this.right,
  });

  factory MatchingPair.fromJson(Map<String, dynamic> json) =>
      _$MatchingPairFromJson(json);

  Map<String, dynamic> toJson() => _$MatchingPairToJson(this);

  @override
  List<Object?> get props => [left, right];
}

// Stroke Data Model
@JsonSerializable()
class StrokeData extends Equatable {
  final String path;
  final int order;

  const StrokeData({
    required this.path,
    required this.order,
  });

  factory StrokeData.fromJson(Map<String, dynamic> json) =>
      _$StrokeDataFromJson(json);

  Map<String, dynamic> toJson() => _$StrokeDataToJson(this);

  @override
  List<Object?> get props => [path, order];
}

// Exercise Score Model (for progress tracking)
class ExerciseScore extends Equatable {
  final String lessonId;
  final String characterId;
  final int totalExercises;
  final int correctAnswers;
  final DateTime completedAt;

  const ExerciseScore({
    required this.lessonId,
    required this.characterId,
    required this.totalExercises,
    required this.correctAnswers,
    required this.completedAt,
  });

  double get accuracy => correctAnswers / totalExercises;

  factory ExerciseScore.fromJson(Map<String, dynamic> json) {
    return ExerciseScore(
      lessonId: json['lesson_id'] as String,
      characterId: json['character_id'] as String,
      totalExercises: json['total_exercises'] as int,
      correctAnswers: json['correct_answers'] as int,
      completedAt: DateTime.parse(json['completed_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lesson_id': lessonId,
      'character_id': characterId,
      'total_exercises': totalExercises,
      'correct_answers': correctAnswers,
      'completed_at': completedAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
        lessonId,
        characterId,
        totalExercises,
        correctAnswers,
        completedAt,
      ];
}

