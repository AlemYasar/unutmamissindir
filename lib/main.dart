
import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';
import 'screens/person_detail_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/message_screen.dart';
import 'models/person.dart';

void main() {
  runApp(const UnutmamissindirApp());
}

class UnutmamissindirApp extends StatelessWidget {
  const UnutmamissindirApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unutmamışsındır',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2563EB),
        brightness: Brightness.light,
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const OnboardingScreen());
          case '/home':
            return MaterialPageRoute(builder: (_) => const HomeScreen());
          case '/personDetail':
            final person = settings.arguments as Person?;
            return MaterialPageRoute(builder: (_) => PersonDetailScreen(person: person));
          case '/settings':
            return MaterialPageRoute(builder: (_) => const SettingsScreen());
          case '/message':
            final person = settings.arguments as Person?;
            return MaterialPageRoute(builder: (_) => MessageScreen(person: person));
          default:
            return null;
        }
      },
    );
  }
}
