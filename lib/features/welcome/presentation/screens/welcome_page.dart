import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_clone/core/widgets/elevated_button.dart';
import 'package:instagram_clone/core/widgets/instagram_logo.dart';
import 'package:instagram_clone/core/widgets/textfied.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(12.0.r),
            child: Column(
              children: [
                InstagramLogo(),
                InstagramTextField(hintText: 'Username, email or phone number'),

                InstagramTextField(hintText: 'Password', obscureText: true),
                InstagramButton(
                  text: 'Log in',
                  isLoading: false,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
