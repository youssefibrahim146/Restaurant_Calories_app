import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/heda_widget.dart';
import 'package:restaurant_calorie/features/notifications/ui/widgets/notification_item.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/widgets/common_app_bar.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.notifications,
        actionIcon: SvgPicture.asset(AppAssets.settingIcon, matchTextDirection: true,),
      ),
      body: ListView(
        padding: EdgeInsetsDirectional.all(16),
        children: [
          RichText(
            text: TextSpan(
              style: TextStyles.font14.copyWith(color: const Color(0xFF888A86)),
              children: [
                TextSpan(text: 'You have'),
                TextSpan(
                  text: ' 4 Notifications ',
                  style: TextStyles.font14Medium.copyWith(
                    color: ColorsManager.primary,
                  ),
                ),
                TextSpan(text: 'today.'),
              ],
            ),
          ),
          24.margin,
          _buildNotificationList('Today'),
          12.margin,
          _buildNotificationList('This week'),
        ],
      ),
      // body: _buildNoNotifications(),
    );
  }

  Widget _buildNotificationList(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyles.font18SemiBold.copyWith(color: Colors.black),
        ),
        8.margin,
        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 3,
          itemBuilder: (context, index) => NotificationItem(
            imageUrl: 'https://avatars.githubusercontent.com/u/114784684?v=4',
            name: 'Youssef ibrahim',
            message:
                'added you to the group “Pizza lover” .Share your experience!',
            time: '45 min ago.',
            isRead: title == 'Today',
          ),
        ),
      ],
    );
  }

  Widget _buildNoNotifications() {
    return Padding(
      padding: const EdgeInsetsDirectional.all(16),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: SvgPicture.asset(AppAssets.noNotifications, matchTextDirection: true,),
                  ),
                  16.margin,
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyles.font12.copyWith(
                        color: const Color(0xFF6D6F6B),
                        height: 2,
                      ),
                      children: [
                        TextSpan(
                          text: 'No new notifications ',
                          style: TextStyles.font12Medium.copyWith(
                            color: const Color(0xFFFF4141),
                          ),
                        ),
                        TextSpan(
                          text:
                              'for now!\nwe\'ll let you know when something exciting happens',
                        ),
                      ],
                    ),
                  ),
                  100.margin,
                ],
              ),
            ),
          ),
          HedaWidget(),
        ],
      ),
    );
  }
}
