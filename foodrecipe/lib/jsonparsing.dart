import 'dart:convert';

import 'package:foodrecipe/recipemodel.dart';

List<Recipe> parseRecipes(String jsonString) {
  final decodedData = json.decode(jsonString);
  final List recipesJson = decodedData['recipes'];

  return recipesJson
      .map((recipeJson) => Recipe.fromJson(recipeJson))
      .toList();
}
