import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/lesson_repository.dart';
import '../../../progress/data/repositories/progress_repository.dart';
import 'lesson_event.dart';
import 'lesson_state.dart';

class LessonBloc extends Bloc<LessonEvent, LessonState> {
  final LessonRepository lessonRepository;
  final ProgressRepository progressRepository;

  LessonBloc({
    required this.lessonRepository,
    required this.progressRepository,
  }) : super(LessonInitial()) {
    on<LoadLessonsByLevel>(_onLoadLessonsByLevel);
    on<LoadLessonById>(_onLoadLessonById);
    on<MarkLessonComplete>(_onMarkLessonComplete);
    on<LoadAllLessons>(_onLoadAllLessons);
  }

  Future<void> _onLoadLessonsByLevel(
    LoadLessonsByLevel event,
    Emitter<LessonState> emit,
  ) async {
    emit(LessonLoading());
    try {
      final lessons = await lessonRepository.getLessonsByLevel(event.level);
      emit(LessonsLoaded(lessons));
    } catch (e) {
      emit(LessonError(e.toString()));
    }
  }

  Future<void> _onLoadLessonById(
    LoadLessonById event,
    Emitter<LessonState> emit,
  ) async {
    emit(LessonLoading());
    try {
      final lesson = await lessonRepository.getLessonById(event.lessonId);
      emit(LessonDetailLoaded(lesson));
    } catch (e) {
      emit(LessonError(e.toString()));
    }
  }

  Future<void> _onMarkLessonComplete(
    MarkLessonComplete event,
    Emitter<LessonState> emit,
  ) async {
    try {
      await progressRepository.markLessonComplete(event.lessonId);
      emit(LessonCompleted(event.lessonId));
    } catch (e) {
      emit(LessonError(e.toString()));
    }
  }

  Future<void> _onLoadAllLessons(
    LoadAllLessons event,
    Emitter<LessonState> emit,
  ) async {
    emit(LessonLoading());
    try {
      final allLessons = await lessonRepository.getAllLessons();
      final progress = await progressRepository.getProgress();
      emit(AllLessonsLoaded(
        allLessons: allLessons,
        progress: progress,
      ));
    } catch (e) {
      emit(LessonError(e.toString()));
    }
  }
}

