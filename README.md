# 🍳 Recipe Book BLoC App 📖

## Overview
Recipe Book BLoC App is a Flutter-based mobile application designed to manage and browse recipes efficiently using the **BLoC (Business Logic Component)** pattern. The app demonstrates clean separation of business logic from the UI, state management through Events and States, and provides an intuitive interface for browsing, searching, filtering, and adding recipes.

## Design Prototype
The application follows a modern Material Design 3 approach with a warm, food-themed color palette. It features recipe cards, category filters, a search bar, floating action buttons, and smooth animations, ensuring a delightful user experience.

## Output
App Interface:

https://github.com/user-attachments/assets/b76ffab7-37c2-479b-86fb-329899862ea0

## Features ✨
- 📋 **Recipe List Display**: View all recipes in beautiful, organized cards with category badges
- 🔍 **Search Functionality**: Search recipes by title with real-time filtering
- 🎯 **Category Filter**: Filter recipes by Breakfast, Lunch, Dinner, or Dessert categories
- ➕ **Add New Recipes**: Use a comprehensive form to create new recipes with validation
- 📖 **Recipe Details**: View complete recipe information including ingredients and step-by-step instructions
- 🎨 **Color-Coded Categories**: Each category has its own distinct color (Orange for Breakfast, Green for Lunch, Blue for Dinner, Pink for Dessert)
- 🔄 **BLoC Pattern Implementation**: Clean separation of business logic from UI using Events and States
- ⚡ **Real-time State Updates**: UI automatically rebuilds when recipes are added or filtered
- 🎬 **Smooth Animations**: Hero animations for navigation and shaking animation for empty states
- 🚫 **Empty State Handling**: Displays animated icons and friendly messages when no recipes match filters

## Tech Stack 🛠️
- Flutter framework for cross-platform mobile development
- Dart programming language
- Material Design 3 components for UI elements
- BLoC pattern for state management
- go_router for declarative navigation
- flutter_bloc package for BLoC implementation

## Internal Packages Used 📦
- `flutter/material.dart` - For Material Design components
- `flutter_bloc: ^8.1.6` - For BLoC state management
- `go_router: ^16.3.0` - For declarative routing and navigation
- Custom widgets:
  - **RecipeCard**: Custom card widget for displaying recipe items
  - **ShakingIcon**: Animated icon widget for empty states
  - **RecipesRepository**: Mock data repository
  - **HomeScreen**: Main screen for recipe list with search and filters
  - **RecipeDetailScreen**: Detailed view of a single recipe
  - **AddRecipeScreen**: Form screen for adding new recipes

## Installation 🚀
1. Make sure you have Flutter SDK installed on your system. Check using `flutter --version` in your Terminal/CMD. If not installed, follow the instructions at https://flutter.dev/docs/get-started/install
2. Clone this repository:
```bash
git clone https://github.com/Camp-management/bloc-base-project-Mohammed01py.git
```
3. Navigate to the project directory:
```bash
cd bloc-base-project-Mohammed01py
```
4. Get dependencies:
```bash
flutter pub get
```
5. Run the application:
```bash
flutter run
```

## Folder Structure 📂
```
bloc-base-project-Mohammed01py/
├── lib/
│   ├── main.dart                              # Application entry point with BLoC observer
│   ├── router/
│   │   └── app_router.dart                    # go_router configuration
│   └── feature/
│       └── home/
│           ├── bloc/                          # BLoC layer
│           │   ├── recipes_bloc.dart          # BLoC logic and event handlers
│           │   ├── recipes_event.dart         # Event definitions (LoadRecipes, AddRecipe, etc.)
│           │   └── recipes_state.dart         # State definitions and Recipe model
│           ├── screen/                        # App screens
│           │   ├── home_screen.dart           # Main recipe list screen with search & filters
│           │   ├── recipe_detail_screen.dart  # Recipe details screen
│           │   └── add_recipe_screen.dart     # Add recipe form screen
│           └── widget/                        # Custom reusable widgets
│               ├── recipe_card_widget.dart    # Recipe card component with Hero animation
│               ├── shaking_icon.dart          # Animated shaking icon for empty states
│               └── recipes_repository.dart    # Mock data repository
├── pubspec.yaml                               # Project dependencies
└── README.md                                  # This file
```

## How It Works 🔍

The Recipe Book BLoC App implements the BLoC pattern to maintain a clean architecture:

### **BLoC Flow (Event → BLoC → State → UI)**

1. **User Action**: User searches, filters by category, adds a recipe, or taps a recipe card
2. **Event Dispatch**: UI dispatches an event to the BLoC:
   - `LoadRecipes` - Load initial recipe list
   - `AddRecipe` - Add a new recipe
   - `FilterRecipesByCategory` - Filter by category
   - `SearchRecipes` - Search by title
