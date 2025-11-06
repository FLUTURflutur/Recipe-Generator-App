import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/recipe.dart';
class RecipeMatcher {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Recipe>> getMatchingRecipes(List<String> pantry) async {
    try {
      // Fetch recipes from Firestore collection
      final snapshot = await _firestore.collection('recipes').get();

      print('Fetched ${snapshot.docs.length} recipes'); // Debugging log

      List<Recipe> recipes = [];

      for (var doc in snapshot.docs) {
        List<String> ingredients = List<String>.from(doc['ingredients']);
        String name = doc['name'];
        String instructions = doc['instructions'];

        // Create Recipe object
        Recipe recipe = Recipe(name: name, ingredients: ingredients, instructions: instructions);
        recipes.add(recipe);
      }

      return recipes.where((recipe) {
        final matchingCount = recipe.ingredients
            .where((ing) => pantry.contains(ing))
            .length;

        if (pantry.length < 3) {
          // For 1 or 2 ingredients, require ALL to be present in the recipe
          return pantry.every((ing) => recipe.ingredients.contains(ing));
        } else {
          // For 3 or more, require at least 3 matches
          return matchingCount >= 3;
        }
      }).toList();



    } catch (e) {
      print("Failed to fetch recipes: $e"); // Log error
      return [];
    }
  }
}
