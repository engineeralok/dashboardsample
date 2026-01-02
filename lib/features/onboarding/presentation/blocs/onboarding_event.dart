import 'package:equatable/equatable.dart';

/// Events for onboarding screen
abstract class OnboardingEvent extends Equatable {
  const OnboardingEvent();

  @override
  List<Object?> get props => [];
}

/// Event to move to next slide
class OnboardingNextSlide extends OnboardingEvent {
  const OnboardingNextSlide();
}

/// Event to move to previous slide
class OnboardingPreviousSlide extends OnboardingEvent {
  const OnboardingPreviousSlide();
}

/// Event to jump to specific slide
class OnboardingGoToSlide extends OnboardingEvent {
  final int slideIndex;

  const OnboardingGoToSlide(this.slideIndex);

  @override
  List<Object?> get props => [slideIndex];
}

/// Event to skip onboarding
class OnboardingSkip extends OnboardingEvent {
  const OnboardingSkip();
}

/// Event to complete onboarding
class OnboardingComplete extends OnboardingEvent {
  const OnboardingComplete();
}