3. **BLoC Processing**:
   - The `RecipesBloc` receives the event
   - Processes the business logic (loads/adds/filters recipes)
   - Creates a new state with the updated recipe list and filters
4. **State Emission**: BLoC emits the new state to the UI
5. **UI Update**: `BlocBuilder` listens to state changes and rebuilds the widget tree automatically

### **Key Components**

- **RecipesBloc**: Manages the recipe list and handles all recipe operations
  - Integrates with `RecipesRepository` for data access
  - Responds to `LoadRecipes`, `AddRecipe`, `FilterRecipesByCategory`, and `SearchRecipes` events
  - Emits states: `RecipesInitial`, `RecipesLoadInProgress`, `RecipesLoadSuccess`, `RecipesLoadFailure`
  - Preserves both category filter and search query across operations

- **Events**:
  - `LoadRecipes`: Loads all recipes from the repository
  - `AddRecipe(recipe)`: Adds a new recipe to the collection
  - `FilterRecipesByCategory(category)`: Filters recipes by selected category
  - `SearchRecipes(query)`: Searches recipes by title (case-insensitive)

- **States**:
  - `RecipesInitial`: Initial state before any data is loaded
  - `RecipesLoadInProgress`: Loading state with circular progress indicator
  - `RecipesLoadSuccess`: Success state containing:
    - `recipes`: Full list of all recipes
    - `selectedCategory`: Currently selected category filter
    - `searchQuery`: Current search query
    - `filteredRecipes`: Computed property that applies both filters
  - `RecipesLoadFailure(error)`: Error state with error message

- **UI Components**:
  - `BlocProvider`: Provides the RecipesBloc to the entire widget tree
  - `BlocBuilder`: Rebuilds UI sections when state changes
  - `TextField`: Search bar with real-time filtering
  - `FilterChip`: Category filter chips (All, Breakfast, Lunch, Dinner, Dessert)
  - `FloatingActionButton`: Navigates to AddRecipeScreen
  - `RecipeCard`: Displays individual recipe items with Hero animation
  - `go_router`: Handles navigation with data passing via `extra` parameter

- **Navigation**:
  - Uses declarative routing with `go_router`
  - Routes: `/` (home), `/add-recipe`, `/recipe-detail`
  - Passes Recipe objects between screens using `state.extra`

- **Repository**:
  - `RecipesRepository`: Provides mock recipe data
  - Contains 6 sample recipes across all categories
  - Synchronous operations (no async delays)
  - Methods: `getRecipes()`, `addRecipe()`, `getRecipesByCategory()`, `getCategories()`

### **Smart Filtering Logic**

The `filteredRecipes` getter in `RecipesLoadSuccess` state intelligently combines filters:
1. Starts with the full recipe list
2. Applies category filter (if selected and not "All")
3. Applies search filter (if query is not empty)
4. Returns the final filtered list

This allows users to combine search and category filtering seamlessly!

### **Empty State Handling**

When the filtered recipe list is empty, the app displays:
- Animated shaking restaurant icon
- Contextual message: "No recipes yet" or "No {category} recipes"
- Encouragement to add recipes using the + button

## Usage Examples 📝

### Browsing Recipes
- Open the app to see all 6 pre-loaded recipes
- Scroll through the recipe cards to view titles, descriptions, and categories
- Tap any recipe card to view full details with ingredients and steps

### Searching Recipes
- Type in the search bar at the top (e.g., "pan")
- Results update in real-time as you type
- Search is case-insensitive ("PAN", "pan", "Pan" all work)
- Clear the search to see all recipes again

### Filtering by Category
- Tap category chips below the search bar (All, Breakfast, Lunch, Dinner, Dessert)
- Only recipes matching the selected category are displayed
- Color-coded chips match the category colors
- Combine with search for precise filtering (e.g., "egg" + "Breakfast")

### Adding a New Recipe
- Tap the orange floating action button (+)
- Fill in the form with:
  - Recipe title (required)
  - Description (required)
  - Category (dropdown: Breakfast/Lunch/Dinner/Dessert)
  - Ingredients (one per line, required)
  - Preparation steps (one per line, required)
- Tap "Save Recipe" to add it to the list
- New recipe appears immediately in the list (preserving current filters)

### Viewing Recipe Details
- Tap any recipe card from the list
- View complete information:
  - Category badge at the top
  - Full description
  - Complete list of ingredients (bulleted)
  - Numbered preparation steps
- Navigate back to see the smooth Hero animation

## BLoC Pattern Explanation 🧠

### **Why BLoC?**
The BLoC pattern separates business logic from the UI, making the code:
- **Testable**: Business logic can be tested independently without UI
- **Reusable**: Same BLoC can be used across different screens
- **Maintainable**: Clear separation of concerns between UI and logic
- **Scalable**: Easy to add new features, events, and states
- **Predictable**: State changes are explicit and traceable
- **Debuggable**: BLoC observer logs all state changes and events

