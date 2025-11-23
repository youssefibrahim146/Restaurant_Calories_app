import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';

import '../../../../core/helpers/constants.dart';
import '../../../../core/widgets/image_network.dart';
import '../../data/models/ads_response.dart';

class OfferCard extends StatelessWidget {
  final Ad ad;
  final int index;

  const OfferCard({super.key, required this.ad, required this.index});

  @override
  Widget build(BuildContext context) {
    final List<List<Color>> colorSets = [
      [Color(0xFF6DBC6C), Color(0xFF9ED79E)],
      [Color(0xFF202125), Color(0xFF2E2F34)],
      [Color(0xFF670101), Color(0xFF831212)],
      [Color(0xFFFE9D02), Color(0xFFFFA91E)],
    ];

    List<Color> getColors(int index) {
      return colorSets[index % colorSets.length];
    }

    return Container(
      padding: const EdgeInsetsDirectional.all(16),
      margin: const EdgeInsetsDirectional.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: getColors(index),
          stops: [0.5, 0.5],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Text('Get', style: TextStyles.font12.copyWith(color: const Color(0xFFE7E7E6))),
              // RichText(
              //   text: TextSpan(
              //     text: '${ad.percentage}%',
              //     style: TextStyles.font18Bold.copyWith(color: const Color(0xFF306C30)),
              //     children: [
              //       TextSpan(
              //         text: 'off',
              //         style: TextStyles.font12.copyWith(color: const Color(0xFFE7E7E6)),
              //       ),
              //     ],
              //   ),
              // ),
              // Text(
              //   'on your first meal!',
              //   style: TextStyles.font12.copyWith(color: Color(0xFFE7E7E6)),
              // ),
              Text(
                ad.description.formatWithFirstAndRest(),
                style: TextStyles.font14Medium.copyWith(color: const Color(0xFFE7E7E6)),
              ),
              8.margin,
              AppButton(
                buttonText: AppStrings.seeNow,
                onPressed: () =>
                    context.pushNamed(Routes.restaurantDetailsScreen, arguments: ad.restaurant),
                textStyle: TextStyles.font14Medium.copyWith(color: Colors.white),
                icon: SvgPicture.asset(AppAssets.arrowRight, matchTextDirection: true),
              ),
            ],
          ),
          SizedBox(
            width: 100,
            height: 100,
            child: ImageNetwork(url: ad.imageUrl, errorWidget: SizedBox.shrink()),
          ),
          // Image.asset(ad.image),
        ],
      ),
    );
  }
}
