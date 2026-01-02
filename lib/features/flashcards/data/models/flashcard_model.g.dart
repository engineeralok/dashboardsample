// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flashcard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FlashcardSet _$FlashcardSetFromJson(Map<String, dynamic> json) => FlashcardSet(
  id: json['id'] as String,
  category: json['category'] as String,
  level: json['level'] as String,
  title: json['title'] as String,
  cards: (json['cards'] as List<dynamic>)
      .map((e) => FlashcardModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$FlashcardSetToJson(FlashcardSet instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'level': instance.level,
      'title': instance.title,
      'cards': instance.cards,
    };

FlashcardModel _$FlashcardModelFromJson(Map<String, dynamic> json) =>
    FlashcardModel(
      front: json['front'] as String,
      back: json['back'] as String,
      romaji: json['romaji'] as String,
    );

Map<String, dynamic> _$FlashcardModelToJson(FlashcardModel instance) =>
    <String, dynamic>{
      'front': instance.front,
      'back': instance.back,
      'romaji': instance.romaji,
    };
