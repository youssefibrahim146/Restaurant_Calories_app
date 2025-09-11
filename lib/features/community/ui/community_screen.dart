import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  String selectedCategory = "All";

  final chats = [
    {
      "name": "Manar Rabie",
      "message": "I’ll try it.",
      "time": "05:34 PM",
      "status": "Unread",
      "members": "",
    },
    {
      "name": "Fitness Friends",
      "message": "Ali: I’ll try it.",
      "time": "05:34 PM",
      "status": "",
      "members": "4 Member",
    },
    {
      "name": "Laila Ahmed",
      "message": "I’ll try it.",
      "time": "05:34 PM",
      "status": "",
      "members": "4 Member",
    },
    {
      "name": "Pizza Lovers",
      "message": "Ali: I’ll try it.",
      "time": "05:34 PM",
      "status": "",
      "members": "4 Member",
    },
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> filteredChats = chats;
    if (selectedCategory == "Groups") {
      filteredChats = chats
          .where((chat) => chat["members"]!.isNotEmpty)
          .toList();
    } else if (selectedCategory == "Friends") {
      filteredChats = chats.where((chat) => chat["members"]!.isEmpty).toList();
    }

    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.community,
        actionIcon: SvgPicture.asset(
          AppStrings.peopleCommunity,
          height: 24,
          width: 24,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
            child: Column(
              children: [
                AppTextFormField(
                  prefixIcon: AppStrings.searchIcons,
                  hintText: AppStrings.search,
                  hintStyle: TextStyles.font12.copyWith(
                    color: const Color(0xFFAFB2AE),
                    fontWeight: FontWeight.w400,
                  ),
                  filled: false,
                  borderRadius: 8,
                  borderColor: const Color(0xFFE7E7E6),
                ),
                12.margin,

                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Column(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: const BoxDecoration(
                                color: Color(0xFF234424),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: SvgPicture.asset(AppStrings.plus),
                              ),
                            ),
                            5.margin,
                            Text(
                              "Add story",
                              style: TextStyles.font12.copyWith(
                                color: const Color(0xFF252725),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      storyItem("Manar", "assets/avatar.jpg"),
                      storyItem("Ahmed", "assets/avatar.jpg"),
                      storyItem("Ali", "assets/avatar.jpg"),
                      storyItem("Youssef", "assets/avatar.jpg"),
                      storyItem("Ibrahim", "assets/avatar.jpg"),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      TextButton(
                        onPressed: () =>
                            setState(() => selectedCategory = "All"),
                        child: Text(
                          AppStrings.all,
                          style: TextStyles.font16Medium.copyWith(
                            color: selectedCategory == "All"
                                ? const Color(0xFF252725)
                                : const Color(0xFFAFB2AE),
                          ),
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () =>
                            setState(() => selectedCategory = "Groups"),
                        child: Text(
                          AppStrings.groups,
                          style: TextStyles.font16Medium.copyWith(
                            color: selectedCategory == "Groups"
                                ? const Color(0xFF252725)
                                : const Color(0xFFAFB2AE),
                          ),
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () =>
                            setState(() => selectedCategory = "Friends"),
                        child: Text(
                          AppStrings.friends,
                          style: TextStyles.font16Medium.copyWith(
                            color: selectedCategory == "Friends"
                                ? const Color(0xFF252725)
                                : const Color(0xFFAFB2AE),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filteredChats.length,
              itemBuilder: (context, index) {
                final chat = filteredChats[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF9ED79E),
                    child: Text(chat["name"]![0]),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        chat["name"]!,
                        style: TextStyles.font12.copyWith(
                          color: const Color(0xFF252725),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      if (chat["members"]!.isNotEmpty)
                        Text(
                          chat["members"]!,
                          style: TextStyles.font10regular.copyWith(
                            color: const Color(0xFF499F48),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      if (chat["status"]!.isNotEmpty)
                        Text(
                          chat["status"]!,
                          style: TextStyles.font10regular.copyWith(
                            color: const Color(0xFFFF4141),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                    ],
                  ),
                  subtitle: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        chat["message"]!,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyles.font10regular.copyWith(
                          color: const Color(0xFF6D6F6B),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        chat["time"]!,
                        style: TextStyles.font10regular.copyWith(
                          color: const Color(0xFF6D6F6B),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton:
          (selectedCategory == "Groups" || selectedCategory == "Friends")
          ? FloatingActionButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              backgroundColor: Color(0xFF234424),
              onPressed: () {},
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SvgPicture.asset(AppStrings.plus),
              ),
            )
          : null,
    );
  }
}

Widget storyItem(String name, String imageUrl) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 5),
    child: Column(
      children: [
        CircleAvatar(radius: 30, backgroundImage: AssetImage(imageUrl)),
        5.margin,
        Text(
          name,
          style: TextStyles.font12.copyWith(
            color: const Color(0xFF252725),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    ),
  );
}
