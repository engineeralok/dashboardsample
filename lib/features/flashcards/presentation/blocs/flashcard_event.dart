import 'package:equatable/equatable.dart';

abstract class FlashcardEvent extends Equatable {
  const FlashcardEvent();

  @override
  List<Object?> get props => [];
}

class LoadFlashcardSet extends FlashcardEvent {
  final String level;
  final String category;

  const LoadFlashcardSet(this.level, this.category);

  @override
  List<Object?> get props => [level, category];
}

class NextFlashcard extends FlashcardEvent {}

class PreviousFlashcard extends FlashcardEvent {}

class FlipFlashcard extends FlashcardEvent {}

class ShuffleFlashcards extends FlashcardEvent {}

