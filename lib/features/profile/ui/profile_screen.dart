import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/wishlist/logic/wishlist_cubit.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/features/profile/data/models/profile_item_model.dart';
import 'package:restaurant_calorie/features/profile/logic/delete_user_cubit.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/logout_bloc_listener.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/profile_item_widget.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/shared/profile/logic/profile_cubit.dart';
import '../../../core/shared/profile/logic/profile_state.dart';
import '../logic/logout_cubit.dart';
import 'widget/delete_user_bloc_listener.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().getProfile();
    context.read<WishlistCubit>().getWishlist();
  }

  @override
  Widget build(BuildContext context) {

    final ordersList = ordersDetails;
    final actionsList = userActions;

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(color: Color(0xFFCAE9C9), shape: BoxShape.circle),
                  child: Icon(Icons.person_outline, color: ColorsManager.primary),
                ),
                12.margin,
                Flexible(
                  child: BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      return state.when(
                        initial: () => const SizedBox.shrink(),
                        loading: () => _buildProfileShimmer(),
                        loaded: (profile) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              profile.data!.user.fullName,
                              style: TextStyles.font16SemiBold.copyWith(
                                color: const Color(0xFF252725),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '@${profile.data!.username}',
                              style: TextStyles.font14.copyWith(color: const Color(0xC4378237)),
                              overflow: TextOverflow.ellipsis,
                            ),
                            6.margin,
                            if (profile.data!.address != null)
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(
                                    AppAssets.location,
                                    matchTextDirection: true,
                                    colorFilter: ColorFilter.mode(
                                      ColorsManager.primary,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  4.margin,
                                  Flexible(
                                    child: Text(
                                      profile.data!.address!,
                                      style: TextStyles.font12.copyWith(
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
          ),
          16.margin,
          _buildDivider(),
          24.margin,
          Text(
            AppStrings.ordersDetails,
            style: TextStyles.font18SemiBold.copyWith(color: ColorsManager.primary),
          ),
          8.margin,
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  offset: const Offset(0, 0),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 15),
              child: Column(
                children: ordersList
                    .map(
                      (item) => ProfileItemWidget(
                        icon: item.icon,
                        title: item.title,
                        type: item.type,
                        onTap: item.route != null ? () => context.pushNamed(item.route!) : null,
                        last: ordersList.indexOf(item) == ordersList.length - 1,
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
          40.margin,
          Text(
            AppStrings.setting,
            style: TextStyles.font18SemiBold.copyWith(color: ColorsManager.primary),
          ),
          8.margin,
          Container(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 15),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  offset: const Offset(0, 0),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Column(
              children: actionsList
                  .map(
                    (item) => ProfileItemWidget(
                      icon: item.icon,
                      title: item.title,
                      type: item.type,
                      last: actionsList.indexOf(item) == actionsList.length - 1,
                      onTap: item.route != null
                          ? () => context.pushNamed(item.route!)
                          : item.title == AppStrings.deleteAccount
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
                                confirmButtonTextStyle: TextStyles.font16Medium.copyWith(
                                  color: Colors.white,
                                ),
                                confirmText: AppStrings.delete,
                                // onConfirmTap: () => context.read<DeleteUserCubit>().deleteUser(),
                                onConfirmTap: () {},
                              );
                            }
                          : item.title == AppStrings.logout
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
                                confirmButtonTextStyle: TextStyles.font16Medium.copyWith(
                                  color: Colors.white,
                                ),
                                confirmText: AppStrings.logout,
                                onConfirmTap: () => context.read<LogoutCubit>().logout(),
                              );
                            }
                          : item.title == AppStrings.language
                          ? () {}
                          : null,
                    ),
                  )
                  .toList(),
            ),
          ),
          40.margin,
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 32),
            child: AppButton(
              buttonText: AppStrings.logout,
              onPressed: () {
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
                  confirmButtonTextStyle: TextStyles.font16Medium.copyWith(color: Colors.white),
                  confirmText: AppStrings.logout,
                  onConfirmTap: () => context.read<LogoutCubit>().logout(),
                );
              },
              buttonWidth: MediaQuery.of(context).size.width,
              buttonHeight: 50,
              borderRadius: 15,
              borderColor: Colors.red,
              backgroundColor: Colors.white,
              textStyle: TextStyles.font18Medium.copyWith(color: Colors.red),
              borderWidth: 3,
            ),
          ),
          const LogoutBlocListener(),
          const DeleteUserBlocListener(),
        ],
      ),
    );
  }

  Padding _buildDivider() {
    return const Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 40),
      child: Divider(color: Color(0x6E378237), thickness: 0.6, height: 16),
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
