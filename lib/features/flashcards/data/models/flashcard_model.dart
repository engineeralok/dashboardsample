import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'flashcard_model.g.dart';

@JsonSerializable()
class FlashcardSet extends Equatable {
  final String id;
  final String category;
  final String level;
  final String title;
  final List<FlashcardModel> cards;

  const FlashcardSet({
    required this.id,
    required this.category,
    required this.level,
    required this.title,
    required this.cards,
  });

  factory FlashcardSet.fromJson(Map<String, dynamic> json) =>
      _$FlashcardSetFromJson(json);

  Map<String, dynamic> toJson() => _$FlashcardSetToJson(this);

  @override
  List<Object?> get props => [id, category, level, title, cards];
}

@JsonSerializable()
class FlashcardModel extends Equatable {
  final String front;
  final String back;
  final String romaji;

  const FlashcardModel({
    required this.front,
    required this.back,
    required this.romaji,
  });

  factory FlashcardModel.fromJson(Map<String, dynamic> json) =>
      _$FlashcardModelFromJson(json);

  Map<String, dynamic> toJson() => _$FlashcardModelToJson(this);

  @override
  List<Object?> get props => [front, back, romaji];
}

