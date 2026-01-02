import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/progress_repository.dart';
import 'progress_event.dart';
import 'progress_state.dart';

class ProgressBloc extends Bloc<ProgressEvent, ProgressState> {
  final ProgressRepository progressRepository;

  ProgressBloc({required this.progressRepository}) : super(ProgressInitial()) {
    on<LoadProgress>(_onLoadProgress);
    on<UpdateStreak>(_onUpdateStreak);
  }

  Future<void> _onLoadProgress(
    LoadProgress event,
    Emitter<ProgressState> emit,
  ) async {
    emit(ProgressLoading());
    try {
      final progress = await progressRepository.getProgress();
      emit(ProgressLoaded(progress));
    } catch (e) {
      emit(ProgressError(e.toString()));
    }
  }

  Future<void> _onUpdateStreak(
    UpdateStreak event,
    Emitter<ProgressState> emit,
  ) async {
    try {
      await progressRepository.updateStreak();
      final progress = await progressRepository.getProgress();
      emit(ProgressLoaded(progress));
    } catch (e) {
      emit(ProgressError(e.toString()));
    }
  }
}

