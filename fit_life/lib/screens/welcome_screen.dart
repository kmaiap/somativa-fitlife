import 'package:flutter/material.dart';
import 'main_navigation.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.favorite_rounded, size: 100, color: Colors.blue),
              const SizedBox(height: 20),
              const Text("FITLIFE", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const Text("Performance que move você", style: TextStyle(fontSize: 18, color: Colors.grey)),
              const SizedBox(height: 50),
              ElevatedButton(
                style: ElevatedButton.styleFrom(minimumSize: const Size(200, 50)),
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainNavigation())),
                child: const Text("Começar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}