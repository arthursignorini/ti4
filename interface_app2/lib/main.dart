import 'package:flutter/material.dart';
import 'front/theme.dart';
import 'front/screens/login_screen.dart';
import 'front/screens/dashboard_screen.dart';
import 'front/screens/questions_screen.dart';
import 'front/screens/history_screen.dart';
import 'front/screens/suggestions_screen.dart';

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