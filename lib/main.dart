import 'package:flutter/material.dart';
import 'package:proaims__project/features/bottomnavigationbar/view/bottomnavbar_screen.dart';
import 'package:proaims__project/features/splash/view/splash_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BottomnavbarScreen(),
    );
  }
}
