import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_state_synchronization_example/providers/themeChange.dart';
import 'screens/home/home.dart';

void main() {
  runApp(
      ChangeNotifierProvider(
    create: (context) => changeThemeModel(),
    child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}