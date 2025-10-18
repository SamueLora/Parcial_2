import 'package:flutter/material.dart';
import 'presentation/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Samuel Lora Garcés',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomeScreen(),    
    );
  }
}
