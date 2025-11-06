import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../services/pantry_services.dart';
import '../utils/recipe_matcher.dart';
import 'recipe_detail_page.dart';

class RecipeSuggestionsPage extends StatefulWidget {
  final List<String> pantry;

  RecipeSuggestionsPage({required this.pantry});

  @override
  _RecipeSuggestionsPageState createState() => _RecipeSuggestionsPageState();
}

class _RecipeSuggestionsPageState extends State<RecipeSuggestionsPage> {
  late Future<List<Recipe>> _suggestionsFuture;

  @override
  void initState() {
    super.initState();
    // Fetch recipes based on pantry ingredients
    _suggestionsFuture = getRecipeSuggestions(widget.pantry);
  }

  Future<List<Recipe>> getRecipeSuggestions(List<String> pantry) async {
    // Use the RecipeMatcher class to get the matching recipes
    return await RecipeMatcher().getMatchingRecipes(pantry);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: Center(child: Text('Recipe Suggestions', style: TextStyle(color: Colors.white))),
        backgroundColor: Colors.pinkAccent,
        elevation: 0,
      ),
      body: FutureBuilder<List<Recipe>>(
        future: _suggestionsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No recipes found.'));
          }

          final suggestions = snapshot.data!;

          return ListView.builder(
            itemCount: suggestions.length,
            itemBuilder: (_, index) {
              final recipe = suggestions[index];
              return Card(
                margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24), // Rounded corners
                ),
                elevation: 8, // Adding some elevation for a card-like effect
                shadowColor: Colors.pink.withOpacity(0.2),
                child: ListTile(
                  title: Text(recipe.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.pinkAccent)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Ingredients: ${recipe.ingredients.join(', ')}', style: TextStyle(color: Colors.pink[600])),
                      SizedBox(height: 4),
                      Text(
                        'Instructions: ${recipe.instructions.length > 50 ? recipe.instructions.substring(0, 50) + "..." : recipe.instructions}',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  isThreeLine: true,
                  onTap: () {
                    // Navigate to the Recipe Details Page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RecipeDetailsPage(recipe: recipe),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

