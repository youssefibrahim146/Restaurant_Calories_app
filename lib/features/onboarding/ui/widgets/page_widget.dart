import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';

import '../../data/models/page_model.dart';
import '../../logic/onboarding_cubit.dart';

class PageWidget extends StatelessWidget {
  final PageModel page;
  final VoidCallback onForwardPressed;
  final VoidCallback onPreviousPressed;

  const PageWidget({
    super.key,
    required this.page,
    required this.onForwardPressed,
    required this.onPreviousPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(16),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(page.image),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withValues(alpha: 0.5),
            BlendMode.darken,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: MediaQuery.of(context).size.width * 0.65,
            padding: EdgeInsetsDirectional.symmetric(vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color(0xCC4E504D),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  page.subTitle,
                  style: TextStyles.font20Medium.copyWith(color: Colors.white),
                ),
                8.margin,
                Text(
                  page.title,
                  style: TextStyles.font32Bold.copyWith(color: Colors.white),
                ),
                8.margin,
                Text(
                  page.body,
                  style: TextStyles.font14Medium.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          100.margin,
          Row(
            children: [
              BlocBuilder<OnboardingCubit, int>(
                builder: (context, state) {
                  return AnimatedOpacity(
                    opacity: state != 0 ? 1 : 0,
                    duration: const Duration(milliseconds: 100),
                    child: _buildIcon(AppAssets.backward, () {
                      context.read<OnboardingCubit>().navigateToPreviousPage();
                      onPreviousPressed();
                    }),
                  );
                },
              ),
              Spacer(),
              Container(
                padding: EdgeInsetsDirectional.all(12),
                width: MediaQuery.of(context).size.width * 0.65,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: const Color(0xE54E504D),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Spacer(),
                    BlocBuilder<OnboardingCubit, int>(
                      builder: (context, state) {
                        return Text(
                          state == pages.length - 1
                              ? AppStrings.getStarted
                              : AppStrings.next,
                          style: TextStyles.font20Medium.copyWith(
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                    Spacer(),
                    _buildIcon(AppAssets.forward, () {
                      context.read<OnboardingCubit>().navigateToNextPage();
                      onForwardPressed();
                    }),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(String icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsetsDirectional.all(8),
        decoration: BoxDecoration(
          color: Color(0xFFD0D2CF),
          shape: BoxShape.circle,
        ),
        child: SvgPicture.asset(icon, width: 20, height: 20, matchTextDirection: true,),
      ),
    );
  }
}
