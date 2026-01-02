import 'package:flutter_bloc/flutter_bloc.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

/// BLoC for managing onboarding screen state
class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc() : super(const OnboardingState()) {
    on<OnboardingNextSlide>(_onNextSlide);
    on<OnboardingPreviousSlide>(_onPreviousSlide);
    on<OnboardingGoToSlide>(_onGoToSlide);
    on<OnboardingSkip>(_onSkip);
    on<OnboardingComplete>(_onComplete);
  }

  void _onNextSlide(
    OnboardingNextSlide event,
    Emitter<OnboardingState> emit,
  ) {
    if (state.canGoNext) {
      emit(state.copyWith(currentSlideIndex: state.currentSlideIndex + 1));
    }
  }

  void _onPreviousSlide(
    OnboardingPreviousSlide event,
    Emitter<OnboardingState> emit,
  ) {
    if (state.canGoPrevious) {
      emit(state.copyWith(currentSlideIndex: state.currentSlideIndex - 1));
    }
  }

  void _onGoToSlide(
    OnboardingGoToSlide event,
    Emitter<OnboardingState> emit,
  ) {
    if (event.slideIndex >= 0 && event.slideIndex < state.totalSlides) {
      emit(state.copyWith(currentSlideIndex: event.slideIndex));
    }
  }

  void _onSkip(
    OnboardingSkip event,
    Emitter<OnboardingState> emit,
  ) {
    // Skip is handled in the UI layer (navigation)
    // This event is just for tracking if needed
  }

  void _onComplete(
    OnboardingComplete event,
    Emitter<OnboardingState> emit,
  ) {
    // Completion is handled in the UI layer (navigation)
    // This event is just for tracking if needed
  }
}

