import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/widgets/common_app_bar.dart';
import 'package:restaurant_calorie/features/profile/data/models/profile_item_model.dart';
import 'package:restaurant_calorie/features/profile/ui/widget/profile_item_widget.dart';

class AccountOwnershipScreen extends StatelessWidget {
  const AccountOwnershipScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final accountOwnershipList = accountOwnership;

    return Scaffold(
      appBar: CommonAppBar(
        title: AppStrings.accountOwnership,
        actionIcon: SvgPicture.asset(AppAssets.shieldIcon, matchTextDirection: true),
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          children: accountOwnershipList
              .map(
                (item) => ProfileItemWidget(
                  icon: item.icon,
                  title: item.title,
                  type: item.type,
                  onTap: item.route != null ? () => context.pushNamed(item.route!) : null,
                  last: accountOwnershipList.indexOf(item) == accountOwnershipList.length - 1,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
