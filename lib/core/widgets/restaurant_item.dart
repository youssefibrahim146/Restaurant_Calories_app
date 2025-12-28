import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/shared/restaurants/models/restaurant.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/image_network.dart';
import 'package:shimmer/shimmer.dart';

import '../shared/user/logic/user_cubit.dart';

class RestaurantItem extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantItem({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final userCubit = context.read<UserCubit>();

    return GestureDetector(
      onTap: () => context.pushNamed(Routes.restaurantDetailsScreen, arguments: restaurant),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            height: 110,
            padding: EdgeInsetsDirectional.all(8),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: Colors.white),
            child: Row(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: ImageNetwork(
                        url: restaurant.imageUrl ?? '',
                        width: constraints.maxWidth * 0.3,
                        height: constraints.maxHeight,
                      ),
                    ),
                    // PositionedDirectional(
                    //   top: 6,
                    //   start: 6,
                    //   child: Container(
                    //     decoration: BoxDecoration(
                    //       color: Colors.white,
                    //       shape: BoxShape.circle,
                    //       boxShadow: [
                    //         BoxShadow(
                    //           color: Colors.black.withValues(alpha: 0.8),
                    //           blurRadius: 2,
                    //           offset: Offset(0, 0),
                    //         ),
                    //       ],
                    //     ),
                    //     padding: const EdgeInsetsDirectional.all(4),
                    //     child: SvgPicture.asset(AppAssets.favorite, matchTextDirection: true),
                    //   ),
                    // ),
                  ],
                ),
                8.margin,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              restaurant.name,
                              style: TextStyles.font14SemiBold.copyWith(
                                color: const Color(0xFF252725),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          Text(
                            restaurant.rating.toString(),
                            style: TextStyles.font14Bold.copyWith(color: ColorsManager.primary),
                          ),
                        ],
                      ),
                      4.margin,
                      if (userCubit.currentLat != null && userCubit.currentLng != null)
                        FutureBuilder<String?>(
                          future: getAddressFromLatLng(restaurant.latitude, restaurant.longitude),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return Container(
                                width: 120,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Shimmer.fromColors(
                                  baseColor: Colors.grey.shade300,
                                  highlightColor: Colors.grey.shade100,
                                  child: Container(color: Colors.grey),
                                ),
                              );
                            } else if (snapshot.hasError || snapshot.data == null) {
                              return SizedBox.shrink();
                            } else {
                              return Text(
                                snapshot.data!,
                                style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
                              );
                            }
                          },
                        ),
                      4.margin,
                      if ((userCubit.currentLat != null && userCubit.currentLng != null) &&
                          restaurant.latitude != null && restaurant.longitude != null)
                        Row(
                          children: [
                            SvgPicture.asset(AppAssets.timer, matchTextDirection: true),
                            4.margin,
                            Text(
                              calculateTimeFormatted(
                                userCubit.currentLat,
                                userCubit.currentLng,
                                restaurant.latitude,
                                restaurant.longitude,
                              )!,
                              style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE)),
                            ),
                            const Spacer(),
                            SvgPicture.asset(AppAssets.mapPinGray, matchTextDirection: true),
                            4.margin,
                            Text(
                              '${calculateDistance(userCubit.currentLat, userCubit.currentLng, restaurant.latitude, restaurant.longitude)!.toStringAsFixed(1)}${AppStrings.kmAway}',
                              style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE)),
                            ),
                          ],
                        ),
                      4.margin,
                      Row(
                        children: [
                          ...List.generate(
                            5,
                            (index) => Icon(
                              Icons.star,
                              size: 14,
                              color: index < restaurant.rating.toInt()
                                  ? const Color(0xFFE5E100)
                                  : const Color(0xFFD0D2CF),
                            ),
                          ),
                          7.margin,
                          if (restaurant.reviews != null && restaurant.reviews!.isNotEmpty)
                            Expanded(
                              child: Text(
                                "(${restaurant.reviews!.length} ${AppStrings.reviews})",
                                style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE)),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
