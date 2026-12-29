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

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (previous, current) => previous.status != current.status,

      listener: (context, state) {
        if (state.status == AuthStatus.success) {
          showAppSnackBar(
            context,
            message: state.message ?? "",
            type: AppSnackBarType.success,
          );
          context.read<AuthBloc>().add(AuthResetRequested());
          AppNavigator.resetTo(RoutesName.home);
        }

        if (state.status == AuthStatus.failure) {
          showAppSnackBar(
            context,
            message: state.message ?? "",
            type: AppSnackBarType.error,
          );
        }
      },
      builder: (context, state) {
        return AppScaffold(
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppWoodMark(),
              SizedBox(height: AppDimens.design.sm),
              Text("Email", style: context.text.bodyMedium),
              SizedBox(height: AppDimens.design.xs),

              AppFormField(
                hint: "Enter email",
                keyboardType: TextInputType.emailAddress,
                errorText: state.emailError,
                onChanged: (value) => {
                  context.read<AuthBloc>().add(LoginEmailChanged(value)),
                },
              ),

              SizedBox(height: AppDimens.design.xs),
              Text("Password", style: context.text.bodyMedium),
              SizedBox(height: AppDimens.design.xs),
              AppFormField(
                hint: "Enter Passsword",
                keyboardType: TextInputType.visiblePassword,
                obscure: true,
                errorText: state.passwordError,
                onChanged: (value) => {
                  context.read<AuthBloc>().add(LoginPasswordChanged(value)),
                },
              ),
              SizedBox(height: AppDimens.design.sm),

              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: (){
                    AppNavigator.push(RoutesName.foregt);
                  },
                  child: Text(
                    "Forget Password?",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: AppDimens.design.sm),
              AppPrimaryButton(
                label: "Login",
                isLoading: state.status == AuthStatus.loading,
                onPressed: () {
               
                  context.read<AuthBloc>().add(LoginSubmitted());
                },
              ),
              SizedBox(height: AppDimens.design.md),
              Center(
                child: GestureDetector(
                  onTap: () {
                    context.read<AuthBloc>().add(AuthResetRequested());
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
              SizedBox(height: AppDimens.design.lg),

              Center(child: Text("OR", style: context.text.bodySmall)),

              SizedBox(height: AppDimens.design.md),

              AppPrimaryButton(
                label: "Continue with Google",
                variant: AppButtonVariant.secondary,
                icon: Icons.g_mobiledata_rounded,
                isLoading: state.status==AuthStatus.loading,
                onPressed: () {
                  context.read<AuthBloc>().add(GoogleSignInRequested());
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
