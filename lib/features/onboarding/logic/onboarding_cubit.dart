import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingCubit extends Cubit<int> {
  OnboardingCubit() : super(0);

  void navigateToNextPage() {
    if (state == 2) return;
    emit(state + 1);
  }

  void navigateToPreviousPage() {
    if (state == 0) return;
    emit(state - 1);
  }

  void navigateToPage(int page) {
    emit(page);
  }
}
