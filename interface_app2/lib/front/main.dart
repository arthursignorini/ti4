import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/questions_screen.dart';
import 'screens/history_screen.dart';
import 'screens/suggestions_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Studa+',
      theme: appTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/questions': (context) => const QuestionsScreen(),
        '/history': (context) => const HistoryScreen(),
        '/suggestions': (context) => const SuggestionsScreen(),
      },
    );
  }
}