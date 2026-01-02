import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/json_loader.dart';
import '../models/lesson_model.dart';

class LessonRepository {
  Future<List<LessonModel>> getLessonsByLevel(String level) async {
    try {
      final List<LessonModel> lessons = [];
      
      // Load lessons for each category
      final categories = [
        AppConstants.categoryHiragana,
        AppConstants.categoryKatakana,
        AppConstants.categoryNumbers,
      ];
      
      for (final category in categories) {
        try {
          final path = '${AppConstants.lessonsPath}${level}_$category.json';
          final jsonData = await JsonLoader.loadJsonAsset(path);
          final lesson = LessonModel.fromJson(jsonData);
          lessons.add(lesson);
        } catch (e) {
          // Skip if file doesn't exist
          continue;
        }
      }
      
      return lessons;
    } catch (e) {
      throw Exception('Failed to load lessons: $e');
    }
  }
  
  Future<LessonModel> getLessonById(String lessonId) async {
    try {
      // Extract level and category from lessonId (format: level_category)
      final parts = lessonId.split('_');
      if (parts.length < 2) {
        throw Exception('Invalid lesson ID format');
      }
      
      final level = parts[0];
      final category = parts[1];
      final path = '${AppConstants.lessonsPath}${level}_$category.json';
      
      final jsonData = await JsonLoader.loadJsonAsset(path);
      return LessonModel.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load lesson: $e');
    }
  }
  
  Future<List<LessonModel>> getAllLessons() async {
    try {
      final List<LessonModel> allLessons = [];
      
      final levels = [
        AppConstants.levelBeginner,
        AppConstants.levelIntermediate,
        AppConstants.levelAdvanced,
      ];
      
      for (final level in levels) {
        final lessons = await getLessonsByLevel(level);
        allLessons.addAll(lessons);
      }
      
      return allLessons;
    } catch (e) {
      throw Exception('Failed to load all lessons: $e');
    }
  }
}

