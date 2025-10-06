import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/di/dependency_injection.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/networking/api_constants.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/widgets/image_network.dart';
import 'package:restaurant_calorie/features/add_story/ui/add_story_screen.dart';
import 'package:restaurant_calorie/features/community/data/models/stories_response.dart';
import 'package:restaurant_calorie/features/community/logic/stories_cubit.dart';

import '../../../../core/theming/styles.dart';
import '../../../add_story/logic/add_story_cubit.dart';

class StoryItem extends StatelessWidget {
  final UserStories? story;
  final bool addItem;
  final VoidCallback? onStoryTap;

  const StoryItem({super.key, required this.story, this.addItem = false, this.onStoryTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        addItem
            ? GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) {
                        return MultiBlocProvider(
                          providers: [
                            BlocProvider(create: (context) => getIt<AddStoryCubit>()),
                            BlocProvider.value(value: context.read<StoriesCubit>()),
                          ],
                          child: AddStoryScreen(),
                        );
                      },
                    ),
                  );
                  // context.pushNamed(Routes.addStoryScreen);
                },
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: const Color(0xFF234424),
                  child: Center(child: Icon(Icons.add, color: const Color(0xFFF4FAF3), size: 25)),
                ),
              )
            : GestureDetector(
                onTap: onStoryTap,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorsManager.primary, width: 2),
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: ImageNetwork.imageProvider(
                      '${ApiConstants.socketUrl}${story!.stories.last.imageUrl}',
                    ),
                  ),
                ),
              ),
        5.margin,
        Text(
          addItem ? AppStrings.addStory : story!.fullName,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyles.font12.copyWith(color: const Color(0xFF252725)),
        ),
      ],
    );
  }
}
