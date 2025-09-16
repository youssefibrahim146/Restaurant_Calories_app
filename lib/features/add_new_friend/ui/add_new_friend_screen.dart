import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_form_field.dart';
import '../../../core/widgets/friend_item.dart';
import '../../../mock_data/friend.dart';

class AddNewFriendScreen extends StatelessWidget {
  const AddNewFriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: 'Add New Friend',
        actionIcon: SvgPicture.asset(AppStrings.profileAddFilledIcon),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AppTextFormField(
              iconWidget: Icon(Icons.search, color: const Color(0xFFAFB2AE)),
              hintText: AppStrings.searchHere,
              borderRadius: 8,
              hintTextColor: const Color(0xFFAFB2AE),
              borderColor: const Color(0xFFE7E7E6),
              keyboardType: TextInputType.text,
            ),
            24.margin,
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
              buttonText: "Add Friend",
              buttonWidth: MediaQuery.of(context).size.width,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
