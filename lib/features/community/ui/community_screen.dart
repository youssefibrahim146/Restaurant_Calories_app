import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/friend_item_skeleton.dart';
import 'package:restaurant_calorie/features/add_new_friend/logic/all_users_cubit.dart';
import 'package:restaurant_calorie/features/add_new_friend/logic/all_users_state.dart';
import 'package:restaurant_calorie/features/chat/ui/chat_screen.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/conversations_state.dart';
import 'package:restaurant_calorie/features/community/logic/groups_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/groups_state.dart';
import 'package:restaurant_calorie/features/community/logic/stories_cubit.dart';
import 'package:restaurant_calorie/features/community/logic/stories_state.dart';
import 'package:restaurant_calorie/features/community/ui/widgets/chats_list_view.dart';
import 'package:restaurant_calorie/features/community/ui/widgets/friends_list_view.dart';
import 'package:restaurant_calorie/features/community/ui/widgets/story_item.dart';
import 'package:restaurant_calorie/features/community/ui/widgets/story_item_skeleton.dart';

import '../../../core/routing/routes.dart';
import 'widgets/chat_item_skeleton.dart';
import 'widgets/load_or_create_conversation_bloc_listener.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Tab> tabs = [
    Tab(text: AppStrings.all),
    Tab(text: AppStrings.groups),
    Tab(text: AppStrings.friends),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
    context.read<ConversationsCubit>().loadConversations();
    context.read<StoriesCubit>().loadStories();
    context.read<AllUsersCubit>().getAllUsers();
    context.read<GroupsCubit>().loadGroups();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 90),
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
                      itemCount: data.length + 1,
                      itemBuilder: (context, index) {
                        return StoryItem(
                          story: index == 0 ? null : data[index - 1],
                          addItem: index == 0,
                          onStoryTap: () {
                            context.pushNamed(Routes.storyScreen, arguments: data[index - 1]);
                          },
                        );
                      },
                      separatorBuilder: (context, index) => 8.margin,
                    ),
                  );
                },
                error: (message) => SizedBox(
                  height: 100,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 1,
                    itemBuilder: (context, index) {
                      return StoryItem(story: null, addItem: true, onStoryTap: () {});
                    },
                    separatorBuilder: (context, index) => 8.margin,
                  ),
                ),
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
                    return state.maybeWhen(
                      initial: () => SizedBox.shrink(),
                      loading: () => ListView.separated(
                        itemBuilder: (context, index) => ChatItemSkeleton(),
                        separatorBuilder: (context, index) => 4.margin,
                        itemCount: 5,
                      ),
                      loaded: (conversations) {
                        return ChatsListView(
                          tabType: TabType.all,
                          conversations: conversations,
                          type: ChatType.conversation,
                        );
                      },
                      error: (message) => SizedBox.shrink(),
                      orElse: () => SizedBox.shrink(),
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
                        return ChatsListView(
                          type: ChatType.group,
                          tabType: TabType.groups,
                          conversations: groups,
                          onAddPressed: () => context.pushNamed(Routes.createGroupScreen),
                        );
                      },
                      error: (message) => SizedBox.shrink(),
                    );
                  },
                ),
                BlocBuilder<AllUsersCubit, AllUsersState>(
                  builder: (context, state) {
                    return state.when(
                      initial: () => SizedBox.shrink(),
                      loading: () => ListView.separated(
                        itemBuilder: (context, index) => FriendItemSkeleton(),
                        separatorBuilder: (context, index) => 4.margin,
                        itemCount: 5,
                      ),
                      success: (friends) {
                        return FriendsListView(tabType: TabType.all, friends: friends);
                      },
                      error: (message) => SizedBox.shrink(),
                    );
                  },
                ),
              ],
            ),
          ),
          LoadOrCreateConversationBlocListener(
            onReturnToAll: () {
              context.pop();
              _tabController.animateTo(0);
            },
          ),
        ],
      ),
    );
  }
}
