import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../mock_data/friend.dart';
import '../helpers/constants.dart';
import '../theming/styles.dart';

class FriendItem extends StatelessWidget {
  final Friend friend;

  const FriendItem({super.key, required this.friend});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: const Color(0xFFF6F6F5))),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 18, backgroundImage: NetworkImage(friend.avatar)),
          4.margin,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  friend.name,
                  style: TextStyles.font12Medium.copyWith(color: const Color(0xFF252725)),
                ),
                4.margin,
                Text(
                  friend.username,
                  style: TextStyles.font10.copyWith(color: const Color(0xFF6D6F6B)),
                ),
              ],
            ),
          ),
          SvgPicture.asset(AppStrings.addSquareOutlineIcon, width: 20, height: 20),
        ],
      ),
    );
  }
}
