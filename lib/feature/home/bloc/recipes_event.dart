part of 'recipes_bloc.dart';

@immutable
sealed class RecipesEvent {}

final class LoadRecipes extends RecipesEvent {}

final class AddRecipe extends RecipesEvent {
  final Recipe recipe;

  AddRecipe({required this.recipe});
}

final class FilterRecipesByCategory extends RecipesEvent {
  final String? category;

  FilterRecipesByCategory({this.category});
}

final class SearchRecipes extends RecipesEvent {
  final String query;

  SearchRecipes({required this.query});
}