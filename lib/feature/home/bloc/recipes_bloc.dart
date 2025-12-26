import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:recipe_app/feature/home/widget/recipes_repository.dart';

part 'recipes_event.dart';
part 'recipes_state.dart';

class RecipesBloc extends Bloc<RecipesEvent, RecipesState> {
  final RecipesRepositoryWidget repository;

  RecipesBloc({required this.repository}) : super(RecipesInitial()) {
    on<LoadRecipes>(onLoadRecipes);
    on<AddRecipe>(onAddRecipe);
    on<FilterRecipesByCategory>(onFilterRecipesByCategory);
    on<SearchRecipes>(onSearchRecipes);
  }

  // Handles loading all recipes. Emits RecipesLoadInProgress while loading, then either success or failure
  void onLoadRecipes(
    LoadRecipes event,
    Emitter<RecipesState> emit,
  ) {
    // Show loading state
    emit(RecipesLoadInProgress());
    try {
      // Get recipes from repository
      final recipes = repository.getRecipes();
      // Emit success
      emit(RecipesLoadSuccess(recipes: recipes));
    } catch (e) {
      // Emit failure
      emit(RecipesLoadFailure(error: e.toString()));
    }
  }

  // Handles adding a new recipe to the repository
  void onAddRecipe(
    AddRecipe event,
    Emitter<RecipesState> emit,
  ) {
    // Only add recipe if we already have recipes loaded
    if (state is RecipesLoadSuccess) {
      try {
        // Add the new recipe to repository
        repository.addRecipe(event.recipe);
        // Reload all recipes to include the new one
        final recipes = repository.getRecipes();
        // Preserve the current category filter and search query
        final currentState = state as RecipesLoadSuccess;
        emit(RecipesLoadSuccess(
          recipes: recipes,
          selectedCategory: currentState.selectedCategory,
          searchQuery: currentState.searchQuery,
        ));
      } catch (e) {
        // Emit failure state if adding fails
        emit(RecipesLoadFailure(error: e.toString()));
      }
    }
  }

  // Handles filtering recipes by category
  void onFilterRecipesByCategory(
    FilterRecipesByCategory event,
    Emitter<RecipesState> emit,
  ) {
    // Only filter if we have recipes loaded
    if (state is RecipesLoadSuccess) {
      final currentState = state as RecipesLoadSuccess;
      // Emit new state with updated category filter
      // The filteredRecipes will handle the actual filtering
      emit(RecipesLoadSuccess(
        recipes: currentState.recipes,
        selectedCategory: event.category,
        searchQuery: currentState.searchQuery,
      ));
    }
  }

  /// Handles searching recipes by title
  void onSearchRecipes(
    SearchRecipes event,
    Emitter<RecipesState> emit,
  ) {
    // Only search if we have recipes loaded
    if (state is RecipesLoadSuccess) {
      final currentState = state as RecipesLoadSuccess;
      // Emit new state with updated search query
      // The filteredRecipes getter will handle the actual filtering
      emit(RecipesLoadSuccess(
        recipes: currentState.recipes,
        selectedCategory: currentState.selectedCategory,
        searchQuery: event.query,
      ));
    }
  }
}
