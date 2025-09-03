import 'package:flutter/material.dart';

import 'package:restaurant_calorie/features/home/data/models/offer.dart';

import '../../../../core/helpers/constants.dart';

class ResturantCart extends StatelessWidget {
  final Offer offer;

  const ResturantCart({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          'assets/images/download.jpeg',
          fit: BoxFit.cover,
          width: 370,
        ),
      ],
    );
  }
}
