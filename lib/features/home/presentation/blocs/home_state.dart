import 'package:equatable/equatable.dart';
import '../../../lessons/data/models/lesson_model.dart';
import '../../../progress/data/models/progress_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<LessonModel> allLessons;
  final Map<String, List<LessonModel>> lessonsByLevel;
  final ProgressModel progress;
  final List<String> unlockedLevels;
  final Map<String, double> levelProgress;

  const HomeLoaded({
    required this.allLessons,
    required this.lessonsByLevel,
    required this.progress,
    required this.unlockedLevels,
    required this.levelProgress,
  });

  @override
  List<Object?> get props => [
        allLessons,
        lessonsByLevel,
        progress,
        unlockedLevels,
        levelProgress,
      ];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}

