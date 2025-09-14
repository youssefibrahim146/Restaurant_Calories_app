import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/routing/routes.dart';
import '../../logic/logout_cubit.dart';

class LogoutBlocListener extends StatelessWidget {
  const LogoutBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogoutCubit, bool>(
      listenWhen: (_, current) => current,
      listener: (context, state) {
        if (state) {
          context.pushNamedAndRemoveUntil(Routes.loginScreen, predicate: (_) => false);
        }
      },
      child: const SizedBox.shrink(),
    );
  }
}
