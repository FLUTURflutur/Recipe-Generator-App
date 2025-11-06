import 'package:flutter/material.dart';
import 'package:recipe_generator/services/pantry_services.dart';
import 'recipe_suggestions_page.dart';

class PantryPage extends StatefulWidget {
  @override
  _PantryPageState createState() => _PantryPageState();
}

class _PantryPageState extends State<PantryPage> {
  final TextEditingController ingredientController = TextEditingController();
  final PantryService _pantryService = PantryService(); // Create instance of PantryService
  bool isLoading = false; // Flag to handle loading state
  List<String> pantry = []; // Store pantry ingredients

  @override
  void initState() {
    super.initState();
    _loadPantryItems(); // Load pantry items when the page is first loaded
  }

  // Method to load pantry items from Firestore
  void _loadPantryItems() async {
    setState(() {
      isLoading = true;
    });
    try {
      final items = await _pantryService.getPantryItems();
      setState(() {
        pantry = items;
        isLoading = false;
      });
    } catch (e) {
      print('Error loading pantry items: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: Center(child: Text('My Pantry', style: TextStyle(color: Colors.white))),
        backgroundColor: Colors.pinkAccent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: TextField(
                    controller: ingredientController,
                    decoration: InputDecoration(
                      labelText: 'Add Ingredient',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () async {
                  if (ingredientController.text.trim().isNotEmpty) {
                    setState(() {
                      isLoading = true;
                    });

                    await _pantryService.addIngredientToPantry(ingredientController.text.trim());

                    _loadPantryItems(); // Refresh pantry items after adding

                    ingredientController.clear();
                    setState(() {
                      isLoading = false;
                    });
                  }
                },
                child: isLoading
                    ? CircularProgressIndicator(color: Colors.white)
                    : const Text('Add', style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
              const SizedBox(height: 20),
              isLoading
                  ? CircularProgressIndicator()
                  : Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: pantry.length,
                  itemBuilder: (_, index) => ListTile(
                    title: Text(pantry[index]),
                    leading: Icon(Icons.check_circle, color: Colors.pinkAccent),
                    onLongPress: () async {
                      String ingredient = pantry[index];
                      setState(() {
                        pantry.removeAt(index);
                      });

                      await _pantryService.deleteIngredientFromPantry(ingredient);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  if (pantry.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => RecipeSuggestionsPage(pantry: pantry)),
                    );
                  }
                },
                child: const Text('Get Recipes', style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
