import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/json_loader.dart';
import '../models/quiz_model.dart';

class QuizRepository {
  Future<QuizSet> getQuizSet(String level, String category) async {
    try {
      final path = '${AppConstants.quizzesPath}${level}_$category.json';
      final jsonData = await JsonLoader.loadJsonAsset(path);
      return QuizSet.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load quiz set: $e');
    }
  }
  
  Future<List<QuizSet>> getQuizzesByLevel(String level) async {
    try {
      final List<QuizSet> quizSets = [];
      
      final categories = [
        AppConstants.categoryHiragana,
        AppConstants.categoryKatakana,
        AppConstants.categoryNumbers,
      ];
      
      for (final category in categories) {
        try {
          final set = await getQuizSet(level, category);
          quizSets.add(set);
        } catch (e) {
          // Skip if file doesn't exist
          continue;
        }
      }
      
      return quizSets;
    } catch (e) {
      throw Exception('Failed to load quiz sets: $e');
    }
  }
}

