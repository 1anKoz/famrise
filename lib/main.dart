import 'package:famrise/shared/core/widgets/base_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  await dotenv.load();
  runApp(const MyApp());
}

//TODO: Add global error handling (try to fast scroll up and down on articles page)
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
