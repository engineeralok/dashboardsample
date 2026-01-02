import 'package:equatable/equatable.dart';

/// State for onboarding screen
class OnboardingState extends Equatable {
  final int currentSlideIndex;
  final int totalSlides;

  const OnboardingState({
    this.currentSlideIndex = 0,
    this.totalSlides = 3,
  });

  bool get isFirstSlide => currentSlideIndex == 0;
  bool get isLastSlide => currentSlideIndex == totalSlides - 1;
  bool get canGoNext => currentSlideIndex < totalSlides - 1;
  bool get canGoPrevious => currentSlideIndex > 0;

  OnboardingState copyWith({
    int? currentSlideIndex,
    int? totalSlides,
  }) {
    return OnboardingState(
      currentSlideIndex: currentSlideIndex ?? this.currentSlideIndex,
      totalSlides: totalSlides ?? this.totalSlides,
    );
  }

  @override
  List<Object?> get props => [currentSlideIndex, totalSlides];
}

