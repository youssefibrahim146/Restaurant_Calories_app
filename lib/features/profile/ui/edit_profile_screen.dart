import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart' show AppButton;
import 'package:restaurant_calorie/features/profile/ui/widget/profile_text_faild.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.editProfile2,
          style: TextStyles.font20SemiBold.copyWith(
            fontWeight: FontWeight.w600,
            color: const Color(0xFF101010),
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
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SvgPicture.asset(AppStrings.edit),
            ),
          ),
        ],

        toolbarHeight: 80,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/avatar.jpg'),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: InkWell(
                    child: CircleAvatar(
                      radius: 15,
                      child: SvgPicture.asset(AppStrings.edit2),
                    ),
                  ),
                ),
              ],
            ),

            30.margin,

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Name",
                  style: TextStyles.font16Medium.copyWith(
                    color: Color(0xFF3D3D3C),
                  ),
                ),
                6.margin,
                ProfileTextFaild(hintText: 'Enter your name'),
              ],
            ),
            16.margin,

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "User name",
                  style: TextStyles.font16Medium.copyWith(
                    color: Color(0xFF3D3D3C),
                  ),
                ),
                const SizedBox(height: 6),
                ProfileTextFaild(hintText: 'Enter your username'),
              ],
            ),
            16.margin,

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Location",
                  style: TextStyles.font16Medium.copyWith(
                    color: Color(0xFF3D3D3C),
                  ),
                ),
                6.margin,
                ProfileTextFaild(hintText: 'Enter your location'),
              ],
            ),

            180.margin,

            SizedBox(
              width: double.infinity,
              height: 42,
              child: AppButton(
                buttonText: AppStrings.saveChanges,

                buttonWidth: MediaQuery.of(context).size.width,
                onPressed: () {},
              ),
            ),
            20.margin,
          ],
        ),
      ),
    );
  }
}
