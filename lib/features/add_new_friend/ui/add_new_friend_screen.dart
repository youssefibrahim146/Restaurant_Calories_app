import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/di/dependency_injection.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/core/widgets/friend_item_skeleton.dart';
import 'package:restaurant_calorie/features/accept_friend_request/logic/accept_friend_cubit.dart';
import 'package:restaurant_calorie/features/accept_friend_request/ui/accept_friend_request_screen.dart';
import 'package:restaurant_calorie/features/add_new_friend/logic/all_users_cubit.dart';
import 'package:restaurant_calorie/features/add_new_friend/logic/all_users_state.dart';
import 'package:restaurant_calorie/features/create_group/logic/my_friends_cubit.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/widgets/friend_item.dart';

class AddNewFriendScreen extends StatefulWidget {
  const AddNewFriendScreen({super.key});

  @override
  State<AddNewFriendScreen> createState() => _AddNewFriendScreenState();
}

class _AddNewFriendScreenState extends State<AddNewFriendScreen> {
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    context.read<AllUsersCubit>().getAllUsers();
    _searchController.addListener(() {
      setState(() {
        searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.addNewFriend,
        // actionIcon: GestureDetector(
        //   onTap: () => Navigator.of(context).push(
        //     MaterialPageRoute(
        //       builder: (_) => MultiBlocProvider(
        //         providers: [
        //           BlocProvider(create: (context) => getIt<AcceptFriendCubit>()),
        //           BlocProvider.value(value: context.read<MyFriendsCubit>()),
        //         ],
        //         child: AcceptFriendRequestScreen(),
        //       ),
        //     ),
        //   ),
        //   child: SvgPicture.asset(AppAssets.profileAddFilledIcon, matchTextDirection: true),
        // ),
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.all(16),
        children: [
          AppTextFormField(
            controller: _searchController,
            iconWidget: const Icon(Icons.search, color: Color(0xFFAFB2AE)),
            hintText: AppStrings.searchHere,
            borderRadius: 8,
            hintTextColor: const Color(0xFFAFB2AE),
            borderColor: const Color(0xFFE7E7E6),
            keyboardType: TextInputType.text,
          ),
          24.margin,
          BlocBuilder<AllUsersCubit, AllUsersState>(
            builder: (context, state) {
              return state.when(
                initial: () => SizedBox.shrink(),
                loading: () => ListView.separated(
                  itemCount: 5,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => FriendItemSkeleton(),
                  separatorBuilder: (context, index) => 2.margin,
                ),
                success: (users) {
                  final filteredUsers = users.where((user) {
                    final name = user.fullName.toLowerCase() ?? '';
                    return name.contains(searchQuery);
                  }).toList();

                  if (filteredUsers.isEmpty) {
                    return Center(child: Text(AppStrings.noUsersFound, textAlign: TextAlign.center,));
                  }

                  return ListView.separated(
                    itemCount: filteredUsers.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => FriendItem(
                      friend: filteredUsers[index],
                      onSelected: !filteredUsers[index].sent
                          ? () {
                              context.read<AllUsersCubit>().addFriend(users[index].id);
                            }
                          : null,
                      isSelected: filteredUsers[index].sent,
                      conversation: false,
                    ),
                    separatorBuilder: (context, index) => 2.margin,
                  );
                },
                error: (error) => SizedBox.shrink(),
              );
            },
          ),
        ],
      ),
      // body: SingleChildScrollView(
      //   padding: const EdgeInsetsDirectional.all(16),
      //   child: Column(
      //     children: [
      // AppTextFormField(
      //   iconWidget: Icon(Icons.search, color: const Color(0xFFAFB2AE)),
      //   hintText: AppStrings.searchHere,
      //   borderRadius: 8,
      //   hintTextColor: const Color(0xFFAFB2AE),
      //   borderColor: const Color(0xFFE7E7E6),
      //   keyboardType: TextInputType.text,
      // ),
      // 24.margin,
      // ConstrainedBox(
      //   constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.3),
      //   child: BlocBuilder<AllUsersCubit, AllUsersState>(
      //     builder: (context, state) {
      //       return state.when(
      //         initial: () => SizedBox.shrink(),
      //         loading: () => ListView.separated(
      //           itemCount: 5,
      //           shrinkWrap: true,
      //           itemBuilder: (context, index) => FriendItemSkeleton(),
      //           separatorBuilder: (context, index) => 2.margin,
      //         ),
      //         success: (users) {
      //           return ListView.separated(
      //             itemCount: users.length,
      //             shrinkWrap: true,
      //             itemBuilder: (context, index) => FriendItem(friend: users[index]),
      //             separatorBuilder: (context, index) => 2.margin,
      //           );
      //         },
      //         error: (error) => SizedBox.shrink(),
      //       );
      //     },
      //   ),
      // ),
      // 60.margin,
      // AppButton(
      //   buttonText: "Add Friend",
      //   buttonWidth: MediaQuery.of(context).size.width,
      //   onPressed: () {},
      // ),
      // ],
      // ),
      // ),
    );
  }
}
