import 'package:famrise/shared/core/constants/famrise_color_palette.dart';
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
      theme: ThemeData(
        primaryColor: FamRiseColorPalette.blackGreySwatch[700],
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: FamRiseColorPalette.blackGreySwatch,
          accentColor: FamRiseColorPalette.blackGreySwatch[500],
        ),
        inputDecorationTheme: InputDecorationTheme(
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: FamRiseColorPalette.blackGreySwatch[400]!,
              width: 2.0,
            ),
          ),
        ),
        indicatorColor: FamRiseColorPalette.blackGreySwatch[500],
      ),
      home: const BaseLayout(),
      debugShowCheckedModeBanner: false,
    );
  }
}
