import 'package:flutter/material.dart';
import 'package:instagram_clone/core/widgets/textfied.dart';
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body:SafeArea(
      child: Center(
       child: Column(
          children: [
            Text("Hello"),
            buildInputField()
          ],
        ),
      ),
    )
    );
  }
}