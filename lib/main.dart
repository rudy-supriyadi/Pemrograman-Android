import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';

void main() {
  runApp(const TravenorApp());
}

class TravenorApp extends StatelessWidget {
  const TravenorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apps Liburan',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
