
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:instagram_clone/core/theme/dark_theme.dart';
import 'package:instagram_clone/core/theme/light_theme.dart';
import 'package:instagram_clone/features/welcome/presentation/screens/welcome_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: false,

      builder: (context, child) {
        return MaterialApp(
          title: 'Instagram Clone',
          debugShowCheckedModeBanner: false,

          theme: LightTheme.theme,
          darkTheme: DarkTheme.theme,
          themeMode: ThemeMode.system,

          home: const WelcomePage(),
        );
      },
    );
  }
}
