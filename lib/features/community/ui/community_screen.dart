import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/di/dependency_injection.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/friend_item_skeleton.dart';
import 'package:restaurant_calorie/features/add_new_friend/logic/all_users_cubit.dart';
import 'package:restaurant_calorie/features/add_new_friend/ui/add_new_friend_screen.dart';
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
import 'package:restaurant_calorie/features/create_group/logic/my_friends_cubit.dart';
import 'package:restaurant_calorie/features/create_group/logic/my_friends_state.dart';
import 'package:restaurant_calorie/rc_app.dart';

import '../../../core/routing/routes.dart';
import 'widgets/chat_item_skeleton.dart';
import 'widgets/load_or_create_conversation_bloc_listener.dart';

// class CommunityScreen extends StatefulWidget {
//   const CommunityScreen({super.key});
//
//   @override
//   State<CommunityScreen> createState() => _CommunityScreenState();
// }
//
// class _CommunityScreenState extends State<CommunityScreen>
//     with SingleTickerProviderStateMixin, RouteAware {
//   late TabController _tabController;
//
//   final List<Tab> tabs = [
//     Tab(text: AppStrings.all),
//     // Tab(text: AppStrings.groups),
//     Tab(text: AppStrings.friends),
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: tabs.length, vsync: this);
//     context.read<ConversationsCubit>().loadConversations();
//     context.read<StoriesCubit>().loadStories();
//     context.read<MyFriendsCubit>().getMyFriends();
//     // context.read<GroupsCubit>().loadGroups();
//   }
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
//   }
//
//   @override
//   void dispose() {
//     routeObserver.unsubscribe(this);
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   void didPopNext() {
//     // _tabController.animateTo(0);
//   }
//
//   Future<void> _refreshAllData() async {
//     await Future.wait([
//       context.read<ConversationsCubit>().refreshConversations(),
//       context.read<StoriesCubit>().refreshStories(),
//       context.read<MyFriendsCubit>().refreshMyFriends(),
//     ]);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // onRefresh: () async {
//     //   context.read<ConversationsCubit>().refreshConversations();
//     //   context.read<StoriesCubit>().refreshStories();
//     //   context.read<MyFriendsCubit>().refreshMyFriends();
//     // },
//     return Padding(
//       padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 90),
//       child: Column(
//         children: [
//           // SizedBox(
//           //   height: 40,
//           //   child: AppTextFormField(
//           //     iconWidget: Icon(Icons.search, color: const Color(0xFFAFB2AE)),
//           //     hintText: AppStrings.search,
//           //     filled: false,
//           //     borderRadius: 8,
//           //     hintTextColor: const Color(0xFFAFB2AE),
//           //     borderColor: const Color(0xFFE7E7E6),
//           //     keyboardType: TextInputType.text,
//           //   ),
//           // ),
//           // 12.margin,
//           BlocBuilder<StoriesCubit, StoriesState>(
//             builder: (context, state) {
//               return state.when(
//                 initial: () => SizedBox.shrink(),
//                 loading: () {
//                   return SizedBox(
//                     height: 100,
//                     child: ListView.separated(
//                       scrollDirection: Axis.horizontal,
//                       itemCount: 5,
//                       itemBuilder: (context, index) {
//                         return StoryItemSkeleton();
//                       },
//                       separatorBuilder: (context, index) => 8.margin,
//                     ),
//                   );
//                 },
//                 success: (data) {
//                   return SizedBox(
//                     height: 100,
//                     child: ListView.separated(
//                       scrollDirection: Axis.horizontal,
//                       itemCount: data.length + 1,
//                       itemBuilder: (context, index) {
//                         return StoryItem(
//                           story: index == 0 ? null : data[index - 1],
//                           addItem: index == 0,
//                           onStoryTap: () {
//                             context.pushNamed(Routes.storyScreen, arguments: data[index - 1]);
//                           },
//                         );
//                       },
//                       separatorBuilder: (context, index) => 8.margin,
//                     ),
//                   );
//                 },
//                 error: (message) => SizedBox(
//                   height: 100,
//                   child: ListView.separated(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: 1,
//                     itemBuilder: (context, index) {
//                       return StoryItem(story: null, addItem: true, onStoryTap: () {});
//                     },
//                     separatorBuilder: (context, index) => 8.margin,
//                   ),
//                 ),
//               );
//             },
//           ),
//           TabBar(
//             controller: _tabController,
//             tabs: tabs,
//             labelColor: const Color(0xFF252725),
//             labelStyle: TextStyles.font16Medium,
//             unselectedLabelColor: const Color(0xFFAFB2AE),
//             unselectedLabelStyle: TextStyles.font16Medium,
//             indicatorSize: TabBarIndicatorSize.tab,
//             indicatorColor: const Color(0xFF252725),
//           ),
//           8.margin,
//           Expanded(
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 BlocBuilder<ConversationsCubit, ConversationsState>(
//                   builder: (context, state) {
//                     return RefreshIndicator(
//                       color: ColorsManager.primary,
//                       onRefresh: () async {
//                         context.read<ConversationsCubit>().refreshConversations();
//                         // context.read<StoriesCubit>().refreshStories();
//                         // context.read<MyFriendsCubit>().refreshMyFriends();
//                       },
//                       child: state.maybeWhen(
//                         initial: () => SizedBox.shrink(),
//                         loading: () => ListView.separated(
//                           itemBuilder: (context, index) => ChatItemSkeleton(),
//                           separatorBuilder: (context, index) => 4.margin,
//                           itemCount: 5,
//                         ),
//                         loaded: (conversations) {
//                           if (conversations.isEmpty) {
//                             return Center(child: Text(AppStrings.noConversations));
//                           }
//                           return ChatsListView(
//                             tabType: TabType.friends,
//                             conversations: conversations,
//                             type: ChatType.conversation,
//                             onAddPressed: () {
//                               Navigator.of(context).push(
//                                 MaterialPageRoute(
//                                   builder: (_) => MultiBlocProvider(
//                                     providers: [
//                                       BlocProvider.value(value: context.read<AllUsersCubit>()),
//                                       BlocProvider.value(value: context.read<MyFriendsCubit>()),
//                                     ],
//                                     child: AddNewFriendScreen(),
//                                   ),
//                                 ),
//                               );
//                             },
//                           );
//                         },
//                         error: (message) => SizedBox.shrink(),
//                         orElse: () => SizedBox.shrink(),
//                       ),
//                     );
//                   },
//                 ),
//                 // BlocBuilder<GroupsCubit, GroupsState>(
//                 //   builder: (context, state) {
//                 //     return state.when(
//                 //       initial: () => SizedBox.shrink(),
//                 //       loading: () => ListView.separated(
//                 //         itemBuilder: (context, index) => ChatItemSkeleton(),
//                 //         separatorBuilder: (context, index) => 4.margin,
//                 //         itemCount: 5,
//                 //       ),
//                 //       success: (groups) {
//                 //         return ChatsListView(
//                 //           type: ChatType.group,
//                 //           tabType: TabType.groups,
//                 //           conversations: groups,
//                 //           onAddPressed: () => context.pushNamed(Routes.createGroupScreen),
//                 //         );
//                 //       },
//                 //       error: (message) => SizedBox.shrink(),
//                 //     );
//                 //   },
//                 // ),
//                 BlocBuilder<MyFriendsCubit, MyFriendsState>(
//                   builder: (context, state) {
//                     return RefreshIndicator(
//                       color: ColorsManager.primary,
//                       onRefresh: () async {
//                         // context.read<ConversationsCubit>().refreshConversations();
//                         // context.read<StoriesCubit>().refreshStories();
//                         context.read<MyFriendsCubit>().refreshMyFriends();
//                       },
//                       child: state.when(
//                         initial: () => SizedBox.shrink(),
//                         loading: () => ListView.separated(
//                           itemBuilder: (context, index) => FriendItemSkeleton(),
//                           separatorBuilder: (context, index) => 4.margin,
//                           itemCount: 5,
//                         ),
//                         success: (friends) {
//                           if (friends.isEmpty) {
//                             return Center(child: Text(AppStrings.noFriends));
//                           }
//                           return FriendsListView(
//                             tabType: TabType.friends,
//                             friends: friends,
//                             onAddPressed: () {
//                               Navigator.of(context).push(
//                                 MaterialPageRoute(
//                                   builder: (_) => MultiBlocProvider(
//                                     providers: [
//                                       BlocProvider.value(value: context.read<AllUsersCubit>()),
//                                       BlocProvider.value(value: context.read<MyFriendsCubit>()),
//                                     ],
//                                     child: AddNewFriendScreen(),
//                                   ),
//                                 ),
//                               );
//                             },
//                           );
//                         },
//                         error: (message) => SizedBox.shrink(),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//           LoadOrCreateConversationBlocListener(
//             onReturnToAll: () {
//               context.pop();
//               _tabController.animateTo(0);
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen>
    with SingleTickerProviderStateMixin, RouteAware {
  late TabController _tabController;

  final List<Tab> tabs = [
    Tab(text: AppStrings.all),
    Tab(text: AppStrings.friends),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
    context.read<ConversationsCubit>().loadConversations();
    context.read<StoriesCubit>().loadStories();
    context.read<MyFriendsCubit>().getMyFriends();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    _tabController.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    // Called when returning to this screen
  }

  Future<void> _refreshConversations() async {
    await Future.wait([
      context.read<ConversationsCubit>().refreshConversations(),
      context.read<StoriesCubit>().refreshStories(),
    ]);
  }

  Future<void> _refreshFriends() async {
    await Future.wait([
      context.read<MyFriendsCubit>().refreshMyFriends(),
      context.read<StoriesCubit>().refreshStories(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      physics: AlwaysScrollableScrollPhysics(),
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 0),
              child: BlocBuilder<StoriesCubit, StoriesState>(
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
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _StickyTabBarDelegate(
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
            ),
          ),
        ];
      },
      body: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16, 8, 16, 90),
        child: Column(
          children: [
            Expanded(
              child: TabBarView(
                controller: _tabController,
                physics: AlwaysScrollableScrollPhysics(),
                children: [
                  // All Conversations Tab
                  RefreshIndicator(
                    color: ColorsManager.primary,
                    onRefresh: _refreshConversations,
                    child: BlocBuilder<ConversationsCubit, ConversationsState>(
                      builder: (context, state) {
                        return state.maybeWhen(
                          initial: () => _buildEmptyScrollable(),
                          loading: () => ListView.separated(
                            physics: AlwaysScrollableScrollPhysics(),
                            itemBuilder: (context, index) => ChatItemSkeleton(),
                            separatorBuilder: (context, index) => 4.margin,
                            itemCount: 5,
                          ),
                          loaded: (conversations) {
                            if (conversations.isEmpty) {
                              return _buildEmptyScrollable(
                                child: Center(child: Text(AppStrings.noConversations)),
                              );
                            }
                            return ChatsListView(
                              tabType: TabType.friends,
                              conversations: conversations,
                              type: ChatType.conversation,
                              onAddPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => MultiBlocProvider(
                                      providers: [
                                        BlocProvider.value(value: context.read<AllUsersCubit>()),
                                        BlocProvider.value(value: context.read<MyFriendsCubit>()),
                                      ],
                                      child: AddNewFriendScreen(),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          error: (message) => _buildEmptyScrollable(
                            child: Center(child: Text('Error: $message')),
                          ),
                          orElse: () => _buildEmptyScrollable(),
                        );
                      },
                    ),
                  ),
                  // Friends Tab
                  RefreshIndicator(
                    color: ColorsManager.primary,
                    onRefresh: _refreshFriends,
                    child: BlocBuilder<MyFriendsCubit, MyFriendsState>(
                      builder: (context, state) {
                        return state.when(
                          initial: () => _buildEmptyScrollable(),
                          loading: () => ListView.separated(
                            physics: AlwaysScrollableScrollPhysics(),
                            itemBuilder: (context, index) => FriendItemSkeleton(),
                            separatorBuilder: (context, index) => 4.margin,
                            itemCount: 5,
                          ),
                          success: (friends) {
                            if (friends.isEmpty) {
                              return _buildEmptyScrollable(
                                child: Center(child: Text(AppStrings.noFriends)),
                              );
                            }
                            return FriendsListView(
                              tabType: TabType.friends,
                              friends: friends,
                              onAddPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => MultiBlocProvider(
                                      providers: [
                                        BlocProvider.value(value: context.read<AllUsersCubit>()),
                                        BlocProvider.value(value: context.read<MyFriendsCubit>()),
                                      ],
                                      child: AddNewFriendScreen(),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          error: (message) => _buildEmptyScrollable(
                            child: Center(child: Text('Error: $message')),
                          ),
                        );
                      },
                    ),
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
      ),
    );
  }

  Widget _buildEmptyScrollable({Widget? child}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: child ?? SizedBox.shrink(),
          ),
        );
      },
    );
  }
}

class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _StickyTabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: const Color(0xFFFBFBFB),
      padding: EdgeInsetsDirectional.symmetric(horizontal: 16),
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_StickyTabBarDelegate oldDelegate) => false;
}