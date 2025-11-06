import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PantryService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Method to add an ingredient to Firestore
  Future<void> addIngredientToPantry(String ingredient) async {
    final user = _auth.currentUser;
    if (user != null) {
      try {
        final userPantryRef = FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)  // Use the user's UID here
            .collection('pantry');

        await userPantryRef.add({
          'ingredient': ingredient,
          'timestamp': FieldValue.serverTimestamp(),
        });
      } catch (e) {
        print('Failed to add ingredient: $e');
      }
    } else {
      print('User is not authenticated');
    }
  }

  // Method to delete an ingredient from Firestore
  Future<void> deleteIngredientFromPantry(String ingredient) async {
    final user = _auth.currentUser;
    if (user != null) {
      try {
        final userPantryRef = FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)  // Use the user's UID here
            .collection('pantry');

        // Query Firestore for the ingredient document and delete it
        var snapshot = await userPantryRef.where('ingredient', isEqualTo: ingredient).get();
        for (var doc in snapshot.docs) {
          await doc.reference.delete();
        }
      } catch (e) {
        print('Failed to delete ingredient: $e');
      }
    } else {
      print('User is not authenticated');
    }
  }

  // Method to get pantry items from Firestore
  Future<List<String>> getPantryItems() async {
    final user = _auth.currentUser;
    List<String> pantryItems = [];
    if (user != null) {
      try {
        final userPantryRef = FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)  // Use the user's UID here
            .collection('pantry');

        final snapshot = await userPantryRef.orderBy('timestamp').get();
        for (var doc in snapshot.docs) {
          pantryItems.add(doc['ingredient']);
        }
      } catch (e) {
        print('Failed to fetch pantry items: $e');
      }
    }
    return pantryItems;
  }
}
