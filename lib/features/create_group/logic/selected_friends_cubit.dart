import 'package:flutter_bloc/flutter_bloc.dart';

class SelectedFriendsCubit extends Cubit<Set<String>> {
  SelectedFriendsCubit() : super({});

  void toggleFriend(String friendId) {
    final newState = Set<String>.from(state);
    if (newState.contains(friendId)) {
      newState.remove(friendId);
    } else {
      newState.add(friendId);
    }
    emit(newState);
  }

  bool isSelected(String friendId) => state.contains(friendId);
}
