import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_state.dart';
import 'package:restaurant_calorie/features/community/logic/groups_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/groups_state.dart';
import 'package:restaurant_calorie/features/community/logic/stories_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/stories_state.dart';
import 'package:restaurant_calorie/features/community/ui/widgets/chats_list_view.dart';
import 'package:restaurant_calorie/features/community/ui/widgets/story_item.dart';
import 'package:restaurant_calorie/features/community/ui/widgets/story_item_skeleton.dart';

import '../../../core/routing/routes.dart';
import 'widgets/chat_item_skeleton.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Tab> tabs = const [Tab(text: 'All'), Tab(text: 'Groups'), Tab(text: 'Friends')];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
    context.read<ConversationsCubit>().loadConversations();
    context.read<GroupsCubit>().loadGroups();
    context.read<StoriesCubit>().loadStories();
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
          // SizedBox(
          //   height: 40,
          //   child: AppTextFormField(
          //     iconWidget: Icon(Icons.search, color: const Color(0xFFAFB2AE)),
          //     hintText: AppStrings.search,
          //     filled: false,
          //     borderRadius: 8,
          //     hintTextColor: const Color(0xFFAFB2AE),
          //     borderColor: const Color(0xFFE7E7E6),
          //     keyboardType: TextInputType.text,
          //   ),
          // ),
          // 12.margin,
          BlocBuilder<StoriesCubit, StoriesState>(
            builder: (context, state) {
              return state.when(
                initial: () => SizedBox.shrink(),
                loading: () {
                  return SizedBox(
                    height: 100,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return StoryItemSkeleton();
                      },
                      separatorBuilder: (context, index) => 8.margin,
                    ),
                  );
                },
                success: (data) {
                  return SizedBox(
                    height: 100,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: data.userStories!.length + 1,
                      itemBuilder: (context, index) {
                        return StoryItem(
                          story: index == 0 ? null : data.userStories![index - 1],
                          addItem: index == 0,
                          onStoryTap: () {
                            context.pushNamed(Routes.storyScreen, arguments: data.userStories![index - 1]);
                          },
                        );
                      },
                      separatorBuilder: (context, index) => 8.margin,
                    ),
                  );
                },
                error: (message) => SizedBox.shrink(),
              );
            },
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
                BlocBuilder<ConversationsCubit, ConversationsState>(
                  builder: (context, state) {
                    return state.when(
                      initial: () => SizedBox.shrink(),
                      loading: () => ListView.separated(
                        itemBuilder: (context, index) => ChatItemSkeleton(),
                        separatorBuilder: (context, index) => 4.margin,
                        itemCount: 5,
                      ),
                      loaded: (conversations) {
                        return ChatsListView(tabType: TabType.all, conversations: conversations);
                      },
                      error: (message) => SizedBox.shrink(),
                    );
                  },
                ),
                BlocBuilder<GroupsCubit, GroupsState>(
                  builder: (context, state) {
                    return state.when(
                      initial: () => SizedBox.shrink(),
                      loading: () => ListView.separated(
                        itemBuilder: (context, index) => ChatItemSkeleton(),
                        separatorBuilder: (context, index) => 4.margin,
                        itemCount: 5,
                      ),
                      success: (groups) {
                        return ChatsListView(tabType: TabType.groups, conversations: groups);
                      },
                      error: (message) => SizedBox.shrink(),
                    );
                  },
                ),
                ChatsListView(
                  tabType: TabType.friends,
                  onAddPressed: () => context.pushNamed(Routes.addNewFriendScreen),
                  conversations: [],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
