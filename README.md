# Meals

A cross-platform Flutter app for browsing recipes by category, filtering them by dietary preference, and saving favorites. Built as a practice project with a focus on Riverpod state management and Flutter animations.

## Features

- Browse recipes across 10 categories
- Filter by gluten-free, lactose-free, vegetarian, and vegan, with filters combined and applied instantly
- Save and remove favorites, with snackbar feedback
- View recipe details: ingredients, steps, duration, complexity, and cost
- Move between Categories and Favorites with bottom tabs, and open filters from the side drawer

## Tech Stack

- **Flutter / Dart** with Material 3 and a dark theme
- **Riverpod** (`flutter_riverpod`) for state management
- **google_fonts** for typography
- **transparent_image** for fade-in image loading

## How It Works

- `FiltersNotifier` and `FavoriteMealsNotifier` hold the app state and update it immutably.
- `filteredMealsProvider` derives the visible recipes from the recipe list and the active filters, so screens update automatically.
- Animations include a slide-in category grid, an animated favorite icon, and Hero transitions between the recipe list and detail screens.

Recipe data is stored locally in `lib/data/dummy_data.dart`. Images are loaded from the web, so an internet connection is needed to see them.

## Project Structure

```
lib/
├── data/       # Sample recipes and categories
├── models/     # Meal and Category models
├── provider/   # Riverpod providers (meals, filters, favorites)
├── screens/    # Tabs, categories, meals, meal detail, filters
├── widgets/    # Reusable UI components
└── main.dart   # App entry point and theme
```

## Getting Started

Requires the Flutter SDK with Dart 3.7.2 or later.

```bash
git clone https://github.com/senayzz/meals.git
cd meals
flutter pub get
flutter run
```
