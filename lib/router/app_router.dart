import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:recipe_app/feature/home/bloc/recipes_bloc.dart';
import 'package:recipe_app/feature/home/screen/add_recipe_screen.dart';
import 'package:recipe_app/feature/home/screen/home_screen.dart';
import 'package:recipe_app/feature/home/screen/recipe_detail_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/add-recipe',
        name: 'add-recipe',
        builder: (context, state) => const AddRecipeScreen(),
      ),
      GoRoute(
        path: '/recipe-detail',
        name: 'recipe-detail',
        builder: (context, state) {
          // state.extra = Data passed during navigation (like a pkg delivery from place to other)
          final recipe = state.extra as Recipe;
          return RecipeDetailScreen(recipe: recipe);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Error: ${state.error}'),
      ),
    ),
  );
}
