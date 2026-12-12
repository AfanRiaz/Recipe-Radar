# Recipe Radar 🍳

**Recipe Radar** is a Flutter mobile application designed to help users discover, explore, and organize their favorite recipes. With a clean, responsive user interface and seamless navigation, users can browse recipe items, view ingredients and instructions, and manage a personalized list of favorite dishes.

---

## 📱 Features

- **Recipe Catalog Grid**: Browse a grid of recipes with responsive columns (2 to 4 columns) adapting automatically to screen sizes.
- **Detailed Recipe View**: View full details for any recipe including full-width cover image, recipe name, category, cuisine origin, ingredient list, and step-by-step instructions.
- **Favorites Management**: Easily add or remove recipes to/from your personal favorites list with dynamic button states and quick-delete actions.
- **Bottom Navigation Bar**: Switch seamlessly between the **Home** recipe grid and the **Favorite Recipes** collection.
- **Empty State Feedback**: Helpful user guidance and visual feedback when no favorite recipes are added yet.
- **Adaptive & Responsive Layout**: Scrollable detail screen and responsive grid layout preventing render overflows across varying screen resolutions.

---

## 🛠️ Project Structure

```text
lib/
├── main.dart                 # Application entry point, MainScreen tab wrapper, and HomeScreen grid
├── description_screen.dart   # Detailed view screen showing recipe instructions & ingredients
├── favorite_screen.dart      # Favorites list screen with deletion and detail navigation
└── favorite_data.dart        # Global data repository storing favorited recipes
```

---

## 🧩 Data Models

### `Recipe`
Represents a recipe item in the application catalog:

| Field | Type | Description |
| :--- | :--- | :--- |
| `id` | `int` | Unique identifier for the recipe |
| `name` | `String` | Display name of the dish |
| `imageUrl` | `String` | Local asset path to the recipe image |
| `category` | `String` | Food category (e.g., Seafood, Dessert, Pasta, Chicken) |
| `area` | `String` | Cuisine origin (e.g., Italian, American, Pakistani, Indian) |
| `ingredients` | `List<String>` | List of required ingredients |
| `instructions` | `String` | Step-by-step cooking instructions |

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (v3.0.0 or higher)
- Dart SDK
- An Android Emulator, iOS Simulator, or connected physical device

### Installation & Run

1. **Clone the repository:**
   ```bash
   git clone https://github.com/AfanRiaz/Recipe-Radar
   cd week_1
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

---

## 🎨 Screen Flow

1. **Home Screen**: View the curated collection of recipes in a responsive grid layout. Tapping any recipe card navigates to its **Description Screen**.
2. **Description Screen**: Read recipe details and toggle favorite status using the dynamic "Add to favorite" / "Remove from favorite" button.
3. **Favorite Screen**: Accessible via the bottom navigation bar. Lists all saved recipes with quick delete options or direct navigation to recipe details.
