import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:recipe_app/feature/home/bloc/recipes_bloc.dart';
import 'package:recipe_app/feature/home/widget/recipe_card_widget.dart';
import 'package:recipe_app/feature/home/widget/recipes_repository.dart';
import 'package:recipe_app/feature/home/widget/shaking_icon.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<RecipesBloc>();
    if (bloc.state is RecipesInitial) {
      bloc.add(LoadRecipes());
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 243, 226),
      appBar: AppBar(
        title: const Text(
          'Recipe Book',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/add-recipe');
        },
        backgroundColor: Colors.orange,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(55.0),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                onChanged: (query) {
                  context.read<RecipesBloc>().add(SearchRecipes(query: query));
                },
                decoration: InputDecoration(
                  hintText: 'Search...',
                  prefixIcon: const Icon(Icons.search, color: Colors.orange),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
              ),
            ),

            // Category Filter using bloc
            BlocBuilder<RecipesBloc, RecipesState>(
              builder: (context, state) {
                final selectedCategory = state is RecipesLoadSuccess
                    ? state.selectedCategory
                    : null;
                final repository = RecipesRepositoryWidget();

                return Container(
                  height: 60,
                  color: Colors.orange.shade50,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: repository.getCategories().map((category) {
                      final isSelected =
                          selectedCategory == category ||
                          (selectedCategory == null && category == 'All');
                      //
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3.0),
                        child: FilterChip(
                          label: Text(category),
                          selected: isSelected,
                          onSelected: (selected) {
                            final categoryToFilter = category == 'All'
                                ? null
                                : category;
                            context.read<RecipesBloc>().add(
                              FilterRecipesByCategory(
                                category: categoryToFilter,
                              ),
                            );
                          },
                          selectedColor: Colors.orange,
                          checkmarkColor: Colors.white,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              },
            ),

            // Recipe List
            Expanded(
              child: BlocBuilder<RecipesBloc, RecipesState>(
                builder: (context, state) {
                  if (state is RecipesInitial) {
                    return const Center(
                      child: Text('Welcome! Tap the + button to add recipes'),
                    );
                  } else if (state is RecipesLoadInProgress) {
                    return const Center(
                      child: CircularProgressIndicator(color: Colors.orange),
                    );
                  } else if (state is RecipesLoadSuccess) {
                    final recipes = state.filteredRecipes;

                    if (recipes.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ShakingIcon(
                              icon: Icons.restaurant_menu,
                              size: 80,
                              color: Colors.grey.shade300,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              state.selectedCategory == null
                                  ? 'No recipes yet'
                                  : 'No ${state.selectedCategory} recipes',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: recipes.length,
                      itemBuilder: (context, index) {
                        final recipe = recipes[index];
                        return RecipeCard(recipe: recipe);
                      },
                    );
                  } else if (state is RecipesLoadFailure) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 80,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Error: ${state.error}',
                            style: const TextStyle(color: Colors.red),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              context.read<RecipesBloc>().add(LoadRecipes());
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
