import 'package:equatable/equatable.dart';
import '../../data/models/flashcard_model.dart';

abstract class FlashcardState extends Equatable {
  const FlashcardState();

  @override
  List<Object?> get props => [];
}

class FlashcardInitial extends FlashcardState {}

class FlashcardLoading extends FlashcardState {}

class FlashcardLoaded extends FlashcardState {
  final FlashcardSet flashcardSet;
  final int currentIndex;
  final bool isFlipped;

  const FlashcardLoaded({
    required this.flashcardSet,
    required this.currentIndex,
    this.isFlipped = false,
  });

  @override
  List<Object?> get props => [flashcardSet, currentIndex, isFlipped];

  FlashcardLoaded copyWith({
    FlashcardSet? flashcardSet,
    int? currentIndex,
    bool? isFlipped,
  }) {
    return FlashcardLoaded(
      flashcardSet: flashcardSet ?? this.flashcardSet,
      currentIndex: currentIndex ?? this.currentIndex,
      isFlipped: isFlipped ?? this.isFlipped,
    );
  }
}

class FlashcardError extends FlashcardState {
  final String message;

  const FlashcardError(this.message);

  @override
  List<Object?> get props => [message];
}

