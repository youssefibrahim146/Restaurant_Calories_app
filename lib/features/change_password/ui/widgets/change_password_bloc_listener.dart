import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/features/change_password/logic/change_password_cubit.dart';
import 'package:restaurant_calorie/features/change_password/logic/change_password_state.dart';

import '../../../../core/helpers/constants.dart';

class ChangePasswordBlocListener extends StatelessWidget {
  const ChangePasswordBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChangePasswordCubit, ChangePasswordState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        if (state is Error) debugPrint(state.message);
        state.whenOrNull(
          loading: () => context.showLoadingDialog(),
          success: () {
            context.pop();
            context.showAppDialog(
              icon: AppAssets.done,
              title: AppStrings.passwordChangedSuccessfully,
              message: AppStrings.passwordChangedMessage,
              onConfirmTap: () {
                context.pop();
                context.pop();
              },
            );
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
      child: SizedBox.shrink(),
    );
  }
}
