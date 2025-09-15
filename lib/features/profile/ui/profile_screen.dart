import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/profile/data/models/profile_item_model.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/logout_bloc_listener.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/profile_item_widget.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/shared/profile/logic/profile_cubit.dart';
import '../../../core/shared/profile/logic/profile_state.dart';
import '../logic/logout_cubit.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
                // TODO: change later
                // child: BlocBuilder<ProfileCubit, ProfileState>(
                //   builder: (context, state) {
                //     return state.when(
                //       initial: () => const SizedBox.shrink(),
                //       loading: () => _buildProfileShimmer(),
                //       loaded: (profile) => Column(
                //         crossAxisAlignment: CrossAxisAlignment.start,
                //         children: [
                //           Text(
                //             profile.data!.user.fullName,
                //             style: TextStyles.font16Medium.copyWith(color: const Color(0xFF252725)),
                //           ),
                //           Text(
                //             profile.data!.username,
                //             style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
                //           ),
                //           6.margin,
                //           if (profile.data!.location != null)
                //             Row(
                //               children: [
                //                 SvgPicture.asset(AppStrings.location),
                //                 4.margin,
                //                 Expanded(
                //                   child: Text(
                //                     profile.data!.location!,
                //                     style: TextStyles.font14.copyWith(
                //                       color: const Color(0xFF6D6F6B),
                //                     ),
                //                     overflow: TextOverflow.ellipsis,
                //                   ),
                //                 ),
                //               ],
                //             ),
                //         ],
                //       ),
                //       error: (msg) => const SizedBox.shrink(),
                //     );
                //   },
                // ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Full Name',
                      style: TextStyles.font16Medium.copyWith(color: const Color(0xFF252725)),
                    ),
                    Text(
                      'Username',
                      style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
                    ),
                    6.margin,

                    Row(
                      children: [
                        SvgPicture.asset(AppStrings.location),
                        4.margin,
                        Expanded(
                          child: Text(
                            'Location',
                            style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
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
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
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
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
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
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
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
                                onConfirmTap: () => context.read<LogoutCubit>().logout(),
                              );
                            }
                          : null,
                    ),
                  )
                  .toList(),
            ),
          ),
          const LogoutBlocListener(),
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
            decoration: BoxDecoration(color: Colors.grey, borderRadius: BorderRadius.circular(4)),
          ),
        ),
        const SizedBox(height: 8),
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: 100,
            height: 14,
            decoration: BoxDecoration(color: Colors.grey, borderRadius: BorderRadius.circular(4)),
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
