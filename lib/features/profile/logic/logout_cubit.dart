import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';

class LogoutCubit extends Cubit<bool> {
  final UserCubit _userCubit;

  LogoutCubit(this._userCubit) : super(false);

  void logout() async {
    await _userCubit.clearUserState();
    emit(true);
  }
}
