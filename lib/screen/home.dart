
import "package:flutter/material.dart";
import '../block.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  // Declaring a function
  void doSomething() {
    print("Bla bla");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: doSomething,
          icon: const Icon(Icons.menu),
        ),
        backgroundColor: Colors.blue,
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: onToggleTheme,
          ),
        ],
      ),

      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 15),

            // Profile Picture
            ClipOval(
              child: Image.asset(
                'assets/football.png',
                width: 160,
                height: 160,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 10),

            // Name
            const Text(
              "Messi",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),

            const SizedBox(height: 8),

            // Football Player Label
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(88.888),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                 
                  SizedBox(width: 4),
                  Text(
                    "Football Player",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Three Football Blocks
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Block(
                      "The GOAT",
                      "assets/goat.png",
                      colour: Color.fromARGB(255, 131, 131, 252),
                      number: 10,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Block(
                      "Barcelona",
                      "assets/fcb.png",
                      colour: Color.fromARGB(255, 77, 91, 243),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Block(
                      "Miami",
                      "assets/intermiami.png",
                      colour: Color.fromARGB(255, 65, 107, 244),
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
