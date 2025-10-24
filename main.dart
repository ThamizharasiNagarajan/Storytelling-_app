import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const StorytellingApp());
}

class StorytellingApp extends StatelessWidget {
  const StorytellingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Story Game',
      home: const HomePage(),
    );
  }
}
