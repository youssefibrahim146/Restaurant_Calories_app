import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/features/main/logic/bottom_navigation_cubit.dart';

import '../../../../core/routing/routes.dart';
import '../../logic/logout_cubit.dart';

class LogoutBlocListener extends StatelessWidget {

  const LogoutBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogoutCubit, bool>(
      listenWhen: (_, current) => current,
      listener: (_, state) {
        if (state) {
          context.pop();
          context.read<BottomNavigationCubit>().navigateToTab(0);
          // context.pushNamedAndRemoveUntil(Routes.splashScreen, predicate: (_) => false);
        }
      },
      child: const SizedBox.shrink(),
    );
  }
}
