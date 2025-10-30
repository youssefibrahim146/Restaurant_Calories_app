import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/profile/data/models/profile_item_model.dart';
import 'package:restaurant_calorie/features/profile/logic/delete_user_cubit.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/logout_bloc_listener.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/profile_item_widget.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/shared/profile/logic/profile_cubit.dart';
import '../../../core/shared/profile/logic/profile_state.dart';
import '../logic/logout_cubit.dart';
import 'widget/delete_user_bloc_listener.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Container(
                  width: 60,
                  height: 60,
                  padding: EdgeInsetsDirectional.all(2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFCAE9C9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.person_outline,
                    color: ColorsManager.primary,
                  ),
                ),
              ),
              12.margin,
              Expanded(
                child: BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    return state.when(
                      initial: () => const SizedBox.shrink(),
                      loading: () => _buildProfileShimmer(),
                      loaded: (profile) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            profile.data!.user.fullName,
                            style: TextStyles.font16Medium.copyWith(
                              color: const Color(0xFF252725),
                            ),
                          ),
                          Text(
                            profile.data!.username,
                            style: TextStyles.font14.copyWith(
                              color: const Color(0xFF6D6F6B),
                            ),
                          ),
                          6.margin,
                          if (profile.data!.address != null)
                            Row(
                              children: [
                                SvgPicture.asset(
                                  AppAssets.location,
                                  matchTextDirection: true,
                                ),
                                4.margin,
                                Expanded(
                                  child: Text(
                                    profile.data!.address!,
                                    style: TextStyles.font14.copyWith(
                                      color: const Color(0xFF6D6F6B),
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                      error: (msg) => const SizedBox.shrink(),
                    );
                  },
                ),
              ),
            ],
          ),
          4.margin,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Divider(
              color: const Color(0xFF2E7D32),
              thickness: 0.6,
              height: 16,
            ),
          ),
          24.margin,
          Text(
            AppStrings.ordersDetails,
            style: TextStyles.font18SemiBold.copyWith(color: Color(0xFF2E7D32)),
          ),
          8.margin,
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 8,
                vertical: 12,
              ),
              child: Column(
                children: ordersDetails
                    .map(
                      (item) => ProfileItemWidget(
                        icon: item.icon,
                        title: item.title,
                        type: item.type,
                        onTap: item.route != null
                            ? () => context.pushNamed(item.route!)
                            : null,
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          // 16.margin,
          // Text(
          //   AppStrings.setting,
          //   style: TextStyles.font18SemiBold.copyWith(color: Color(0xFF252725)),
          // ),
          // 8.margin,
          // Container(
          //   padding: EdgeInsetsDirectional.symmetric(vertical: 12, horizontal: 8),
          //   width: double.infinity,
          //   decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          //   child: Column(
          //     children: settings
          //         .map(
          //           (item) =>
          //               ProfileItemWidget(icon: item.icon, title: item.title, type: item.type),
          //         )
          //         .toList(),
          //   ),
          // ),
          16.margin,
          Text(
            AppStrings.setting,
            style: TextStyles.font18SemiBold.copyWith(color: Color(0xFF2E7D32)),
          ),
          8.margin,
          Container(
            padding: EdgeInsetsDirectional.symmetric(
              vertical: 12,
              horizontal: 8,
            ),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),

            child: Column(
              children: [
                for (int i = 0; i < userActions.length; i++) ...[
                  ProfileItemWidget(
                    icon: userActions[i].icon,
                    title: userActions[i].title,
                    type: userActions[i].type,
                    onTap: userActions[i].route != null
                        ? () => context.pushNamed(userActions[i].route!)
                        : userActions[i].title == AppStrings.deleteAccount
                        ? () {
                            context.showAppDialog(
                              showButtons: true,
                              question: true,
                              titleSuffixColor: const Color(0xFFFF4141),
                              titleColor: const Color(0xFF252725),
                              titleSuffix: AppStrings.deleteYourAccount,
                              icon: AppAssets.deleteAccountDialogIcon,
                              title: AppStrings.questionDialogTitle,
                              message: AppStrings.deleteAccountDialogTitle,
                              backgroundColor: const Color(0xFFFF4141),
                              confirmButtonTextStyle: TextStyles.font16Medium
                                  .copyWith(color: Colors.white),
                              confirmText: AppStrings.delete,
                              onConfirmTap: () =>
                                  context.read<DeleteUserCubit>().deleteUser(),
                            );
                          }
                        : userActions[i].title == AppStrings.logout
                        ? () {
                            context.showAppDialog(
                              question: true,
                              titleSuffixColor: const Color(0xFFFF4141),
                              titleSuffix: AppStrings.logout,
                              showButtons: true,
                              titleColor: const Color(0xFF252725),
                              icon: AppAssets.logoutDialogIcon,
                              title: AppStrings.questionDialogTitle,
                              message: AppStrings.passwordChangedMessage,
                              backgroundColor: const Color(0xFFFF4141),
                              confirmButtonTextStyle: TextStyles.font16Medium
                                  .copyWith(color: Colors.white),
                              confirmText: AppStrings.logout,
                              onConfirmTap: () =>
                                  context.read<LogoutCubit>().logout(),
                            );
                          }
                        : null,
                  ),

                  if (i != userActions.length - 1)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Divider(
                        color: const Color(0xFF2E7D32),
                        thickness: 0.6,
                        height: 16,
                      ),
                    ),
                ],
              ],
            ),
          ),

          const LogoutBlocListener(),

          const DeleteUserBlocListener(),
        ],
      ),
    );
  }

  Widget _buildProfileShimmer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: 140,
            height: 16,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: 100,
            height: 14,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Container(width: 16, height: 16, color: Colors.grey.shade300),
            const SizedBox(width: 6),
            Expanded(
              child: Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  height: 14,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
