part of 'recipes_bloc.dart';

@immutable
sealed class RecipesState {}

final class RecipesInitial extends RecipesState {}

class Recipe {
  final String id;
  final String title;
  final String description;
  final List<String> ingredients;
  final List<String> steps;
  final String category; // e.g., 'Breakfast', 'Lunch', 'Dinner'

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.category,
  });
}

final class RecipesLoadInProgress extends RecipesState {}

final class RecipesLoadSuccess extends RecipesState {
  final List<Recipe> recipes;
  final String? selectedCategory;
  final String searchQuery;

  RecipesLoadSuccess({
    required this.recipes,
    this.selectedCategory,
    this.searchQuery = '',
  });

  List<Recipe> get filteredRecipes {
    var result = recipes;

    // Filter by category if selected
    if (selectedCategory != null && selectedCategory != 'All') {
      result = result.where((recipe) => recipe.category == selectedCategory).toList();
    }

    // Filter by search query if not empty
    if (searchQuery.isNotEmpty) {
      result = result.where((recipe) {
        return recipe.title.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }

    return result;
  }
}

final class RecipesLoadFailure extends RecipesState {
  final String error;

  RecipesLoadFailure({required this.error});
}