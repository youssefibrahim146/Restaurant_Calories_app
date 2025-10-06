import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';

import '../../../../core/theming/styles.dart';

class SelectableCircles extends StatefulWidget {
  final List<String> items;
  final ValueChanged<String>? onSelected;

  const SelectableCircles({super.key, required this.items, this.onSelected});

  @override
  State<SelectableCircles> createState() => _SelectableCirclesState();
}

class _SelectableCirclesState extends State<SelectableCircles> {
  late String selectedItem;

  @override
  void initState() {
    super.initState();
    selectedItem = widget.items.first;
  }

  @override
  Widget build(BuildContext context) {
    return Row(children: widget.items.map((e) => _buildCircle(e)).toList());
  }

  Widget _buildCircle(String text) {
    final isSelected = text == selectedItem;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedItem = text;
        });
        if (widget.onSelected != null) {
          widget.onSelected!(text);
        }
      },
      child: Container(
        margin: const EdgeInsetsDirectional.only(end: 8),
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? ColorsManager.primary : Colors.transparent,
          border: Border.all(
            color: isSelected ? ColorsManager.primary : ColorsManager.gray,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyles.font18Medium.copyWith(
            color: isSelected ? const Color(0xFFF4FAF3) : ColorsManager.gray,
          ),
        ),
      ),
    );
  }
}
