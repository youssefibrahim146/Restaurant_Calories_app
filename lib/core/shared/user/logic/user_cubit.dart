import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../helpers/constants.dart';
import '../../../helpers/shared_pref_helper.dart';
import '../models/user.dart';

class UserCubit extends Cubit<User?> {
  UserCubit() : super(null);

  void emitUserState(User user) {
    emit(user);
  }

  Future<void> clearUserState() async {
    await deleteUserToken();
    emit(null);
  }

  Future<void> saveUserToken(String token) async {
    await SharedPrefHelper.setData(SharedPrefKeys.token, token);
  }

  Future<String> getUserToken() async {
    return await SharedPrefHelper.getString(SharedPrefKeys.token);
  }

  Future<void> deleteUserToken() async {
    await SharedPrefHelper.removeData(SharedPrefKeys.token);
  }
}
