import 'package:flutter/material.dart';
import 'package:space_app/core/theme/theme_manager.dart';
import 'package:space_app/on_boarding.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  return runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnBoarding(),
      theme: ThemeManager.themeManager,
    );
  }
}
