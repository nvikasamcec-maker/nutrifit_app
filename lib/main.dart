import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:nutrifit_app/providers/user_provider.dart';
import 'package:provider/provider.dart'; // REQUIRED: Add this package
// Make sure to import the UserProvider file we created
import 'user_provider.dart';
import 'package:nutrifit_app/screens/settings/settings_screen.dart';
import 'screens/splash/splash_screen.dart';
import 'utils/theme_notifier.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // Initialize Firebase

  // WRAP THE APP WITH THE PROVIDER
  // This gives the whole app access to UserProvider (Gender/Health Data)
  runApp(
    ChangeNotifierProvider(
      create: (context) => UserProvider(),
      child: const NutriFitApp(),
    ),
  );
}

class NutriFitApp extends StatelessWidget {
  const NutriFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    // We listen to the ThemeNotifier for dark/light mode changes
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeNotifier.themeMode,
      builder: (context, mode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'NutriFit',

          // --- Theme Definitions ---
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.deepOrange,
            scaffoldBackgroundColor: Colors.grey.shade50,
            inputDecorationTheme: const InputDecorationTheme(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          // Basic Dark Theme (You can customize this further if needed)
          darkTheme: ThemeData.dark().copyWith(
            primaryColor: Colors.deepOrange,
            // Ensure buttons match your brand in dark mode
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
              ),
            ),
          ),

          // Connects the mode to the listener
          themeMode: mode,

          // Your existing splash screen
          home: SplashScreen(onThemeChanged: (bool p1) {  }),
        );
      },
    );
  }
}