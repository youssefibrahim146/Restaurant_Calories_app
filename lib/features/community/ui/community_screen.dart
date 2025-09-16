import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/features/community/ui/widgets/chats_list_view.dart';
import 'package:restaurant_calorie/features/community/ui/widgets/story_item.dart';
import 'package:restaurant_calorie/mock_data/friend.dart';

import '../../../core/routing/routes.dart';
import '../../../mock_data/story.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Tab> tabs = const [
    Tab(text: 'All'),
    Tab(text: 'Groups'),
    Tab(text: 'Friends'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 90),
      child: Column(
        children: [
          SizedBox(
            height: 40,
            child: AppTextFormField(
              iconWidget: Icon(Icons.search, color: const Color(0xFFAFB2AE)),
              hintText: AppStrings.search,
              filled: false,
              borderRadius: 8,
              hintTextColor: const Color(0xFFAFB2AE),
              borderColor: const Color(0xFFE7E7E6),
              keyboardType: TextInputType.text,
            ),
          ),
          12.margin,
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: stories.length + 1,
              itemBuilder: (context, index) {
                return StoryItem(
                  story: index == 0 ? null : stories[index - 1],
                  addItem: index == 0,
                  onStoryTap: () {
                    context.pushNamed(
                      Routes.storyScreen,
                      arguments: stories[index - 1],
                    );
                  },
                );
              },
              separatorBuilder: (context, index) => 8.margin,
            ),
          ),
          TabBar(
            controller: _tabController,
            tabs: tabs,
            labelColor: const Color(0xFF252725),
            labelStyle: TextStyles.font16Medium,
            unselectedLabelColor: const Color(0xFFAFB2AE),
            unselectedLabelStyle: TextStyles.font16Medium,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorColor: const Color(0xFF252725),
          ),
          8.margin,
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                ChatsListView(tabType: TabType.all),
                ChatsListView(
                  tabType: TabType.friends,
                  onAddPressed: () {
                    Navigator.pushNamed(
                      context,
                      Routes.friendScreen,
                      arguments: friendsData[0],
                    );
                  },
                ),
                ChatsListView(
                  tabType: TabType.groups,
                  onAddPressed: () {
                    Navigator.pushNamed(
                      context,
                      Routes.friendScreen,
                      arguments: friendsData[1],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
