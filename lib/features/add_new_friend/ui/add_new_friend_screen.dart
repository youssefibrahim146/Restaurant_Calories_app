import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/core/widgets/friend_item_skeleton.dart';
import 'package:restaurant_calorie/features/add_new_friend/logic/all_users_cubit.dart';
import 'package:restaurant_calorie/features/add_new_friend/logic/all_users_state.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_form_field.dart';
import '../../../core/widgets/friend_item.dart';

class AddNewFriendScreen extends StatefulWidget {
  const AddNewFriendScreen({super.key});

  @override
  State<AddNewFriendScreen> createState() => _AddNewFriendScreenState();
}

class _AddNewFriendScreenState extends State<AddNewFriendScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AllUsersCubit>().getAllUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: 'Add New Friend',
        actionIcon: GestureDetector(
          onTap: () => context.pushNamed(Routes.acceptFriendRequestScreen),
          child: SvgPicture.asset(AppAssets.profileAddFilledIcon, matchTextDirection: true,),
        ),
      ),
      body: BlocBuilder<AllUsersCubit, AllUsersState>(
        builder: (context, state) {
          return state.when(
            initial: () => SizedBox.shrink(),
            loading: () => ListView.separated(
              padding: const EdgeInsetsDirectional.all(16),
              itemCount: 5,
              shrinkWrap: true,
              itemBuilder: (context, index) => FriendItemSkeleton(),
              separatorBuilder: (context, index) => 2.margin,
            ),
            success: (users) {
              return ListView.separated(
                padding: const EdgeInsetsDirectional.all(16),
                itemCount: users.length,
                itemBuilder: (context, index) => FriendItem(
                  friend: users[index],
                  onSelected: () {
                    context.read<AllUsersCubit>().addFriend(users[index].id);
                  },
                ),
                separatorBuilder: (context, index) => 2.margin,
              );
            },
            error: (error) => SizedBox.shrink(),
          );
        },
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
