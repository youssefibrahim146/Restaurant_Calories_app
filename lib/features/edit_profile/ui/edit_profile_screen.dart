import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.editProfile,
        actionIcon: SvgPicture.asset(AppStrings.editFilled, width: 24, height: 24),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight - 60),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(radius: 50, backgroundImage: AssetImage('assets/avatar.jpg')),
                        Positioned(
                          bottom: 5,
                          right: 5,
                          child: Container(
                            width: 24,
                            height: 24,
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                            child: SvgPicture.asset(AppStrings.editPen),
                          ),
                        ),
                      ],
                    ),
                    16.margin,
                    _buildTextFormFieldWithLabel("Name"),
                    12.margin,
                    _buildTextFormFieldWithLabel("User name"),
                    12.margin,
                    _buildTextFormFieldWithLabel("Location"),
                    const Spacer(),
                    AppButton(
                      buttonText: AppStrings.saveChanges,
                      buttonWidth: MediaQuery.of(context).size.width,
                      onPressed: () {},
                      icon: SvgPicture.asset(AppStrings.arrowRight),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextFormFieldWithLabel(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyles.font16Medium.copyWith(color: Color(0xFF3D3D3C))),
        4.margin,
        SizedBox(
          height: 40,
          child: AppTextFormField(
            filled: false,
            borderRadius: 4,
            borderColor: const Color(0xFFAFB2AE),
          ),
        ),
      ],
    );
  }
}
