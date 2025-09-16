import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_form_field.dart';
import '../../../core/widgets/friend_item.dart';
import '../../../core/widgets/text_form_field_with_label.dart';
import '../../../mock_data/friend.dart';

class CreateGroupScreen extends StatelessWidget {
  const CreateGroupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: "Create Group",
        actionIcon: SvgPicture.asset(AppStrings.addSquareIcon),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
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
                    child: SvgPicture.asset(
                      AppStrings.editPen,
                      colorFilter: ColorFilter.mode(ColorsManager.primary, BlendMode.srcIn),
                    ),
                  ),
                ),
              ],
            ),
            12.margin,
            TextFormFieldWithLabel(label: "Group Name"),
            24.margin,
            AppTextFormField(
              iconWidget: Icon(Icons.search, color: const Color(0xFFAFB2AE)),
              hintText: AppStrings.searchHere,
              borderRadius: 8,
              hintTextColor: const Color(0xFFAFB2AE),
              borderColor: const Color(0xFFE7E7E6),
              keyboardType: TextInputType.text,
            ),
            16.margin,
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.3,
              ),
              child: ListView.separated(
                itemCount: friends.length,
                shrinkWrap: true,
                itemBuilder: (context, index) => FriendItem(friend: friends[index]),
                separatorBuilder: (context, index) => 2.margin,
              ),
            ),
            60.margin,
            AppButton(
              buttonText: "Create Group",
              buttonWidth: MediaQuery.of(context).size.width,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
