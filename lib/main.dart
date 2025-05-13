import 'package:famrise/shared/core/widgets/base_layout.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const BaseLayout(),
      debugShowCheckedModeBanner: false,
    );
  }
}
