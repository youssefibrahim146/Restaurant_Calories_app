import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:shimmer/shimmer.dart';

class RestaurantDetails extends StatelessWidget {
  final double? latitude;
  final double? longitude;
  final String restaurantName;
  final double rating;
  final int reviewsCount;
  final String? time;
  final String? distance;

  const RestaurantDetails({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.restaurantName,
    required this.rating,
    required this.reviewsCount,
    required this.time,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        4.margin,
        FutureBuilder<String?>(
          future: getAddressFromLatLng(latitude, longitude),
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
              return Row(
                children: [
                  SvgPicture.asset(AppAssets.location, matchTextDirection: true),
                  Text(
                    snapshot.data!,
                    style: TextStyles.font14.copyWith(color: const Color(0xFF6D6F6B)),
                  ),
                ],
              );
            }
          },
        ),
        4.margin,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              restaurantName,
              style: TextStyles.font18SemiBold.copyWith(color: const Color(0xFF0F2410)),
            ),
            SvgPicture.asset(AppAssets.send, matchTextDirection: true),
          ],
        ),
        6.margin,
        Row(
          children: [
            ...List.generate(
              5,
              (index) => Icon(
                Icons.star,
                size: 14,
                color: index < rating.toInt() ? const Color(0xFFE5E100) : const Color(0xFFD0D2CF),
              ),
            ),
            7.margin,
            if (reviewsCount > 0)
              Text(
                "($reviewsCount ${AppStrings.reviews})",
                style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE)),
              ),
          ],
        ),
        if (time != null && distance != null) 2.margin,
        if (time != null && distance != null)
          Row(
            children: [
              if (time != null) SvgPicture.asset(AppAssets.timer, matchTextDirection: true),
              4.margin,
              if (time != null)
                Text(time!, style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE))),
              40.margin,
              if (distance != null)
                SvgPicture.asset(AppAssets.mapPinGray, matchTextDirection: true),
              4.margin,
              if (distance != null)
                Text(distance!, style: TextStyles.font12.copyWith(color: const Color(0xFFAFB2AE))),
            ],
          ),
      ],
    );
  }
}
