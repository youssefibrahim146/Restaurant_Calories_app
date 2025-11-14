import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/routing/routes.dart';
import '../../logic/signup_cubit.dart';
import '../../logic/signup_state.dart';

class SignupBlocListener extends StatelessWidget {
  final int? desiredIndex;

  const SignupBlocListener({super.key, this.desiredIndex});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignupCubit, SignupState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Loaded || current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: (_) {
            context.showLoadingDialog();
          },
          loaded: (_) {
            context.pop();
            context.pushNamed(Routes.loginScreen, arguments: desiredIndex);
          },
          error: (message, _) {
            context.pop();
            context.showCustomDialog(
              title: AppStrings.authenticationError,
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
