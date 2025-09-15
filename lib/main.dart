import 'package:flutter/material.dart';
import 'package:smart_links/screens/home_screen.dart';
import 'package:smart_links/core/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // TODO: initialize Firebase or Supabase here
  runApp(const SmartLinksApp());
}

class SmartLinksApp extends StatelessWidget {
  const SmartLinksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Links',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const HomeScreen(),
    );
  }
}
