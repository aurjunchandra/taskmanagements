import 'package:flutter/material.dart';
import 'package:foodrecipe/recipemodel.dart';

import 'jsondata.dart';
import 'jsonparsing.dart';

class RecipeListScreen extends StatelessWidget {
  RecipeListScreen({super.key});

  final List<Recipe> recipes = parseRecipes(recipesJsonData);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Recipes', style: TextStyle(color: Colors.teal, fontSize: 30),),
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.restaurant_menu_rounded),
            title: Text(recipes[index].title),

          );
        },
      ),
    );
  }
}
