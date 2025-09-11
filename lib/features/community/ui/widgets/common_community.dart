import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

class CommonCommunity extends StatelessWidget {
  CommonCommunity({super.key});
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
      "members": "",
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
    return Scaffold(
      body: Expanded(
        child: ListView.builder(
          itemCount: chats.length,
          itemBuilder: (context, index) {
            final chat = chats[index];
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
    );
  }
}
