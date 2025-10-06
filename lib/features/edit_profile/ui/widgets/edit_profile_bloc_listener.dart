import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/helpers/constants.dart';
import '../../logic/edit_profile_cubit.dart';
import '../../logic/edit_profile_state.dart';

class EditProfileBlocListener extends StatelessWidget {
  const EditProfileBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<EditProfileCubit, EditProfileState>(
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
              title: AppStrings.profileUpdated,
              message: AppStrings.profileUpdatedMessage,
              onConfirmTap: () {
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
      child: const SizedBox.shrink(),
    );
  }
}
