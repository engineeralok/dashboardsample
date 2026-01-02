import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/level_unlock_service.dart';
import '../../../lessons/data/models/lesson_model.dart';
import '../../../lessons/data/repositories/lesson_repository.dart';
import '../../../progress/data/repositories/progress_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final LessonRepository lessonRepository;
  final ProgressRepository progressRepository;

  HomeBloc({
    required this.lessonRepository,
    required this.progressRepository,
  }) : super(HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
    on<RefreshHomeData>(_onRefreshHomeData);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      final allLessons = await lessonRepository.getAllLessons();
      final progress = await progressRepository.getProgress();

      // Group lessons by level
      final lessonsByLevel = <String, List<LessonModel>>{};
      for (final lesson in allLessons) {
        lessonsByLevel.putIfAbsent(lesson.level, () => []).add(lesson);
      }

      // Get unlocked levels
      final unlockedLevels =
          LevelUnlockService.getUnlockedLevels(progress, allLessons);

      // Calculate progress for each level
      final levelProgress = <String, double>{};
      for (final level in [
        AppConstants.levelBeginner,
        AppConstants.levelIntermediate,
        AppConstants.levelAdvanced,
      ]) {
        levelProgress[level] = LevelUnlockService.getLevelProgress(
          level,
          progress,
          allLessons,
        );
      }

      emit(HomeLoaded(
        allLessons: allLessons,
        lessonsByLevel: lessonsByLevel,
        progress: progress,
        unlockedLevels: unlockedLevels,
        levelProgress: levelProgress,
      ));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onRefreshHomeData(
    RefreshHomeData event,
    Emitter<HomeState> emit,
  ) async {
    await _onLoadHomeData(const LoadHomeData(), emit);
  }
}

