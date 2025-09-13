import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';

class ImageNetwork extends StatefulWidget {
  final String url;
  final Widget? errorWidget;

  const ImageNetwork({super.key, required this.url, this.errorWidget});

  @override
  State<ImageNetwork> createState() => _ImageNetworkState();
}

class _ImageNetworkState extends State<ImageNetwork> {
  final Widget errorWidget = const Icon(Icons.broken_image, size: 50, color: Color(0xFF234424));

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: widget.url,
      fit: BoxFit.cover,
      memCacheWidth: 600,
      memCacheHeight: 400,
      progressIndicatorBuilder: (_, __, ___) =>
          Center(child: CircularProgressIndicator(color: ColorsManager.primary)),
      errorWidget: (_, __, ___) => widget.errorWidget ?? errorWidget,
    );
  }
}
