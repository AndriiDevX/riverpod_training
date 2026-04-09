import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'counter_screen.dart';

void main() {
  runApp(
    ProviderScope(
      child: MainApp()
      )
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: const  CounterScreen()
    );
  }
}
