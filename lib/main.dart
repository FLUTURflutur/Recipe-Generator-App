import 'package:flutter/material.dart';
import 'package:recipe_generator/pages/login_page.dart';
import 'package:recipe_generator/pages/pantry_page.dart';
import 'package:recipe_generator/pages/register_page.dart';
import 'package:recipe_generator/pages/recipe_suggestions_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // This file is created by flutterfire configure

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PantryChef',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/pantry': (context) => PantryPage(),
        '/suggestions': (context) => RecipeSuggestionsPage(pantry:[]),
      },
    );
  }
}
