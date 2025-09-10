import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/profile/data/models/profile_item_model.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/profile_item_widget.dart';

import '../../../core/routing/routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: 'Profile',
        actionIcon: GestureDetector(
          onTap: () {
            context.pushNamed(Routes.editProfileScreen);
          },
          child: SvgPicture.asset(AppStrings.edit),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16, 16, 16, 90),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(radius: 35, backgroundImage: const AssetImage('assets/avatar.jpg')),
                12.margin,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Manar Rabie',
                        style: TextStyles.font16Medium.copyWith(color: Color(0xFF252725)),
                      ),
                      Text(
                        'manarrabie6m',
                        style: TextStyles.font14.copyWith(color: Color(0xFF6D6F6B)),
                      ),
                      6.margin,
                      Row(
                        children: [
                          SvgPicture.asset(AppStrings.location),
                          4.margin,
                          Expanded(
                            child: Text(
                              'Cairo,giza,55sadate',
                              style: TextStyles.font14.copyWith(color: Color(0xFF6D6F6B)),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            24.margin,
            Text(
              AppStrings.ordersDetails,
              style: TextStyles.font18SemiBold.copyWith(color: Color(0xFF252725)),
            ),
            8.margin,
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                child: Column(
                  children: ordersDetails
                      .map(
                        (item) => ProfileItemWidget(
                          icon: item.icon,
                          title: item.title,
                          type: item.type,
                          onTap: item.route != null ? () => context.pushNamed(item.route!) : null,
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            16.margin,
            Text(
              AppStrings.setting,
              style: TextStyles.font18SemiBold.copyWith(color: Color(0xFF252725)),
            ),
            8.margin,
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: settings
                    .map(
                      (item) =>
                          ProfileItemWidget(icon: item.icon, title: item.title, type: item.type),
                    )
                    .toList(),
              ),
            ),
            16.margin,
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: userActions
                    .map(
                      (item) => ProfileItemWidget(
                        icon: item.icon,
                        title: item.title,
                        type: item.type,
                        onTap: item.route != null
                            ? () => context.pushNamed(item.route!)
                            : item.title == 'Delete Account'
                            ? () {
                                context.showAppDialog(
                                  showButtons: true,
                                  question: true,
                                  titleSuffixColor: const Color(0xFFFF4141),
                                  titleColor: const Color(0xFF252725),
                                  titleSuffix: 'delete your account',
                                  icon: AppStrings.deleteAccountDialogIcon,
                                  title: AppStrings.questionDialogTitle,
                                  message: AppStrings.deleteAccountDialogTitle,
                                  backgroundColor: const Color(0xFFFF4141),
                                  confirmButtonTextStyle: TextStyles.font16Medium.copyWith(
                                    color: Colors.white,
                                  ),
                                  confirmText: 'Delete',
                                  onConfirmTap: () {
                                    context.pop();
                                  },
                                );
                              }
                            : item.title == 'Logout'
                            ? () {
                                context.showAppDialog(
                                  question: true,
                                  titleSuffixColor: const Color(0xFFFF4141),
                                  titleSuffix: 'log out',
                                  showButtons: true,
                                  titleColor: const Color(0xFF252725),
                                  icon: AppStrings.logoutDialogIcon,
                                  title: AppStrings.questionDialogTitle,
                                  message: AppStrings.passwordChangedMessage,
                                  backgroundColor: const Color(0xFFFF4141),
                                  confirmButtonTextStyle: TextStyles.font16Medium.copyWith(
                                    color: Colors.white,
                                  ),
                                  confirmText: 'Logout',
                                  onConfirmTap: () {
                                    context.pop();
                                  },
                                );
                              }
                            : null,
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
