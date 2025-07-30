import 'package:flutter/material.dart';
import 'package:flutter_frontend/screens/settings/settings_screen.dart';
import 'package:flutter_frontend/screens/auth/register_screen.dart';
import 'package:flutter_frontend/screens/home/home_screen.dart';
import 'package:flutter_frontend/screens/feedback/feedback_screen.dart';
import 'package:flutter_frontend/screens/auth/WelcomeScreen.dart';
import 'package:flutter_frontend/screens/auth/MobileEntryScreen.dart';
import 'package:flutter_frontend/screens/auth/LoginScreen.dart';


void main() {
  // Make sure widgets are bound and ready
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const RupaApp());
}

// Main root widget of your application
class RupaApp extends StatelessWidget {
  const RupaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rupa – Homework Helper',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Start with the register screen for now
      home: const RegisterPage(),
      routes: {
        '/register': (context) => const RegisterPage(),
        '/home': (context) =>
            const HomePage(title: 'Home', userName: 'KDU User'),
        '/settings': (context) => const SettingsPage(),
        '/feedback': (context) => FeedbackScreen(),
        '/': (context) => const WelcomeScreen(),
        '/mobile': (context) => const MobileEntryScreen(),
        '/login': (context) => const LoginScreen(),

      },
    );
  }
}
