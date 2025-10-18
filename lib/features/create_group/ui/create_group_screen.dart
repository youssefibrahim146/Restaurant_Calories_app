import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/create_group/logic/create_group_cubit.dart';

import '../../../core/helpers/constants.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/text_form_field_with_label.dart';
import 'widgets/create_group_bloc_listener.dart';

class CreateGroupScreen extends StatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  State<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen> {
  @override
  void initState() {
    super.initState();
    // context.read<MyFriendsCubit>().getMyFriends();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.createGroup,
        actionIcon: SvgPicture.asset(AppAssets.addSquareIcon, matchTextDirection: true),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          children: [
            Form(
              key: context.read<CreateGroupCubit>().formKey,
              child: TextFormFieldWithLabel(
                label: AppStrings.groupName,
                controller: context.read<CreateGroupCubit>().nameController,
              ),
            ),
            // 24.margin,
            // AppTextFormField(
            //   iconWidget: Icon(Icons.search, color: const Color(0xFFAFB2AE)),
            //   hintText: AppStrings.searchHere,
            //   borderRadius: 8,
            //   hintTextColor: const Color(0xFFAFB2AE),
            //   borderColor: const Color(0xFFE7E7E6),
            //   keyboardType: TextInputType.text,
            // ),
            // 16.margin,
            // ConstrainedBox(
            //   constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.3),
            //   child: BlocBuilder<MyFriendsCubit, MyFriendsState>(
            //     builder: (context, state) {
            //       return state.when(
            //         initial: () => SizedBox.shrink(),
            //         loading: () {
            //           return ListView.separated(
            //             itemCount: 5,
            //             shrinkWrap: true,
            //             itemBuilder: (context, index) => FriendItemSkeleton(),
            //             separatorBuilder: (context, index) => 2.margin,
            //           );
            //         },
            //         success: (friends) {
            //           return ListView.separated(
            //             itemCount: friends.length,
            //             shrinkWrap: true,
            //             itemBuilder: (context, index) {
            //               final friend = friends[index];
            //               return BlocBuilder<SelectedFriendsCubit, Set<String>>(
            //                 buildWhen: (prev, curr) =>
            //                     prev.contains(friend.id) != curr.contains(friend.id),
            //                 builder: (context, state) {
            //                   return FriendItem(
            //                     friend: friend,
            //                     isSelected: state.contains(friend.id),
            //                     onSelected: () =>
            //                         context.read<SelectedFriendsCubit>().toggleFriend(friend.id),
            //                   );
            //                 },
            //               );
            //             },
            //             separatorBuilder: (context, index) => 2.margin,
            //           );
            //         },
            //         error: (error) => SizedBox.shrink(),
            //       );
            //     },
            //   ),
            // ),
            60.margin,
            AppButton(
              buttonText: AppStrings.createGroup,
              buttonWidth: MediaQuery.of(context).size.width,
              onPressed: () {
                context.read<CreateGroupCubit>().validateThenCreateGroup();
              },
            ),
            CreateGroupBlocListener(),
          ],
        ),
      ),
    );
  }
}
