import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/lessons/data/repositories/lesson_repository.dart';
import '../../features/flashcards/data/repositories/flashcard_repository.dart';
import '../../features/quiz/data/repositories/quiz_repository.dart';
import '../../features/progress/data/repositories/progress_repository.dart';
import '../../features/lessons/presentation/blocs/lesson_bloc.dart';
import '../../features/lessons/presentation/blocs/exercise_bloc.dart';
import '../../features/flashcards/presentation/blocs/flashcard_bloc.dart';
import '../../features/quiz/presentation/blocs/quiz_bloc.dart';
import '../../features/progress/presentation/blocs/progress_bloc.dart';
import '../../features/home/presentation/blocs/home_bloc.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // External Dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  
  // Repositories
  getIt.registerLazySingleton<LessonRepository>(
    () => LessonRepository(),
  );
  
  getIt.registerLazySingleton<FlashcardRepository>(
    () => FlashcardRepository(),
  );
  
  getIt.registerLazySingleton<QuizRepository>(
    () => QuizRepository(),
  );
  
  getIt.registerLazySingleton<ProgressRepository>(
    () => ProgressRepository(getIt<SharedPreferences>()),
  );
  
  // BLoCs
  getIt.registerFactory<LessonBloc>(
    () => LessonBloc(
      lessonRepository: getIt<LessonRepository>(),
      progressRepository: getIt<ProgressRepository>(),
    ),
  );
  
  getIt.registerFactory<ExerciseBloc>(
    () => ExerciseBloc(),
  );
  
  getIt.registerFactory<FlashcardBloc>(
    () => FlashcardBloc(
      flashcardRepository: getIt<FlashcardRepository>(),
    ),
  );
  
  getIt.registerFactory<QuizBloc>(
    () => QuizBloc(
      quizRepository: getIt<QuizRepository>(),
      progressRepository: getIt<ProgressRepository>(),
    ),
  );
  
  getIt.registerFactory<ProgressBloc>(
    () => ProgressBloc(
      progressRepository: getIt<ProgressRepository>(),
    ),
  );
  
  getIt.registerFactory<HomeBloc>(
    () => HomeBloc(
      lessonRepository: getIt<LessonRepository>(),
      progressRepository: getIt<ProgressRepository>(),
    ),
  );
}

