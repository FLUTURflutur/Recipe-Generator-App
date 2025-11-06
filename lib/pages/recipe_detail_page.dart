import 'package:flutter/material.dart';
import "../models/recipe.dart";

class RecipeDetailsPage extends StatelessWidget {
  final Recipe recipe;

  RecipeDetailsPage({required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          recipe.name,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pinkAccent,
        elevation: 0,
      ),
      backgroundColor: Colors.pink[50],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Ingredients Section
            Text(
              'Ingredients:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.pinkAccent,
              ),
            ),
            SizedBox(height: 8),
            ...recipe.ingredients.map((ingredient) {
              return Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.pinkAccent, size: 18),
                  SizedBox(width: 8),
                  Text(
                    ingredient[0].toUpperCase() + ingredient.substring(1), // Capitalize the first letter
                    style: TextStyle(fontSize: 16, color: Colors.pink[700]),
                  ),
                ],
              );
            }).toList(),
            SizedBox(height: 24),

            // Instructions Section
            Text(
              'Instructions:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.pinkAccent,
              ),
            ),
            SizedBox(height: 8),
            Text(
              recipe.instructions,
              style: TextStyle(fontSize: 16, color: Colors.pink[600]),
            ),
            SizedBox(height: 16),
            // Optional: Add a button to go back or to the previous page
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                'Back to Recipes',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