### **Event Flow Diagram**
```
User Interaction (Tap/Type/Select)
    ↓
Event Dispatched (LoadRecipes/AddRecipe/FilterRecipesByCategory/SearchRecipes)
    ↓
RecipesBloc receives event
    ↓
BLoC processes logic via event handler
    ↓
BLoC interacts with RecipesRepository (if needed)
    ↓
BLoC emits new State (RecipesLoadSuccess with updated data)
    ↓
BlocBuilder detects state change
    ↓
UI rebuilds with new data
    ↓
User sees updated recipe list
```

### **State Management Benefits in This App**

1. **Single Source of Truth**: All recipe data is managed by `RecipesBloc`
2. **Preserved Filters**: Adding a recipe preserves current search and category filters
3. **Reactive UI**: Search and filter changes trigger instant UI updates
4. **No StatefulWidgets Needed**: HomeScreen is StatelessWidget - all state in BLoC
5. **Easy Debugging**: BLoC observer logs every state change and event

## Animations 🎬

### 1. Hero Animation
- Recipe cards smoothly transition to the detail screen
- Creates visual continuity between screens
- Automatic shared element transition

### 2. Shaking Icon Animation
- Empty state icon gently shakes in a loop
- Adds playful touch to "no recipes" message
- Continuous rotation animation (3° to -3°)

## Sample Recipes Included 🍽️

The app comes with 6 delicious pre-loaded recipes:

**Breakfast:**
1. Pancakes - Fluffy and delicious pancakes
2. Scrambled Eggs - Creamy and perfect scrambled eggs

**Lunch:**
3. Grilled Chicken Salad - Healthy and fresh salad
4. Caesar Salad - Classic Caesar with homemade dressing

**Dinner:**
5. Spaghetti Carbonara - Classic Italian pasta dish

**Dessert:**
6. Chocolate Brownies - Rich, fudgy brownies

## Contributing 🤝
Contributions, issues, and feature requests are welcome! Feel free to check the issues page or submit a pull request.

## Assignment Completion ✅

This project successfully implements all requirements:

### Core Features
- ✅ **Display Recipe List**: Recipe cards show title, icon, category, and description
- ✅ **Display Recipe Details**: Full recipe view with ingredients and steps
- ✅ **Add New Recipe**: Comprehensive form with validation
- ✅ **Filter Recipes by Category**: Category chips filter recipes (All/Breakfast/Lunch/Dinner/Dessert)

### Technical Requirements
- ✅ **State Management**: `flutter_bloc` package
- ✅ **Data**: Mock data in `RecipesRepository` (6 sample recipes)
- ✅ **Navigation**: `go_router` for declarative routing
- ✅ **UI**: Clean, modern Material Design 3 interface with color-coded categories

### Data Model
- ✅ **Recipe class**: Contains `id`, `title`, `description`, `ingredients`, `steps`, `category`

### BLoC Structure
- ✅ **Events**: `LoadRecipes`, `AddRecipe`, `FilterRecipesByCategory`, `SearchRecipes`
- ✅ **States**: `RecipesInitial`, `RecipesLoadInProgress`, `RecipesLoadSuccess`, `RecipesLoadFailure`
- ✅ **BLoC**: `RecipesBloc` with proper event handlers and state emissions

### Screen Structure
- ✅ **RecipesListPage** (HomeScreen): Main screen with search, filters, and recipe list
- ✅ **RecipeDetailPage**: Full recipe details screen
- ✅ **AddRecipePage**: Form screen for adding recipes

### Bonus Features
- ✅ **Search**: Real-time search bar filtering recipes by title
- ✅ **Animations**: Hero animation for navigation + shaking icon for empty states

### Additional Achievements
- ✅ **Stateless UI**: HomeScreen is StatelessWidget - all state in BLoC
- ✅ **Combined Filtering**: Search and category filters work together
- ✅ **BLoC Observer**: Logs all state changes and events for debugging
- ✅ **Code Comments**: Detailed comments explaining BLoC logic
- ✅ **Color-Coded Categories**: Visual distinction between recipe types
- ✅ **Form Validation**: All required fields validated before submission
- ✅ **Empty State Handling**: Friendly messages with animated icons
- ✅ **Repository Pattern**: Clean separation of data access logic

## Code Quality Highlights 🌟

- **Clean Architecture**: Clear separation between UI, BLoC, and data layers
- **Reusable Widgets**: Custom widgets for recipe cards and shaking icons
- **Error Handling**: Try-catch blocks in all event handlers
- **Best Practices**: Follows Flutter and BLoC pattern best practices

## License 📄
This project is created as part of a Flutter BLoC learning assignment.
@Tuwaiq Academy

---

**Developed with ❤️ using Flutter & BLoC Pattern**
