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
import 'package:template/features/auth/session/presentation/bloc/auth_bloc.dart';

class ForgetPasswordPage extends StatelessWidget {
  const ForgetPasswordPage({super.key});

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
          AppNavigator.resetTo(RoutesName.login);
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppWoodMark(),
              SizedBox(height: AppDimens.design.md),
              Text(
                "Enter your registered email address below. We'll send you a password reset link to help you regain access to your account.",
              ),
              SizedBox(height: AppDimens.design.xs),
              AppFormField(
                hint: "Enter your email",
                errorText: state.emailError,
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) {
                  context.read<AuthBloc>().add(EmailChanged(value));
                },
              ),
              SizedBox(height: AppDimens.design.md),
              AppPrimaryButton(
                label: "Send link",
                isLoading: state.status == AuthStatus.loading,
                onPressed: () {
                  context.read<AuthBloc>().add(ForgetPasswordRequested());
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
