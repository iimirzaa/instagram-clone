import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:template/core/multi_screen_widgets/app_form_field/app_form_field.dart';
import 'package:template/core/multi_screen_widgets/app_primary_button/app_primary_button.dart';
import 'package:template/core/multi_screen_widgets/app_scaffold/app_scaffold.dart';
import 'package:template/core/multi_screen_widgets/app_snack_bar/app_snack_bar.dart';
import 'package:template/core/multi_screen_widgets/app_woodmark/app_woodmark.dart';
import 'package:template/core/routes/app_navigator.dart';
import 'package:template/core/routes/routes_name.dart';
import 'package:template/core/theme/app_dimens.dart';
import 'package:template/core/theme/theme_x.dart';
import 'package:template/features/auth/session/presentation/bloc/auth_bloc.dart';

class SingupPage extends StatelessWidget {
  const SingupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) =>
          previous.status != current.status,
      listener: (context, state) {
        if (state.status == AuthStatus.success) {
          showAppSnackBar(context, message:state.message??"" ,type: AppSnackBarType.success);
          context.read<AuthBloc>().add(AuthResetRequested());
          AppNavigator.replace(RoutesName.login);
        }

        if (state.status == AuthStatus.failure) {
         showAppSnackBar(context, message: state.message??"",type: AppSnackBarType.error);
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return AppScaffold(
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AppWoodMark(),

                SizedBox(height: AppDimens.design.sm),

                // Username
                Text("Username", style: context.text.bodyMedium),
                SizedBox(height: AppDimens.design.xs),

                AppFormField(
                  hint: "Enter username",
                  errorText: state.usernameError,
                  onChanged: (value) {
                    context.read<AuthBloc>().add(
                      SignupUsernameChanged(value),
                    );
                  },
                ),

                SizedBox(height: AppDimens.design.xs),

                // Email
                Text("Email", style: context.text.bodyMedium),
                SizedBox(height: AppDimens.design.xs),

                AppFormField(
                  hint: "Enter email",
                  keyboardType: TextInputType.emailAddress,
                  errorText: state.emailError,
                  onChanged: (value) {
                    context.read<AuthBloc>().add(
                      EmailChanged(value),
                    );
                  },
                ),

                SizedBox(height: AppDimens.design.xs),

                // Password
                Text("Password", style: context.text.bodyMedium),
                SizedBox(height: AppDimens.design.xs),

                AppFormField(
                  hint: "Enter Password",
                  obscure: true,
                  errorText: state.passwordError,
                  onChanged: (value) {
                    context.read<AuthBloc>().add(
                      SignupPasswordChanged(value),
                    );
                  },
                ),

                SizedBox(height: AppDimens.design.xs),

                // Confirm Password
                Text("Confirm Password", style: context.text.bodyMedium),
                SizedBox(height: AppDimens.design.xs),

                AppFormField(
                  hint: "Enter confirm password",
                  obscure: true,
                  errorText: state.confirmPasswordError,
                  onChanged: (value) {
                    context.read<AuthBloc>().add(
                      SignupConfirmPasswordChanged(value),
                    );
                  },
                ),

                SizedBox(height: AppDimens.design.md),

                // Signup Button
                AppPrimaryButton(
                  isLoading: state.status == AuthStatus.loading,
                  label: "Sign Up",
                  onPressed: () {
                    if (state.status == AuthStatus.loading) return;

                    context.read<AuthBloc>().add(
                      SignupSubmitted(),
                    );
                  },
                ),

                SizedBox(height: AppDimens.design.md),

                // Navigate to Login
                Center(
                  child: GestureDetector(
                    onTap: () {
                      context.read<AuthBloc>().add(AuthResetRequested());
                      AppNavigator.replace(RoutesName.login);
                    },
                    child: RichText(
                      text: TextSpan(
                        style: Theme.of(context).textTheme.bodyMedium,
                        children: [
                          const TextSpan(
                            text: "Already have an account? ",
                          ),
                          TextSpan(
                            text: "Login",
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
              ],
            ),
          );
        },
      ),
    );
  }
}