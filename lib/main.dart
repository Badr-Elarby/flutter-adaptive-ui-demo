import 'package:flutter/material.dart';
import 'features/demo/adaptive_demo_screen.dart';

void main() {
  runApp(const AdaptiveUIDemoApp());
}

class AdaptiveUIDemoApp extends StatelessWidget {
  const AdaptiveUIDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adaptive UI Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const AdaptiveDemoScreen(),
    );
  }
}
