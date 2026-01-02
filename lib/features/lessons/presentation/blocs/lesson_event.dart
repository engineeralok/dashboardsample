import 'package:equatable/equatable.dart';

abstract class LessonEvent extends Equatable {
  const LessonEvent();

  @override
  List<Object?> get props => [];
}

class LoadLessonsByLevel extends LessonEvent {
  final String level;

  const LoadLessonsByLevel(this.level);

  @override
  List<Object?> get props => [level];
}

class LoadLessonById extends LessonEvent {
  final String lessonId;

  const LoadLessonById(this.lessonId);

  @override
  List<Object?> get props => [lessonId];
}

class MarkLessonComplete extends LessonEvent {
  final String lessonId;

  const MarkLessonComplete(this.lessonId);

  @override
  List<Object?> get props => [lessonId];
}

class LoadAllLessons extends LessonEvent {
  const LoadAllLessons();
}

