import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../logic/ads_cubit.dart';
import '../../logic/ads_state.dart';
import 'offer_card.dart';
import 'offer_card_skeleton.dart';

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
    return Column(
      children: [
        12.margin,
        BlocBuilder<AdsCubit, AdsState>(
          builder: (context, state) {
            return state.when(
              initial: () => SizedBox.shrink(),
              loading: () => SizedBox(
                height: 170,
                width: double.infinity,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: 3,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => const OfferCardSkeleton(),
                ),
              ),
              success: (ads) {
                if (ads.isEmpty) return SizedBox.shrink();
                return SizedBox(
                  height: 170,
                  width: double.infinity,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: ads.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => OfferCard(ad: ads[index], index: index),
                  ),
                );
              },
              // error: (message) => Center(child: Text(message)),
              error: (message) => SizedBox.shrink(),
            );
          },
        ),
        12.margin,
      ],
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
