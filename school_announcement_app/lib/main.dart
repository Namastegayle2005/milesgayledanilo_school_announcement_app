import 'package:flutter/material.dart';
import 'package:school_announcement_app/screens/add_edit_announcement_screen.dart';
import 'package:school_announcement_app/screens/lessons_screen.dart';
import 'package:school_announcement_app/screens/main_scaffold.dart';
import 'package:school_announcement_app/screens/profile_screen.dart';
import 'package:school_announcement_app/screens/settings_screen.dart';
import 'package:school_announcement_app/screens/signup_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF007AFF),
      background: const Color(0xFFF2F2F7),
    );

    return MaterialApp(
      title: 'School Announcement App',
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/main': (context) => const MainScaffold(),
        '/home': (context) => const HomeScreen(),
        '/lessons':(context) => const LessonsScreen(),
        '/profile':(context) => const ProfileScreen(),
        '/settings':(context) => const SettingsScreen(),
        '/add_edit_announcement': (context) => const AddEditAnnouncementScreen(),
      },
    );
  }
}