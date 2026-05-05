import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/fitness_provider.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => FitnessProvider(),
      child: const FitLifeApp(),
    ),
  );
}

class FitLifeApp extends StatelessWidget {
  const FitLifeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final fitnessProvider = Provider.of<FitnessProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fit life',
      theme: fitnessProvider.isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: const WelcomeScreen(),
    );
  }
}
