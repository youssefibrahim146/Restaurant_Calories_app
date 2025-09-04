import 'package:flutter/material.dart';

import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/notifications/ui/widgets/notification_today_widget.dart';
import 'package:restaurant_calorie/features/notifications/ui/widgets/notification_week_widget.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.notifications,
          style: TextStyles.font20SemiBold.copyWith(
            color: ColorsManager.secondaryblack,
          ),
        ),
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: SvgPicture.asset(AppStrings.arrowLeft),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SvgPicture.asset(AppStrings.setting),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: TextStyles.font144regular.copyWith(
                    color: ColorsManager.neutral_400,
                  ),
                  children: [
                    TextSpan(text: "You have "),
                    TextSpan(
                      text: "4 Notifications ",
                      style: TextStyles.font144regular.copyWith(
                        color: ColorsManager.maincolors,
                      ),
                    ),
                    TextSpan(text: "today."),
                  ],
                ),
              ),
              20.margin,

              Text(
                AppStrings.today,
                style: TextStyles.font18SemiBold.copyWith(color: Colors.black),
              ),
              10.margin,

              NotificationTodayWidget(
                imageUrl: "https://randomuser.me/api/portraits/women/44.jpg",
                name: "Laila Ahmed",
                message: "Liked your status you posted",
                time: "45 min ago",
              ),
              NotificationTodayWidget(
                imageUrl: "https://randomuser.me/api/portraits/men/32.jpg",
                name: "Youssef Ibrahim",
                message: "just posted a new story\nCheck it out!",
                time: "50 min ago",
              ),
              NotificationTodayWidget(
                imageUrl: "https://randomuser.me/api/portraits/men/55.jpg",
                name: "Ali Mohamed",
                message:
                    "added you to the group 'Pizza lover' — Share your experience!",
                time: "1h ago",
              ),

              20.margin,

              Text(
                AppStrings.thisweek,
                style: TextStyles.font18SemiBold.copyWith(color: Colors.black),
              ),
              10.margin,

              NotificationWeekWidget(
                imageUrl:
                    "https://1000logos.net/wp-content/uploads/2017/03/McDonalds-logo.png",

                message:
                    "Save 20% on your favorite meal at McDonald's — Today only!",
                time: "2d ago",
              ),
              NotificationWeekWidget(
                imageUrl:
                    "https://1000logos.net/wp-content/uploads/2017/03/McDonalds-logo.png",

                message:
                    "Save 20% on your favorite meal at McDonald's — Today only!",
                time: "2d ago",
              ),
              NotificationWeekWidget(
                imageUrl:
                    "https://1000logos.net/wp-content/uploads/2017/03/McDonalds-logo.png",

                message:
                    "Save 20% on your favorite meal at McDonald's — Today only!",
                time: "2d ago",
              ),
              NotificationWeekWidget(
                imageUrl:
                    "https://1000logos.net/wp-content/uploads/2017/03/McDonalds-logo.png",

                message:
                    "Save 20% on your favorite meal at McDonald's — Today only!",
                time: "2d ago",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
