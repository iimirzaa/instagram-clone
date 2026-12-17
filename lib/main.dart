import 'package:flutter/material.dart';
import 'package:instagram_clone/core/theme/dark_theme.dart';
import 'package:instagram_clone/core/theme/light_theme.dart';
import 'package:instagram_clone/features/welcome/presentation/screens/welcome_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: LightTheme.theme,
      darkTheme: DarkTheme.theme,
      themeMode: ThemeMode.system,
      home:const WelcomePage() ,
    );
  }
}

