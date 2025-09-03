import 'package:flutter/material.dart';
import 'package:restaurant_calorie/features/home/data/models/offer.dart';

import 'package:restaurant_calorie/features/restaurant/ui/widgets/resturant_cart.dart';

class ResturantSlider extends StatefulWidget {
  const ResturantSlider({super.key});

  @override
  State<ResturantSlider> createState() => _ResturantSlideState();
}

class _ResturantSlideState extends State<ResturantSlider> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      width: double.infinity,
      child: PageView.builder(
        controller: _pageController,
        itemCount: offers.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => ResturantCart(offer: offers[index]),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
