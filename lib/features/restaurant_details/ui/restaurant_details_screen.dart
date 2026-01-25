import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant_type.dart';
import 'package:restaurant_calorie/core/shared/review/logic/reviews_cubit.dart';
import 'package:restaurant_calorie/core/shared/review/models/review.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/core/widgets/image_network.dart';
import 'package:restaurant_calorie/core/widgets/review_section.dart';
import 'package:restaurant_calorie/features/meals/data/models/meals_arguments.dart';
import 'package:restaurant_calorie/features/restaurant_details/ui/widgets/meal_list.dart';
import 'package:restaurant_calorie/features/restaurant_details/ui/widgets/restaurant_details.dart';
import 'package:restaurant_calorie/features/reviews/ui/reviews_screen.dart';

import '../../../core/routing/routes.dart';
import '../../../core/shared/user/logic/user_cubit.dart';

class RestaurantDetailsScreen extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantDetailsScreen({super.key, required this.restaurant});

  @override
  State<RestaurantDetailsScreen> createState() => _RestaurantDetailsScreenState();
}

class _RestaurantDetailsScreenState extends State<RestaurantDetailsScreen> {
  late final UserCubit userCubit;

  @override
  void initState() {
    super.initState();
    userCubit = context.read<UserCubit>();
    context.read<ReviewsCubit>().loadReviews(widget.restaurant.reviews ?? []);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: widget.restaurant.name,
        actionIcon: SvgPicture.asset(AppAssets.favorite, matchTextDirection: true),
      ),
      body: ListView(
        padding: EdgeInsetsDirectional.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: ImageNetwork(
              url: widget.restaurant.imageUrl ?? '',
              width: double.infinity,
              height: 150,
            ),
          ),
          12.margin,
          RestaurantDetails(
            latitude: widget.restaurant.latitude,
            longitude: widget.restaurant.longitude,
            restaurantName: widget.restaurant.name,
            reviewsCount: widget.restaurant.reviews!.length,
            rating: widget.restaurant.rating,
            time: calculateTimeFormatted(
              userCubit.currentLat,
              userCubit.currentLng,
              widget.restaurant.latitude,
              widget.restaurant.longitude,
            ),
            distance:
                userCubit.currentLat == null ||
                    userCubit.currentLng == null ||
                    widget.restaurant.latitude == null ||
                    widget.restaurant.longitude == null
                ? null
                : '${calculateDistance(userCubit.currentLat, userCubit.currentLng, widget.restaurant.latitude, widget.restaurant.longitude)!.toStringAsFixed(1)}km away',
          ),
          if (widget.restaurant.meals!.isNotEmpty) _buildMealsSection(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.reviews,
                style: TextStyles.font18SemiBold.copyWith(color: const Color(0xFF252725)),
              ),
              TextButton(
                onPressed: () {
                  // context.pushNamed(
                  //   Routes.reviewsScreen,
                  //   arguments: ReviewsArguments(
                  //     restaurantId: widget.restaurant.id,
                  //     reviews: widget.restaurant.reviews!,
                  //   ),
                  // );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: context.read<ReviewsCubit>(),
                        child: ReviewsScreen(restaurantId: widget.restaurant.id),
                      ),
                    ),
                  );
                },
                child: Text(
                  AppStrings.seeAll,
                  style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
                ),
              ),
            ],
          ),
          BlocBuilder<ReviewsCubit, List<Review>>(
            builder: (context, reviews) {
              return ReviewsSection(reviews: reviews.take(5).toList());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMealsSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (widget.restaurant.type != null)
              Flexible(
                child: Text(
                  widget.restaurant.type == RestaurantType.coffeeShop
                      ? '${widget.restaurant.name}${AppStrings.sDrinks}'
                      : '${widget.restaurant.name}${AppStrings.sMeals}',
                  style: TextStyles.font18SemiBold.copyWith(color: const Color(0xFF252725)),
                  maxLines: 2,
                ),
              ),
            TextButton(
              onPressed: () {
                context.pushNamed(
                  Routes.mealsScreen,
                  arguments: MealsArguments(
                    meals: widget.restaurant.meals!,
                    title: widget.restaurant.name,
                    type: widget.restaurant.type,
                    restaurant: widget.restaurant,
                  ),
                );
              },
              child: Text(
                AppStrings.seeAll,
                style: TextStyles.font12.copyWith(color: const Color(0xFF6D6F6B)),
              ),
            ),
          ],
        ),
        4.margin,
        MealList(meals: widget.restaurant.meals!.take(5).toList(), restaurant: widget.restaurant),
      ],
    );
  }
}
