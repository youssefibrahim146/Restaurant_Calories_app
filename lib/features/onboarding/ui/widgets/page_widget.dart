import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
    return Stack(
      children: [
        Image.asset(
          page.image,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),

        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            decoration: const BoxDecoration(
              color: Color(0xFF2E7D32),
              borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  page.title,
                  textAlign: TextAlign.center,
                  style: TextStyles.font20SemiBold.copyWith(
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),
                10.margin,
                Text(
                  page.body,
                  textAlign: TextAlign.center,
                  style: TextStyles.font14Medium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                30.margin,

                BlocBuilder<OnboardingCubit, int>(
                  builder: (context, state) {
                    final isFirst = state == 0;
                    if (isFirst) {
                      return Center(
                        child: ElevatedButton(
                          onPressed: onForwardPressed,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF2E7D32),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 80,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: InkWell(
                            onTap: () {
                              context
                                  .read<OnboardingCubit>()
                                  .navigateToNextPage();
                              onForwardPressed();
                            },
                            child: Text(
                              "Next",
                              style: TextStyles.font16Medium.copyWith(
                                color: const Color(0xFF2E7D32),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    }

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BlocBuilder<OnboardingCubit, int>(
                          builder: (context, state) {
                            final showBack = state != 0;
                            return AnimatedOpacity(
                              opacity: showBack ? 1 : 0,
                              duration: const Duration(milliseconds: 300),
                              child: OutlinedButton(
                                onPressed: showBack ? onPreviousPressed : null,
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Colors.white),
                                  foregroundColor: const Color(0xFF2E7D32),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 28,
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                child: InkWell(
                                  onTap: () {
                                    context
                                        .read<OnboardingCubit>()
                                        .navigateToPreviousPage();
                                    onForwardPressed();
                                  },
                                  child: Text(
                                    "Back",
                                    style: TextStyles.font16Medium.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        BlocBuilder<OnboardingCubit, int>(
                          builder: (context, state) {
                            final isLast = state == 2;
                            return ElevatedButton(
                              onPressed: onForwardPressed,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF2E7D32),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 28,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: InkWell(
                                onTap: () {
                                  context
                                      .read<OnboardingCubit>()
                                      .navigateToNextPage();
                                  onForwardPressed();
                                },
                                child: Text(
                                  isLast ? "Get Started" : "Next",
                                  style: TextStyles.font16Medium.copyWith(
                                    color: const Color(0xFF2E7D32),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
