import 'package:flutter/material.dart';
import 'package:week_1/description_screen.dart';
import 'package:week_1/favorite_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    FavoriteScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedIndex == 0 ? "Recipe Radar" : "Favorite Recipes"),
        centerTitle: true,
      ),
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "Favorite"),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width;
    int columns = size < 700 ? 2 : (size >= 700 && size < 1000) ? 3 : 4;
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: columns == 4 ? 0.85 : columns == 3 ? 0.8 : 0.78,
        ),
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return RecipeCard(recipe: recipes[index]);
        },
      ),
    );
  }
}

List<Recipe> recipes = [
  Recipe(
    id: 1,
    imageUrl: "assets/1.jpg",
    name: "Fried Fish",
    category: "Seafood",
    area: "Italian",
    ingredients: ["Fish", "Salt", "Oil"],
    instructions: "Cook the fish.",
  ),
  Recipe(
    id: 2,
    imageUrl: "assets/2.jpg",
    name: "Custard",
    category: "Dessert",
    area: "American",
    ingredients: ["Milk", "Sugar", "Cream"],
    instructions: "Prepare the dessert.",
  ),
  Recipe(
    id: 3,
    imageUrl: "assets/3.jpg",
    name: "Chicken Karahi",
    category: "Chicken",
    area: "Pakistani",
    ingredients: ["Chicken", "Spices"],
    instructions: "Cook the chicken.",
  ),
  Recipe(
    id: 4,
    imageUrl: "assets/4.jpg",
    name: "Macaroni",
    category: "Pasta",
    area: "Italian",
    ingredients: ["Pasta", "Cheese"],
    instructions: "Boil and cook pasta.",
  ),
  Recipe(
    id: 5,
    imageUrl: "assets/5.jpg",
    name: "Beef Steak",
    category: "Beef",
    area: "American",
    ingredients: ["Beef", "Salt", "Spices"],
    instructions: "Cook the beef.",
  ),
  Recipe(
    id: 6,
    imageUrl: "assets/6.jpg",
    name: "Sabzi",
    category: "Vegetarian",
    area: "Indian",
    ingredients: ["Potato", "Spices"],
    instructions: "Cook the vegetables.",
  ),
  Recipe(
    id: 7,
    imageUrl: "assets/7.jpg",
    name: "Fried Egg",
    category: "Breakfast",
    area: "French",
    ingredients: ["Eggs", "Butter"],
    instructions: "Prepare breakfast.",
  ),
  Recipe(
    id: 8,
    imageUrl: "assets/8.jpg",
    name: "Porridge",
    category: "Dessert",
    area: "Turkish",
    ingredients: ["Chopped wheat", "Sugar", "Fruits"],
    instructions: "Prepare dessert.",
  ),
];

class Recipe {
  final int id;
  final String name;
  final String imageUrl;
  final String category;
  final String area;
  final List<String> ingredients;
  final String instructions;

  Recipe({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.category,
    required this.area,
    required this.ingredients,
    required this.instructions,
  });
}

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  const RecipeCard({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DescriptionScreen(recipe: recipe),
          ),
        );
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                recipe.imageUrl,
                height: 130,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 130,
                  color: Colors.grey[300],
                  child: const Icon(Icons.broken_image, size: 40),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichText(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      children: [
                        const TextSpan(
                          text: 'Category: ',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        TextSpan(
                          text: recipe.category,
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  RichText(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      children: [
                        const TextSpan(
                          text: 'Origin: ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 14,
                          ),
                        ),
                        TextSpan(
                          text: recipe.area,
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
