import 'package:flutter/material.dart';

class StarRating extends StatefulWidget {
  final int maxRating;
  final double iconSize;
  final Color selectedColor;
  final Color unselectedColor;
  final ValueChanged<int> onRatingChanged;
  final int initialRating;

  const StarRating({
    super.key,
    this.maxRating = 5,
    this.iconSize = 28,
    this.selectedColor = const Color(0xFFE5E100),
    this.unselectedColor = const Color(0xFFD0D2CF),
    required this.onRatingChanged,
    this.initialRating = 5,
  });

  @override
  State<StarRating> createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating> {
  int _currentRating = 5;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.maxRating, (index) {
        final isSelected = index < _currentRating;
        return GestureDetector(
          child: Icon(
            Icons.star,
            size: widget.iconSize,
            color: isSelected ? widget.selectedColor : widget.unselectedColor,
          ),
          onTap: () {
            setState(() {
              _currentRating = index + 1;
            });
            widget.onRatingChanged(_currentRating);
          },
        );
      }),
    );
  }
}
