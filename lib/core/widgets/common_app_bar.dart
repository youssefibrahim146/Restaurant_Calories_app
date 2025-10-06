import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../helpers/constants.dart';
import '../theming/styles.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color titleColor;
  final bool enableBack;
  final bool centerTitle;
  final Widget? actionIcon;
  final Function? onBack;

  const CommonAppBar({
    super.key,
    required this.title,
    this.enableBack = true,
    this.centerTitle = true,
    this.titleColor = const Color(0xFF101010),
    this.actionIcon,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: TextStyles.font20SemiBold.copyWith(color: titleColor)),
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      leading: enableBack
          ? GestureDetector(
              onTap: () {
                Navigator.pop(context);
                onBack?.call();
              },
              child: Padding(
                padding: const EdgeInsetsDirectional.all(12),
                child: SvgPicture.asset(AppAssets.arrowLeft, matchTextDirection: true),
              ),
            )
          : null,
      actions: [
        actionIcon != null
            ? Padding(padding: const EdgeInsetsDirectional.all(12), child: actionIcon!)
            : const SizedBox(),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
