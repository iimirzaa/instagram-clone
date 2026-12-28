import 'package:flutter/material.dart';
import 'package:template/core/multi_screen_widgets/app_form_field/app_form_field.dart';
import 'package:template/core/multi_screen_widgets/app_primary_button/app_primary_button.dart';
import 'package:template/core/multi_screen_widgets/app_scaffold/app_scaffold.dart';
import 'package:template/core/multi_screen_widgets/app_woodmark/app_woodmark.dart';
import 'package:template/core/routes/app_navigator.dart';
import 'package:template/core/routes/routes_name.dart';
import 'package:template/core/theme/app_dimens.dart';
import 'package:template/core/theme/theme_x.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            AppWoodMark(),
            SizedBox(height: AppDimens.design.sm,),
            Text("Email",style: context.text.bodyMedium,),
            SizedBox(height: AppDimens.design.xs,),

            AppFormField(hint: "Enter email",),

            SizedBox(height: AppDimens.design.xs,),
            Text("Password",style: context.text.bodyMedium,),
            SizedBox(height: AppDimens.design.xs,),
            AppFormField(hint: "Enter Passsword",obscure: true,),
             SizedBox(height: AppDimens.design.sm,),
            
             Align(
              alignment: Alignment.centerRight,
               child: GestureDetector(
                child: Text("Forget Password?",style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),),
               ),
             ),

            SizedBox(height: AppDimens.design.sm,),
            AppPrimaryButton(label: "Login", onPressed: (){}),
            SizedBox(height: AppDimens.design.md,),
                Center(
            child: GestureDetector(
              onTap: () {
              AppNavigator.replace(RoutesName.signup);
              },
              child: RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.bodyMedium,
                  children: [
                    const TextSpan(text: "Create an account? "),
                    TextSpan(
                      text: "SignUp",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
            

            
          ],),
        );
  }
     
}