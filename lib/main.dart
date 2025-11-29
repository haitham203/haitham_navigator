import 'package:flutter/material.dart';

import 'navigators/haitham_navigator.dart';

void main() {
  runApp(const HaithamApp());
}

class HaithamApp extends StatelessWidget {
  const HaithamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Haitham Navigator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: HaithamNavigator(),
      ),
    );
  }
}
