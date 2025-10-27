import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/user/models/user.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import '../helpers/constants.dart';
import '../theming/styles.dart';

class FriendItem extends StatelessWidget {
  final User friend;
  final bool isSelected;
  final VoidCallback? onSelected;
  final bool isFriend;
  final bool conversation;

  const FriendItem({
    super.key,
    required this.friend,
    this.isSelected = false,
    this.onSelected,
    this.isFriend = false,
    this.conversation = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: conversation
          ? () {
              context.read<ConversationsCubit>().getConversationOrCreateIt(
                friend.id,
                friend.fullName,
              );
            }
          : null,
      child: Container(
        padding: EdgeInsetsDirectional.symmetric(vertical: 4),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: const Color(0xFFF6F6F5))),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFFCAE9C9),
              child: Icon(Icons.person_outline, color: ColorsManager.primary),
            ),
            4.margin,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    friend.fullName,
                    style: TextStyles.font12Medium.copyWith(color: const Color(0xFF252725)),
                  ),
                  // 4.margin,
                  // Text(
                  //   friend.username,
                  //   style: TextStyles.font10.copyWith(color: const Color(0xFF6D6F6B)),
                  // ),
                ],
              ),
            ),
            if (!isFriend)
              GestureDetector(
                onTap: onSelected,
                child: SvgPicture.asset(
                  isSelected ? AppAssets.tickSquareIcon : AppAssets.addSquareOutlineIcon,
                  matchTextDirection: true,
                  width: 20,
                  height: 20,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
