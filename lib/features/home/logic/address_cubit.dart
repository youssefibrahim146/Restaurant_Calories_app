import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/user/logic/user_cubit.dart';

class AddressCubit extends Cubit<String?> {
  final UserCubit _userCubit;

  AddressCubit(this._userCubit) : super(null);

  String? address;

  Future<void> getAddress() async {
    if (this.address != null) {
      emit(this.address);
      return;
    }
    final address = await getAddressFromLatLng(_userCubit.currentLat, _userCubit.currentLng);
    this.address = address;
    emit(address);
  }
}
