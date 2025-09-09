import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';

import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_text_form_field.dart';

class RangeFilter extends StatelessWidget {
  final RangeValues values;
  final double min;
  final double max;
  final int? divisions;
  final TextEditingController minController;
  final TextEditingController maxController;
  final void Function(RangeValues) onChanged;
  final String suffix;

  const RangeFilter({
    super.key,
    required this.values,
    required this.min,
    required this.max,
    this.divisions,
    required this.minController,
    required this.maxController,
    required this.onChanged,
    required this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 0.8,
            showValueIndicator: ShowValueIndicator.never,
          ),
          child: RangeSlider(
            values: values,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
            activeColor: const Color(0xFF234424),
            inactiveColor: const Color(0xFFD0D2CF),
          ),
        ),
        6.margin,
        Row(
          children: [
            Flexible(
              child: AppTextFormField(
                controller: minController,
                borderRadius: 8,
                borderColor: const Color(0XFFE7E7E6),
                keyboardType: TextInputType.number,
                suffixText: suffix,
              ),
            ),
            5.margin,
            Text(
              '-',
              style: TextStyles.font14Medium.copyWith(
                color: const Color(0xFF3D3D3C),
              ),
            ),
            5.margin,
            Flexible(
              child: AppTextFormField(
                controller: maxController,
                borderRadius: 8,
                borderColor: const Color(0XFFE7E7E6),
                keyboardType: TextInputType.number,
                suffixText: suffix,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
