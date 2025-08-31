import 'package:flutter/material.dart';
import 'package:restaurant_calorie/features/home/data/models/offer.dart';

import 'offer_card.dart';

class OffersSlider extends StatefulWidget {
  const OffersSlider({super.key});

  @override
  State<OffersSlider> createState() => _OffersSliderState();
}

class _OffersSliderState extends State<OffersSlider> {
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
        itemBuilder: (context, index) => OfferCard(offer: offers[index]),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
