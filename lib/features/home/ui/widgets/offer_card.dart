import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/core/widgets/app_button.dart';

import '../../../../core/helpers/constants.dart';
import '../../data/models/offer.dart';

class OfferCard extends StatelessWidget {
  final Offer offer;

  const OfferCard({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6DBC6C), Color(0xFF9ED79E)],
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
              Text(
                'Get',
                style: TextStyles.font12.copyWith(
                  color: const Color(0xFFE7E7E6),
                ),
              ),
              RichText(
                text: TextSpan(
                  text: '${offer.percentage}%',
                  style: TextStyles.font18Bold.copyWith(
                    color: const Color(0xFF306C30),
                  ),
                  children: [
                    TextSpan(
                      text: 'off',
                      style: TextStyles.font12.copyWith(
                        color: const Color(0xFFE7E7E6),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'on your first meal!',
                style: TextStyles.font12.copyWith(color: Color(0xFFE7E7E6)),
              ),
              8.margin,
              AppButton(
                buttonText: 'Order now',
                onPressed: () {},
                textStyle: TextStyles.font14Medium.copyWith(
                  color: Colors.white,
                ),
                icon: SvgPicture.asset(AppStrings.arrowRight),
              ),
            ],
          ),
          Image.asset(offer.image),
        ],
      ),
    );
  }
}
