import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart' show CommonAppBar;
import 'package:restaurant_calorie/core/widgets/friend_item.dart';
import 'package:restaurant_calorie/core/widgets/friend_item_skeleton.dart';
import 'package:restaurant_calorie/features/accept_friend_request/logic/accept_friend_cubit.dart';
import 'package:restaurant_calorie/features/accept_friend_request/logic/accept_friend_state.dart';
import 'package:restaurant_calorie/features/create_group/logic/my_friends_cubit.dart';

class AcceptFriendRequestScreen extends StatefulWidget {
  const AcceptFriendRequestScreen({super.key});

  @override
  State<AcceptFriendRequestScreen> createState() => _AcceptFriendRequestScreenState();
}

class _AcceptFriendRequestScreenState extends State<AcceptFriendRequestScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AcceptFriendCubit>().getFriendRequests();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(title: AppStrings.friendRequests),
      body: BlocBuilder<AcceptFriendCubit, AcceptFriendState>(
        builder: (context, state) {
          return state.when(
            initial: () => SizedBox.shrink(),
            loading: () => ListView.separated(
              padding: const EdgeInsetsDirectional.all(16),
              itemCount: 5,
              shrinkWrap: true,
              itemBuilder: (context, index) => FriendItemSkeleton(),
              separatorBuilder: (context, index) => 2.margin,
            ),
            success: (users) {
              if (users.isEmpty) {
                return Center(
                  child: Text(AppStrings.noFriendRequests, textAlign: TextAlign.center),
                );
              }
              return ListView.separated(
                padding: const EdgeInsetsDirectional.all(16),
                itemCount: users.length,
                itemBuilder: (context, index) => FriendItem(
                  friend: users[index],
                  onSelected: () {
                    context.read<AcceptFriendCubit>().acceptFriendRequest(
                      users[index].requestId!,
                      users[index].id,
                    );
                    context.read<MyFriendsCubit>().addFriend(users[index]);
                  },
                  isSelected: users[index].sent,
                  conversation: false,
                ),
                separatorBuilder: (context, index) => 2.margin,
              );
            },
            error: (error) => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
