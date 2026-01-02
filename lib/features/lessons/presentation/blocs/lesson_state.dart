import 'package:equatable/equatable.dart';
import '../../data/models/lesson_model.dart';
import '../../../progress/data/models/progress_model.dart';

abstract class LessonState extends Equatable {
  const LessonState();

  @override
  List<Object?> get props => [];
}

class LessonInitial extends LessonState {}

class LessonLoading extends LessonState {}

class LessonsLoaded extends LessonState {
  final List<LessonModel> lessons;

  const LessonsLoaded(this.lessons);

  @override
  List<Object?> get props => [lessons];
}

class LessonDetailLoaded extends LessonState {
  final LessonModel lesson;

  const LessonDetailLoaded(this.lesson);

  @override
  List<Object?> get props => [lesson];
}

class LessonError extends LessonState {
  final String message;

  const LessonError(this.message);

  @override
  List<Object?> get props => [message];
}

class LessonCompleted extends LessonState {
  final String lessonId;

  const LessonCompleted(this.lessonId);

  @override
  List<Object?> get props => [lessonId];
}

class AllLessonsLoaded extends LessonState {
  final List<LessonModel> allLessons;
  final ProgressModel progress;

  const AllLessonsLoaded({
    required this.allLessons,
    required this.progress,
  });

  @override
  List<Object?> get props => [allLessons, progress];
}

