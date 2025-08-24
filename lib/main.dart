import 'package:flutter/material.dart';
import 'package:my_first_app_master_rsx_2024_2025/views/screen/widget_tree.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          color: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.bold
        ),
        ),
        colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.teal,
          brightness: Brightness.light
        )
      ),
      home: WidgetTree(),
    );
  }
}

