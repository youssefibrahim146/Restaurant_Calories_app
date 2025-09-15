import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';

import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/create_group_new_frinds/ui/widgets/app_bar_config.dart';

class FriendScreen extends StatefulWidget {
  final String title;
  final String buttonText;
  final bool showGroupName;
  final bool isGroupMode;
  final AppBarConfig appBarConfig;
  const FriendScreen({
    super.key,
    required this.title,
    required this.buttonText,
    required this.appBarConfig,
    this.showGroupName = false,
    this.isGroupMode = false,
  });

  @override
  State<FriendScreen> createState() => _FriendScreenState();
}

class _FriendScreenState extends State<FriendScreen> {
  final List<String> friends = List.generate(8, (i) => "Laila Ahmed");
  final Set<int> selected = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: widget.appBarConfig.title,
        actionIcon: widget.appBarConfig.actionIcon,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(
                      'https://i.pravatar.cc/150?img=5',
                    ),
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
                      child: SvgPicture.asset(
                        AppStrings.editPen,
                        color: Color(0xFF378237),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            16.margin,
            if (widget.showGroupName) ...[
              16.margin,
              Padding(
                padding: EdgeInsets.only(left: 16.0),
                child: Text(
                  "Group name",
                  style: TextStyles.font16Medium.copyWith(
                    color: Color(0xFF3D3D3C),
                  ),
                ),
              ),
              6.margin,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: AppTextFormField(
                  hintText: AppStrings.pizzaLover,

                  filled: false,
                  borderRadius: 8,
                  hintTextColor: const Color(0xFFAFB2AE),
                  borderColor: const Color(0xFFE7E7E6),
                  keyboardType: TextInputType.text,
                ),
              ),
            ],

            24.margin,
            SizedBox(
              height: 40,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: AppTextFormField(
                  iconWidget: Icon(
                    Icons.search,
                    color: const Color(0xFFAFB2AE),
                  ),
                  hintText: AppStrings.search,
                  filled: false,
                  borderRadius: 8,
                  hintTextColor: const Color(0xFFAFB2AE),
                  borderColor: const Color(0xFFE7E7E6),
                  keyboardType: TextInputType.text,
                ),
              ),
            ),
            8.margin,

            Expanded(
              child: ListView.builder(
                itemCount: friends.length,
                itemBuilder: (context, index) {
                  final name = friends[index];
                  final isSelected = selected.contains(index);

                  return ListTile(
                    leading: CircleAvatar(
                      radius: 18,
                      backgroundImage: NetworkImage(
                        "https://i.pravatar.cc/150?img=5",
                      ),
                    ),
                    title: Text(
                      name,
                      style: TextStyles.font12Medium.copyWith(
                        color: Color(0xFF252725),
                      ),
                    ),
                    subtitle: Text(
                      "LailaAhmed88A",
                      style: TextStyles.font10.copyWith(
                        color: Color(0xFF6D6F6B),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    trailing: InkWell(
                      child: SvgPicture.asset(
                        isSelected
                            ? AppStrings.tickSquareIcon
                            : AppStrings.addFriendIcon,
                      ),
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            selected.remove(index);
                          } else {
                            selected.add(index);
                          }
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: AppButton(
                buttonWidth: MediaQuery.of(context).size.width,
                onPressed: () {},
                buttonText: widget.buttonText,
              ),
            ),
            8.margin,
          ],
        ),
      ),
    );
  }
}
