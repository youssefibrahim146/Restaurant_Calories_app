import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/profile/logic/profile_cubit.dart';
import 'package:restaurant_calorie/core/shared/profile/logic/profile_state.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/profile/logic/delete_user_cubit.dart';

class DeleteAccountScreen extends StatelessWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deleteUserCubit = context.read<DeleteUserCubit>();
    deleteUserCubit.init();
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.deleteAccount,
        actionIcon: SvgPicture.asset(AppAssets.shieldXIcon, matchTextDirection: true),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            40.margin,
            Text(
              AppStrings.yourAccount,
              style: TextStyles.font18Medium.copyWith(color: const Color(0xFF252725)),
            ),
            4.margin,
            Container(
              height: 40,
              width: double.infinity,
              alignment: Alignment.center,
              padding: const EdgeInsetsDirectional.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFD9D9D9),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0xFFE7E7E6)),
              ),
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    loaded: (profile) {
                      return Text(
                        profile.data!.user.email ?? '',
                        style: TextStyles.font12.copyWith(color: ColorsManager.primary),
                      );
                    },
                    orElse: () => SizedBox.shrink(),
                  );
                },
              ),
            ),
            35.margin,
            Text(
              AppStrings.confirmation,
              style: TextStyles.font18Medium.copyWith(color: const Color(0xFF252725)),
            ),
            4.margin,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: AppTextFormField(
                controller: deleteUserCubit.confirmationController,
                filled: false,
                borderRadius: 4,
                borderColor: const Color(0xFFE7E7E6),
              ),
            ),
            4.margin,
            Align(
              alignment: AlignmentGeometry.center,
              child: Text(
                AppStrings.confirmDeleteAccount,
                style: TextStyles.font12.copyWith(color: Colors.red),
              ),
            ),
            32.margin,
            ValueListenableBuilder<bool>(
              valueListenable: deleteUserCubit.isConfirmed,
              builder: (context, isConfirmed, _) {
                return AppButton(
                  buttonWidth: MediaQuery.of(context).size.width,
                  buttonText: AppStrings.removeAccount,
                  backgroundColor: isConfirmed ? const Color(0xFFDD0000) : const Color(0xFF6D6F6B),
                  borderRadius: 8,
                  onPressed: isConfirmed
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
                            onConfirmTap: () => deleteUserCubit.deleteUser(),
                          );
                        }
                      : () {},
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
