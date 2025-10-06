import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class NotificationItem extends StatelessWidget {
  // TODO: change imageUrl and name to User model
  final String imageUrl;
  final String? name;
  final String message;

  // TODO: change time to DateTime
  final String time;
  final bool isRead;

  const NotificationItem({
    super.key,
    required this.imageUrl,
    this.name,
    required this.message,
    required this.time,
    required this.isRead,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(vertical: 8, horizontal: 4),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFF6F6F5)),
      ),
      child: Row(
        children: [
          if (isRead)
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorsManager.primary,
              ),
            ),
          if (isRead) 4.margin,
          CircleAvatar(
            radius: 24,
            backgroundImage: CachedNetworkImageProvider(imageUrl),
          ),
          8.margin,
          Expanded(
            child: RichText(
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                style: TextStyles.font12Medium.copyWith(
                  color: const Color(0xFF6D6F6B),
                ),
                children: [
                  if (name != null)
                    TextSpan(
                      text: '$name ',
                      style: TextStyles.font12Medium.copyWith(
                        color: ColorsManager.primary,
                      ),
                    ),
                  TextSpan(text: message),
                  TextSpan(text: ' - $time'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
