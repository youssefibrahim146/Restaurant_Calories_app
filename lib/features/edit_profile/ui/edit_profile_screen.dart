import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/edit_profile/logic/edit_profile_cubit.dart';
import 'package:restaurant_calorie/features/edit_profile/ui/widgets/edit_profile_bloc_listener.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.editProfile,
        actionIcon: SvgPicture.asset(
          AppStrings.editFilled,
          width: 24,
          height: 24,
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 60,
              ),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage('assets/avatar.jpg'),
                        ),
                        Positioned(
                          bottom: 5,
                          right: 5,
                          child: Container(
                            width: 24,
                            height: 24,
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(AppStrings.editPen),
                          ),
                        ),
                      ],
                    ),
                    16.margin,
                    // TODO: change later
                    Form(
                      key: context.read<EditProfileCubit>().formKey,
                      child: Column(
                        children: [
                          _buildTextFormFieldWithLabel(
                            "Name",
                            context.read<EditProfileCubit>().nameController,
                            '',
                            // context.read<ProfileCubit>().profile!.data!.user.fullName,
                          ),
                          12.margin,
                          _buildTextFormFieldWithLabel(
                            "User name",
                            context.read<EditProfileCubit>().usernameController,
                            '',
                            // context.read<ProfileCubit>().profile!.data!.username,
                          ),
                          12.margin,
                          _buildTextFormFieldWithLabel(
                            "Location",
                            context.read<EditProfileCubit>().locationController,
                            '',
                            // context.read<ProfileCubit>().profile!.data!.location ?? '',
                          ),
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
                      icon: SvgPicture.asset(AppStrings.arrowRight),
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

  Widget _buildTextFormFieldWithLabel(
    String label,
    TextEditingController controller,
    String initialValue,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyles.font16Medium.copyWith(color: Color(0xFF3D3D3C)),
        ),
        4.margin,
        SizedBox(
          height: 40,
          child: AppTextFormField(
            initialValue: initialValue,
            controller: controller,
            filled: false,
            borderRadius: 4,
            borderColor: const Color(0xFFAFB2AE),
            validator: (value) {
              if (value!.isEmpty) {
                return 'Please enter a valid value';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
