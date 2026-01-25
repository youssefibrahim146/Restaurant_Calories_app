import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/features/main/logic/bottom_navigation_cubit.dart';
import 'package:restaurant_calorie/features/profile/logic/delete_user_cubit.dart';

class DeleteUserBlocListener extends StatelessWidget {
  const DeleteUserBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeleteUserCubit, bool>(
      listenWhen: (_, current) => current,
      listener: (context, state) {
        if (state) {
          context.pop();
          context.read<BottomNavigationCubit>().navigateToTab(0);
          // context.pushNamedAndRemoveUntil(Routes.loginScreen, predicate: (_) => false);
        }
      },
      child: SizedBox.shrink(),
    );
  }
}
