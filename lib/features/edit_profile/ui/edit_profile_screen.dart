import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/edit_profile/logic/edit_profile_cubit.dart';
import 'package:restaurant_calorie/features/edit_profile/ui/widgets/edit_profile_bloc_listener.dart';

import '../../../core/shared/profile/logic/profile_cubit.dart';
import '../../../core/widgets/text_form_field_with_label.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.editProfile,
        actionIcon: SvgPicture.asset(AppAssets.editFilled, width: 24, height: 24, matchTextDirection: true,),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsetsDirectional.all(16),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight - 60),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          padding: EdgeInsetsDirectional.all(2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFCAE9C9),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.person_outline, color: ColorsManager.primary),
                        ),
                        // PositionedDirectional(
                        //   bottom: 2,
                        //   end: 2,
                        //   child: Container(
                        //     width: 24,
                        //     height: 24,
                        //     padding: EdgeInsetsDirectional.all(2),
                        //     decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        //     child: SvgPicture.asset(AppAssets.editPen, matchTextDirection: true,),
                        //   ),
                        // ),
                      ],
                    ),
                    16.margin,
                    Form(
                      key: context.read<EditProfileCubit>().formKey,
                      child: Column(
                        children: [
                          TextFormFieldWithLabel(
                            label: AppStrings.name,
                            controller: context.read<EditProfileCubit>().nameController,
                            initialValue:
                                context.read<ProfileCubit>().profile?.data?.user.fullName ?? '',
                          ),
                          12.margin,
                          TextFormFieldWithLabel(
                            label: AppStrings.userName,
                            controller: context.read<EditProfileCubit>().usernameController,
                            initialValue:
                                context.read<ProfileCubit>().profile?.data?.username ?? '',
                          ),
                          12.margin,
                          // TextFormFieldWithLabel(
                          //   label: "Location",
                          //   initialValue: context.read<ProfileCubit>().profile?.data?.address ?? '',
                          // ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    AppButton(
                      buttonText: AppStrings.saveChanges,
                      buttonWidth: MediaQuery.of(context).size.width,
                      onPressed: () {
                        context.read<EditProfileCubit>().validateThenUpdate();
                      },
                      icon: SvgPicture.asset(AppAssets.arrowRight, matchTextDirection: true,),
                    ),
                    EditProfileBlocListener(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
