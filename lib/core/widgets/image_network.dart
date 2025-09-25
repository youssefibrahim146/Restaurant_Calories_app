import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';

class ImageNetwork extends StatefulWidget {
  final String url;
  final Widget? errorWidget;
  final int? memCacheWidth;
  final int? memCacheHeight;
  final BoxFit? fit;
  final double? width;
  final double? height;

  const ImageNetwork({
    super.key,
    required this.url,
    this.errorWidget,
    this.memCacheWidth = 600,
    this.memCacheHeight = 400,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });

  static ImageProvider imageProvider(String url) {
    return CachedNetworkImageProvider(
      url,
      cacheKey: url,
    );
  }

  @override
  State<ImageNetwork> createState() => _ImageNetworkState();
}

class _ImageNetworkState extends State<ImageNetwork> {
  final Widget errorWidget = const Icon(Icons.broken_image, size: 50, color: Color(0xFF234424));

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: widget.url,
      fit: widget.fit!,
      memCacheWidth: widget.memCacheWidth,
      memCacheHeight: widget.memCacheHeight,
      progressIndicatorBuilder: (_, __, ___) =>
          Center(child: CircularProgressIndicator(color: ColorsManager.primary)),
      errorWidget: (_, __, ___) => widget.errorWidget ?? errorWidget,
      width: widget.width,
      height: widget.height,
    );
  }
}
