import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/learning_screen.dart';
import 'services/learning_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LearningProvider()..initialize(),
      child: MaterialApp(
        title: 'Language Learning',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const LearningScreen(),
      ),
    );
  }
}
