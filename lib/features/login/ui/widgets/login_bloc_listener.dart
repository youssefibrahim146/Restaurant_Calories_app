import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/features/main/logic/bottom_navigation_cubit.dart';
import '../../../../core/helpers/constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../logic/login_cubit.dart';
import '../../logic/login_state.dart';

class LoginBlocListener extends StatelessWidget {
  final int? desiredIndex;

  const LoginBlocListener({super.key, this.desiredIndex});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        if (state is Error) debugPrint(state.message);

        state.whenOrNull(
          loading: (_) {
            context.showLoadingDialog();
          },
          success: (_) {
            context.pop();
            isLoggedInUser = true;
            // context.pushNamedAndRemoveUntil(Routes.splashScreen, predicate: (_) => false);
            if (desiredIndex != null) {
              context.read<BottomNavigationCubit>().navigateToTab(desiredIndex!);
            }
            context.pop();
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
