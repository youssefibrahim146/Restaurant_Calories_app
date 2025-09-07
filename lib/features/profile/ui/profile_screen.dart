import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';

import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/custom_dailog.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/profile_setting.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/profile_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notification = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.profile,
          style: TextStyles.font20SemiBold.copyWith(
            fontWeight: FontWeight.w600,
            color: Color(0xFF101010),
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
          InkWell(
            onTap: () {
              context.pushNamed(Routes.editprofile);
            },
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SvgPicture.asset(AppStrings.editProfile),
            ),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundImage: const AssetImage('assets/avatar.jpg'),
                  ),
                  10.margin,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Manar Rabie',
                          style: TextStyles.font16SemiBold.copyWith(
                            color: Color(0xFF252725),
                          ),
                        ),
                        4.margin,
                        Text(
                          'manarrabie6m',
                          style: TextStyles.font14Regulatr.copyWith(
                            color: Color(0xFF6D6F6B),
                          ),
                        ),
                        8.margin,
                        Row(
                          children: [
                            SvgPicture.asset(AppStrings.location),
                            4.margin,
                            Expanded(
                              child: Text(
                                'Cairo,giza,55sadate',
                                style: TextStyles.font14Regulatr.copyWith(
                                  color: Color(0xFF6D6F6B),
                                ),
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

              22.margin,

              Text(
                AppStrings.ordersdetails,
                style: TextStyles.font18SemiBold.copyWith(
                  color: Color(0xFF252725),
                ),
              ),
              8.margin,
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(16, 24, 40, 0.04),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: Column(
                    children: [
                      ProfileWidget(
                        iconpath: AppStrings.coffe,
                        title: AppStrings.lastMatchedMeal,
                        trailingChevron: true,
                        onTap: () {
                          context.pushNamed(Routes.lastMatchedmeal);
                        },
                      ),
                      ProfileWidget(
                        iconpath: AppStrings.heart2,
                        title: AppStrings.likedmeals,
                        trailingChevron: true,
                        onTap: () {
                          context.pushNamed(Routes.likemeal);
                        },
                      ),
                      ProfileWidget(
                        iconpath: AppStrings.eat,
                        title: AppStrings.likedRestaurants,
                        trailingChevron: true,
                        onTap: () {
                          context.pushNamed(Routes.likeRestaurant);
                        },
                      ),
                    ],
                  ),
                ),
              ),

              20.margin,
              Text(
                AppStrings.setting,
                style: TextStyles.font18SemiBold.copyWith(
                  color: Color(0xFF252725),
                ),
              ),
              8.margin,
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(16, 24, 40, 0.04),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: ProfileSetting(
                    iconpath: AppStrings.notification,
                    title: AppStrings.notification1,
                    trailing: Transform.scale(
                      scale: 0.7,
                      child: Switch(
                        value: notification,

                        activeColor: const Color(0xFF5E5FD2),
                        onChanged: (v) => setState(() => notification = v),
                      ),
                    ),
                  ),
                ),
              ),

              20.margin,

              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(16, 24, 40, 0.04),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: Column(
                    children: [
                      ProfileWidget(
                        iconpath: AppStrings.peapol,
                        title: AppStrings.createGroup,
                        trailingChevron: true,
                      ),
                      ProfileWidget(
                        iconpath: AppStrings.profileiconadd,
                        title: AppStrings.addnewfriend,
                        trailingChevron: true,
                      ),
                      ProfileWidget(
                        iconpath: AppStrings.groub,
                        title: AppStrings.changePassword,
                        trailingChevron: true,
                        onTap: () {
                          context.pushNamed(Routes.changePassword);
                        },
                      ),
                      ProfileWidget(
                        iconpath: AppStrings.profileicon2,
                        title: AppStrings.deleteAccount,
                        trailingChevron: true,
                        onTap: () async {
                          final result = await showDialog<bool>(
                            context: context,
                            builder: (_) =>
                                const CustomDialog(type: DialogType.delete),
                          );

                          if (result == true) {
                          } else {}
                        },
                      ),

                      8.margin,

                      GestureDetector(
                        onTap: () async {
                          final result = await showDialog<bool>(
                            context: context,
                            builder: (_) =>
                                const CustomDialog(type: DialogType.logout),
                          );

                          if (result == true) {
                          } else {}
                        },
                        child: Row(
                          children: [
                            SvgPicture.asset(AppStrings.logout),
                            4.margin,
                            Text(
                              AppStrings.logout1,
                              style: TextStyles.font14Medium.copyWith(
                                color: Color(0xFFFF4141),
                              ),
                            ),
                          ],
                        ),
                      ),
                      12.margin,
                    ],
                  ),
                ),
              ),
              8.margin,
            ],
          ),
        ),
      ),
    );
  }
}
