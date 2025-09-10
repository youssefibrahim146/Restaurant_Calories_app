import 'package:flutter/material.dart';

class SelectableWrapList extends StatelessWidget {
  final int itemCount;
  final Widget Function(int index) itemBuilder;

  const SelectableWrapList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: List.generate(itemCount, itemBuilder),
    );
  }
}
