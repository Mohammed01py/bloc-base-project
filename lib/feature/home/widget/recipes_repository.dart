import 'package:recipe_app/feature/home/bloc/recipes_bloc.dart';

class RecipesRepositoryWidget {
  // Mock data for recipes
  static final List<Recipe> _mockRecipes = [
    Recipe(
      id: '1',
      title: 'Pancakes',
      description: 'Fluffy and delicious pancakes perfect for breakfast',
      ingredients: [
        '2 cups all-purpose flour',
        '2 tablespoons sugar',
        '2 teaspoons baking powder',
        '1 teaspoon salt',
        '2 eggs',
        '1.5 cups milk',
        '4 tablespoons melted butter',
      ],
      steps: [
        'Mix all dry ingredients in a large bowl',
        'In another bowl, whisk eggs, milk, and melted butter',
        'Pour wet ingredients into dry ingredients and mix until just combined',
        'Heat a griddle or pan over medium heat',
        'Pour batter and cook until bubbles form, then flip',
        'Cook until golden brown on both sides',
      ],
      category: 'Breakfast',
    ),
    Recipe(
      id: '2',
      title: 'Grilled Chicken Salad',
      description: 'Healthy and fresh grilled chicken salad with mixed greens',
      ingredients: [
        '2 chicken breasts',
        '4 cups mixed greens',
        '1 cup cherry tomatoes',
        '1 cucumber, sliced',
        '1/2 red onion, sliced',
        'Olive oil',
        'Balsamic vinegar',
        'Salt and pepper to taste',
      ],
      steps: [
        'Season chicken breasts with salt and pepper',
        'Grill chicken for 6-7 minutes per side until cooked through',
        'Let chicken rest for 5 minutes, then slice',
        'Combine mixed greens, tomatoes, cucumber, and onion in a bowl',
        'Top with sliced chicken',
        'Drizzle with olive oil and balsamic vinegar',
      ],
      category: 'Lunch',
    ),
    Recipe(
      id: '3',
      title: 'Spaghetti Carbonara',
      description: 'Classic Italian pasta dish with creamy egg sauce',
      ingredients: [
        '400g spaghetti',
        '200g pancetta or bacon',
        '4 egg yolks',
        '1 cup grated Parmesan cheese',
        '2 cloves garlic',
        'Black pepper',
        'Salt',
      ],
      steps: [
        'Cook spaghetti according to package directions',
        'Fry pancetta until crispy, add minced garlic',
        'Mix egg yolks with Parmesan cheese',
        'Drain pasta, reserving 1 cup pasta water',
        'Combine hot pasta with pancetta',
        'Remove from heat and quickly mix in egg mixture',
        'Add pasta water to reach desired consistency',
        'Season with black pepper and serve',
      ],
      category: 'Dinner',
    ),
    Recipe(
      id: '4',
      title: 'Chocolate Brownies',
      description: 'Rich, fudgy chocolate brownies',
      ingredients: [
        '200g dark chocolate',
        '175g butter',
        '3 eggs',
        '250g sugar',
        '75g flour',
        '50g cocoa powder',
        '1 teaspoon vanilla extract',
      ],
      steps: [
        'Preheat oven to 180°C (350°F)',
        'Melt chocolate and butter together',
        'Beat eggs and sugar until thick and creamy',
        'Fold in melted chocolate mixture',
        'Sift in flour and cocoa powder, fold gently',
        'Add vanilla extract',
        'Pour into lined baking pan',
        'Bake for 25-30 minutes until set but still slightly gooey',
      ],
      category: 'Dessert',
    ),
    Recipe(
      id: '5',
      title: 'Scrambled Eggs',
      description: 'Creamy and perfect scrambled eggs',
      ingredients: [
        '4 eggs',
        '2 tablespoons milk',
        '1 tablespoon butter',
        'Salt and pepper to taste',
        'Fresh herbs (optional)',
      ],
      steps: [
        'Crack eggs into a bowl and whisk with milk',
        'Season with salt and pepper',
        'Heat butter in a non-stick pan over medium-low heat',
        'Pour in egg mixture',
        'Gently stir with a spatula, folding eggs as they cook',
        'Remove from heat while still slightly creamy',
        'Garnish with fresh herbs if desired',
      ],
      category: 'Breakfast',
    ),
    Recipe(
      id: '6',
      title: 'Caesar Salad',
      description: 'Classic Caesar salad with homemade dressing',
      ingredients: [
        '1 head romaine lettuce',
        '1/2 cup grated Parmesan cheese',
        '1 cup croutons',
        '2 cloves garlic',
        '2 anchovy fillets',
        '1 egg yolk',
        '1 tablespoon Dijon mustard',
        '1 tablespoon lemon juice',
        '1/2 cup olive oil',
      ],
      steps: [
        'Crush garlic and anchovies into a paste',
        'Whisk together garlic paste, egg yolk, mustard, and lemon juice',
        'Slowly drizzle in olive oil while whisking',
        'Tear lettuce into bite-sized pieces',
        'Toss lettuce with dressing',
        'Top with Parmesan cheese and croutons',
      ],
      category: 'Lunch',
    ),
  ];

  // Get all recipes
  List<Recipe> getRecipes() {
    return List.from(_mockRecipes);
  }

  // Add a new recipe
  void addRecipe(Recipe recipe) {
    _mockRecipes.add(recipe);
  }

  // Get recipes by category
  List<Recipe> getRecipesByCategory(String category) {
    return _mockRecipes.where((recipe) => recipe.category == category).toList();
  }

  // Get available categories
  List<String> getCategories() {
    return ['All', 'Breakfast', 'Lunch', 'Dinner', 'Dessert'];
  }
}
