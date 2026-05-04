import 'package:flutter/material.dart';
import 'exercises/exercise_1.dart';
import 'exercises/exercise_3and4.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      // home: const HomeScreen(),
      routerConfig: router,
    );
  }
}
