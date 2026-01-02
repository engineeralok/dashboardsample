import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/json_loader.dart';
import '../models/flashcard_model.dart';

class FlashcardRepository {
  Future<FlashcardSet> getFlashcardSet(String level, String category) async {
    try {
      final path = '${AppConstants.flashcardsPath}${level}_$category.json';
      final jsonData = await JsonLoader.loadJsonAsset(path);
      return FlashcardSet.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load flashcard set: $e');
    }
  }
  
  Future<List<FlashcardSet>> getFlashcardsByLevel(String level) async {
    try {
      final List<FlashcardSet> flashcardSets = [];
      
      final categories = [
        AppConstants.categoryHiragana,
        AppConstants.categoryKatakana,
        AppConstants.categoryNumbers,
      ];
      
      for (final category in categories) {
        try {
          final set = await getFlashcardSet(level, category);
          flashcardSets.add(set);
        } catch (e) {
          // Skip if file doesn't exist
          continue;
        }
      }
      
      return flashcardSets;
    } catch (e) {
      throw Exception('Failed to load flashcard sets: $e');
    }
  }
}

