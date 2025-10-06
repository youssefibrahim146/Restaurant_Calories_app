import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/features/forget_password/logic/forgot_password_state.dart';

import '../../../../core/routing/routes.dart';
import '../../logic/forgot_password_cubit.dart';

class ForgotPasswordBlocListener extends StatelessWidget {
  const ForgotPasswordBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        if (state is Error) debugPrint(state.message);
        state.whenOrNull(
          loading: () => context.showLoadingDialog(),
          success: (token) {
            context.pop();
            context.pushNamed(Routes.resetPasswordScreen, arguments: token);
          },
          error: (message) {
            context.pop();
            context.showCustomDialog(
              title: AppStrings.error,
              message: message,
              dialogType: DialogType.error,
              btnOkText: AppStrings.gotIt,
            );
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
