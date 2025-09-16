import 'package:restaurant_calorie/features/create_group_new_frinds/ui/widgets/app_bar_config.dart';

class Friend {
  final String title;
  final String buttonText;
  final bool showGroupName;
  final bool isGroupMode;
  final AppBarConfig appBarConfig;

  Friend({
    required this.title,
    required this.buttonText,
    required this.showGroupName,
    required this.isGroupMode,
    required this.appBarConfig,
  });
}

List<Friend> friendsData = [
  Friend(
    title: "Create Group",
    buttonText: "Create Group",
    showGroupName: true,
    isGroupMode: true,
    appBarConfig: mockAppBars[0],
  ),
  Friend(
    title: "Add New Friend",
    buttonText: "Add Friend",
    showGroupName: false,
    isGroupMode: false,
    appBarConfig: mockAppBars[1],
  ),
];
