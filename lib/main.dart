import 'package:flutter/material.dart';
import 'dart:async';

import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';
import 'screens/mood_selection_screen.dart';
import 'screens/mood_detail_screen.dart';

// ============================================
// 🎯 START HERE - This is the main entry point
// ============================================
void main() {
  runApp(const MindLogApp());
}

// ============================================
// 📋 ROUTE NAMES - Like a phonebook for screens
// Instead of remembering addresses, we use names
// ============================================
class AppRoutes {
  // These are like shortcuts to each screen
  static const String splash = '/'; // Starting screen
  static const String onboarding = '/onboarding'; // Introduction
  static const String home = '/home'; // Main screen
  static const String moodSelection = '/mood-selection'; // Choose mood
  static const String moodDetail = '/mood-detail'; // Mood details
}

// ============================================
// 🏠 THE ROUTER - This is THE MOST IMPORTANT PART!
// This tells Flutter which screen to show for each route name
// ============================================
class MindLogApp extends StatelessWidget {
  const MindLogApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MindLog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.amber, useMaterial3: true),

      // ========================================
      // 🚦 ROUTER CONFIGURATION STARTS HERE
      // ========================================

      // 1️⃣ Set the starting route (first screen to show)
      initialRoute: AppRoutes.splash,

      // 2️⃣ Define all your routes (the map of your app)
      routes: {
        // When user is at '/', show SplashScreen
        AppRoutes.splash: (context) => const SplashScreen(),

        // When user goes to '/onboarding', show OnboardingScreen
        AppRoutes.onboarding: (context) => const OnboardingScreen(),

        // When user goes to '/home', show HomeScreen
        AppRoutes.home: (context) => const HomeScreen(),

        // When user goes to '/mood-selection', show MoodSelectionScreen
        AppRoutes.moodSelection: (context) => const MoodSelectionScreen(),
      },

      // 3️⃣ Handle routes that need to receive data (arguments)
      // This is for screens that need information passed to them
      onGenerateRoute: (settings) {
        // Check if the route name is '/mood-detail'
        if (settings.name == AppRoutes.moodDetail) {
          // Get the data that was passed to this route
          final args = settings.arguments as MoodDetailArguments;

          // Create and return the MoodDetailScreen with the data
          return MaterialPageRoute(
            builder: (context) => MoodDetailScreen(
              emoji: args.emoji,
              mood: args.mood,
              color: args.color,
            ),
          );
        }

        // If route not found, return null
        return null;
      },

      // ========================================
      // 🚦 ROUTER CONFIGURATION ENDS HERE
      // ========================================
    );
  }
}

// ============================================
// 📦 DATA CLASS - For passing data between screens
// When you click a mood, you need to tell the next screen:
// - Which emoji (😊, 😌, 😕, 😢)
// - What mood name (Awesome, Good, Bad, Horrible)
// - What color to use for background
// ============================================
class MoodDetailArguments {
  final String emoji;
  final String mood;
  final Color color;

  MoodDetailArguments({
    required this.emoji,
    required this.mood,
    required this.color,
  });
}
