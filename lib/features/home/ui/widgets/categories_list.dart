import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';

import '../../../../core/theming/styles.dart';
import '../../data/models/category.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: categories
          .map(
            (category) => GestureDetector(
              onTap: () => context.pushNamed(
                Routes.restaurantsScreen,
                arguments: category.type,
              ),
              child: Container(
                padding: EdgeInsetsDirectional.symmetric(
                  vertical: 4,
                  horizontal: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x0A000000),
                      offset: Offset(0, 0),
                      blurRadius: 4,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(category.image, width: 38, height: 38),
                    12.margin,
                    Text(
                      category.name,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: TextStyles.font12Medium.copyWith(
                        color: const Color(0xFF4E504D),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
    // return SizedBox(
    //   height: 100,
    //   child: ListView.separated(
    //     itemCount: categories.length,
    //     scrollDirection: Axis.horizontal,
    //     itemBuilder: (context, index) {
    //       return GestureDetector(
    //         onTap: () =>
    //             context.pushNamed(Routes.restaurantsScreen, arguments: categories[index].type),
    //         child: Container(
    //           padding: EdgeInsetsDirectional.symmetric(vertical: 4, horizontal: 8),
    //           width: 80,
    //           decoration: BoxDecoration(
    //             color: Colors.white,
    //             borderRadius: BorderRadius.circular(8),
    //             boxShadow: [
    //               BoxShadow(
    //                 color: const Color(0x0A000000),
    //                 offset: Offset(0, 0),
    //                 blurRadius: 4,
    //                 spreadRadius: 0,
    //               ),
    //             ],
    //           ),
    //           child: Column(
    //             mainAxisAlignment: MainAxisAlignment.center,
    //             crossAxisAlignment: CrossAxisAlignment.center,
    //             children: [
    //               Image.asset(categories[index].image, width: 40, height: 40),
    //               12.margin,
    //               Text(
    //                 categories[index].name,
    //                 textAlign: TextAlign.center,
    //                 overflow: TextOverflow.ellipsis,
    //                 maxLines: 2,
    //                 style: TextStyles.font12Medium.copyWith(color: const Color(0xFF4E504D)),
    //               ),
    //             ],
    //           ),
    //         ),
    //       );
    //     },
    //     separatorBuilder: (context, index) => 8.margin,
    //   ),
    // );
  }
}
