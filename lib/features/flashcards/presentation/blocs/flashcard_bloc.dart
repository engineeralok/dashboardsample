import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/flashcard_repository.dart';
import '../../data/models/flashcard_model.dart';
import 'flashcard_event.dart';
import 'flashcard_state.dart';

class FlashcardBloc extends Bloc<FlashcardEvent, FlashcardState> {
  final FlashcardRepository flashcardRepository;

  FlashcardBloc({required this.flashcardRepository})
      : super(FlashcardInitial()) {
    on<LoadFlashcardSet>(_onLoadFlashcardSet);
    on<NextFlashcard>(_onNextFlashcard);
    on<PreviousFlashcard>(_onPreviousFlashcard);
    on<FlipFlashcard>(_onFlipFlashcard);
    on<ShuffleFlashcards>(_onShuffleFlashcards);
  }

  Future<void> _onLoadFlashcardSet(
    LoadFlashcardSet event,
    Emitter<FlashcardState> emit,
  ) async {
    emit(FlashcardLoading());
    try {
      final flashcardSet = await flashcardRepository.getFlashcardSet(
        event.level,
        event.category,
      );
      emit(FlashcardLoaded(
        flashcardSet: flashcardSet,
        currentIndex: 0,
      ));
    } catch (e) {
      emit(FlashcardError(e.toString()));
    }
  }

  void _onNextFlashcard(
    NextFlashcard event,
    Emitter<FlashcardState> emit,
  ) {
    if (state is FlashcardLoaded) {
      final currentState = state as FlashcardLoaded;
      final maxIndex = currentState.flashcardSet.cards.length - 1;
      final newIndex = currentState.currentIndex < maxIndex
          ? currentState.currentIndex + 1
          : 0;
      emit(currentState.copyWith(
        currentIndex: newIndex,
        isFlipped: false,
      ));
    }
  }

  void _onPreviousFlashcard(
    PreviousFlashcard event,
    Emitter<FlashcardState> emit,
  ) {
    if (state is FlashcardLoaded) {
      final currentState = state as FlashcardLoaded;
      final maxIndex = currentState.flashcardSet.cards.length - 1;
      final newIndex = currentState.currentIndex > 0
          ? currentState.currentIndex - 1
          : maxIndex;
      emit(currentState.copyWith(
        currentIndex: newIndex,
        isFlipped: false,
      ));
    }
  }

  void _onFlipFlashcard(
    FlipFlashcard event,
    Emitter<FlashcardState> emit,
  ) {
    if (state is FlashcardLoaded) {
      final currentState = state as FlashcardLoaded;
      emit(currentState.copyWith(isFlipped: !currentState.isFlipped));
    }
  }

  void _onShuffleFlashcards(
    ShuffleFlashcards event,
    Emitter<FlashcardState> emit,
  ) {
    if (state is FlashcardLoaded) {
      final currentState = state as FlashcardLoaded;
      final shuffledCards = List<FlashcardModel>.from(
        currentState.flashcardSet.cards,
      )..shuffle();
      final shuffledSet = FlashcardSet(
        id: currentState.flashcardSet.id,
        category: currentState.flashcardSet.category,
        level: currentState.flashcardSet.level,
        title: currentState.flashcardSet.title,
        cards: shuffledCards,
      );
      emit(FlashcardLoaded(
        flashcardSet: shuffledSet,
        currentIndex: 0,
        isFlipped: false,
      ));
    }
  }
}

