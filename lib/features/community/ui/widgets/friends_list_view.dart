import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/widgets/friend_item.dart';

import 'chats_list_view.dart';

class FriendsListView extends StatelessWidget {
  final TabType tabType;
  final List<User> friends;
  final VoidCallback? onAddPressed;
  final String emptyText;

  const FriendsListView({
    super.key,
    required this.tabType,
    required this.friends,
    this.onAddPressed,
    required this.emptyText,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        friends.isEmpty
            ? _buildEmptyScrollable(
                child: Center(child: Text(emptyText, textAlign: TextAlign.center)),
              )
            : ListView.separated(
                itemCount: friends.length,
                itemBuilder: (context, index) {
                  return FriendItem(friend: friends[index], isFriend: true);
                },
                separatorBuilder: (context, index) => 4.margin,
              ),
        if (tabType != TabType.all)
          Positioned(
            bottom: 40,
            right: 16,
            child: FloatingActionButton(
              onPressed: onAddPressed,
              backgroundColor: ColorsManager.primary,
              foregroundColor: const Color(0xFFFBFBFB),
              shape: CircleBorder(),
              elevation: 0,
              child: Icon(Icons.add),
            ),
          ),
      ],
    );
  }

  Widget _buildEmptyScrollable({Widget? child}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: child ?? SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
