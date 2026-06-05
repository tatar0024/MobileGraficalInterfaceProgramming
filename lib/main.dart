// Import Flutter's material design library which provides all the UI widgets
import 'package:flutter/material.dart';

// Entry point of the Flutter application
void main() {
  runApp(const MyApp());
}

// MyApp is the root widget of the application
// StatelessWidget means it does not have any internal state that changes
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 3 - Food Layout',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      // Set the first screen to be displayed when the app launches
      home: const Lab3Page(),
    );
  }
}

// Lab3Page is a StatefulWidget because it needs to track
// which BottomNavigationBar item is currently selected
class Lab3Page extends StatefulWidget {
  const Lab3Page({super.key});

  @override
  State<Lab3Page> createState() => _Lab3PageState();
}

class _Lab3PageState extends State<Lab3Page> {
  // Tracks the currently selected index in the BottomNavigationBar
  int _selectedIndex = 0;

  // Called whenever a BottomNavigationBar item is tapped
  // setState() triggers a rebuild of the widget with the new index
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // createLayout() builds and returns the main scrollable content of the page
  // Returns a Column containing rows of 2 food cards side by side
  Widget createLayout() {
    // Column arranges its children vertically from top to bottom
    // spaceBetween distributes equal space between each child row
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Each Row contains 2 food cards placed side by side
        Row(
          children: [
            // Expanded makes each card take equal half of the screen width
            Expanded(
              child: buildFoodCard(
                imagePath: 'assets/images/FluffyPancakes.jpeg',
                title: 'Fluffy Pancakes',
                subtitle: 'Maple Syrup & Butter - 430 cal',
              ),
            ),
            Expanded(
              child: buildFoodCard(
                imagePath: 'assets/images/FreshGardenSalad.jpeg',
                title: 'Fresh Garden Salad',
                subtitle: 'Healthy & Delicious - 250 cal',
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: buildFoodCard(
                imagePath: 'assets/images/JuicyBeefBurger.jpg',
                title: 'Juicy Beef Burger',
                subtitle: 'Classic American Style - 680 cal',
              ),
            ),
            Expanded(
              child: buildFoodCard(
                imagePath: 'assets/images/MargarithaPizza.jpg',
                title: 'Margaritha Pizza',
                subtitle: 'Stone-baked Italian - 520 cal',
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: buildFoodCard(
                imagePath: 'assets/images/SpaghettiBolognese.jpg',
                title: 'Spaghetti Bolognese',
                subtitle: 'Italian Comfort Food - 590 cal',
              ),
            ),
            Expanded(
              child: buildFoodCard(
                imagePath: 'assets/images/TropicalFruitBowl.jpg',
                title: 'Tropical Fruit Bowl',
                subtitle: 'Fresh & Refreshing - 180 cal',
              ),
            ),
          ],
        ),
      ],
    );
  }

  // buildFoodCard() is a reusable helper function that builds a single food card
  // It accepts three named parameters:
  //   imagePath - the local asset path to the food image (e.g. assets/images/image1.jpg)
  //   title     - the main name of the food item (displayed bold)
  //   subtitle  - a short description of the food
  // Returns a Card widget containing the full layout for one food item
  Widget buildFoodCard({
    required String imagePath,
    required String title,
    required String subtitle,
  }) {
    return Card(
      // Add spacing around each card
      margin: const EdgeInsets.all(8.0),
      // elevation adds a shadow effect under the card
      elevation: 3,
      // antiAlias clips the image to fit inside the card's rounded corners
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stack allows the heart icon to be placed on top of the image
          Stack(
            children: [
              // Image.asset loads the image from the local assets folder
              Image.asset(
                imagePath,
                width: double.infinity,
                height: 130,
                // BoxFit.cover fills the space while maintaining aspect ratio
                fit: BoxFit.cover,
                // errorBuilder shows a fallback if the image file is missing
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: 130,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported,
                        size: 40, color: Colors.grey),
                  );
                },
              ),
              // Positioned places the heart icon at the top-right corner of the image
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  // White circular background makes the heart visible over any image
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.85),
                    shape: BoxShape.circle,
                  ),
                  width: 32,
                  height: 32,
                  // Center aligns the heart icon inside the circle
                  child: const Center(
                    child: Icon(
                      // favorite_border gives an outlined (empty) heart icon
                      Icons.favorite_border,
                      color: Colors.redAccent,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Padding wraps the two text rows below the image
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // First text row: displays the food name in bold
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                // Second text row: displays the subtitle/description in grey
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // build() defines the overall page structure using a Scaffold
  // Scaffold provides the standard layout with appBar, body, and bottomNavigationBar
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBodyBehindAppBar allows the gradient to show behind the AppBar
      extendBodyBehindAppBar: true,

      // AppBar is transparent so the gradient background shows through
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Favorite Recipes',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),

      // Container provides the gradient background from orange at top to white at bottom
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFF8C42), // orange at the top
              Colors.white,      // white at the bottom
            ],
            stops: [0.0, 0.35], // gradient fades to white quickly
          ),
        ),
        // SingleChildScrollView allows the content to scroll vertically
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 100, left: 8, right: 8, bottom: 8),
          child: createLayout(),
        ),
      ),

      // BottomNavigationBar displays 5 navigation icons at the bottom of the screen
      // type: fixed is required when there are more than 3 items
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,  // Highlights the currently selected icon
        onTap: _onItemTapped,          // Calls _onItemTapped when an icon is pressed
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        // The middle (favorite) icon has a dark circular background like in the design
        selectedIconTheme: const IconThemeData(color: Colors.white),
        items: const [
          // Each item has an icon and an empty string label as required by the lab
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: '', // Empty label as required by the lab instructions
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: '',
          ),
        ],
      ),
    );
  }
}