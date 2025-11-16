import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/main/logic/bottom_navigation_cubit.dart';

import '../helpers/constants.dart';

class SearchFilterWidget extends StatelessWidget {
  final bool readOnly;
  final TextEditingController? controller;
  final void Function(String query)? onSubmitted;

  const SearchFilterWidget({
    super.key,
    required this.readOnly,
    this.controller,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          Flexible(
            child: TextFormField(
              // onTap: () => readOnly ? context.pushNamed(Routes.searchScreen, arguments: false) : null,
              onFieldSubmitted: readOnly
                  ? null
                  : (query) {
                      FocusScope.of(context).unfocus();
                      onSubmitted?.call(query);
                    },
              controller: controller,
              keyboardType: readOnly ? TextInputType.none : TextInputType.text,
              readOnly: readOnly,
              autofocus: !readOnly,
              cursorWidth: readOnly ? 0 : 1.5,
              cursorColor: ColorsManager.primary,
              decoration: InputDecoration(
                hintText: AppStrings.searchHere,
                hintStyle: TextStyles.font14.copyWith(
                  color: const Color(0xFFAFB2AE),
                ),
                prefixIcon: Icon(Icons.search),
                prefixIconColor: const Color(0xFFAFB2AE),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: const Color(0xFFE7E7E6)),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: const Color(0xFFE7E7E6)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: const Color(0xFFE7E7E6)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: const Color(0xFFE7E7E6)),
                ),
              ),
            ),
          ),
          8.margin,
          IconButton(
            onPressed: () {
              context.read<BottomNavigationCubit>().navigateToTab(1);
            },
            icon: SvgPicture.asset(AppAssets.filter, matchTextDirection: true,),
            style: ButtonStyle(
              shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              backgroundColor: WidgetStatePropertyAll(ColorsManager.primary),
            ),
          ),
        ],
      ),
    );
  }
}
