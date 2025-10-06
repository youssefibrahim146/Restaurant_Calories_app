import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:restaurant_calorie/core/theming/styles.dart';
import 'package:restaurant_calorie/features/location_search/logic/location_search_state.dart';
import 'package:restaurant_calorie/features/location_search/ui/widgets/search_item.dart';

import '../../../core/shared/user/logic/user_cubit.dart';
import '../../../core/widgets/app_text_form_field.dart';
import '../logic/location_search_cubit.dart';

class LocationSearchScreen extends StatelessWidget {
  const LocationSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              Form(
                key: context.read<LocationSearchCubit>().formKey,
                child: AppTextFormField(
                  autofocus: true,
                  controller: context.read<LocationSearchCubit>().queryController,
                  iconWidget: Icon(Icons.search, color: const Color(0xFFAFB2AE)),
                  hintText: AppStrings.searchLocation,
                  borderRadius: 8,
                  hintTextColor: const Color(0xFFAFB2AE),
                  borderColor: const Color(0xFFE7E7E6),
                  keyboardType: TextInputType.text,
                  validator: (text) {
                    if (text == null || text.isEmpty) {
                      return AppStrings.pleaseEnterALocation;
                    }
                    return null;
                  },
                  onFieldSubmitted: (text) {
                    context.read<LocationSearchCubit>().validateThenSearch(context);
                  },
                ),
              ),
              Expanded(
                child: BlocBuilder<LocationSearchCubit, LocationSearchState>(
                  builder: (context, state) {
                    return state.when(
                      initial: () => SizedBox.shrink(),
                      loading: () =>
                          Center(child: CircularProgressIndicator(color: ColorsManager.primary)),
                      success: (features) {
                        final userCubit = context.read<UserCubit>();

                        return ListView.builder(
                          itemCount: features.length,
                          itemBuilder: (context, index) {
                            final feature = features[index];

                            final double? distance =
                                (userCubit.currentLat != null && userCubit.currentLng != null)
                                ? calculateDistanceKm(
                                    userCubit.currentLat!,
                                    userCubit.currentLng!,
                                    feature.lat,
                                    feature.lng,
                                  )
                                : null;

                            return SearchItem(
                              title: feature.text,
                              subtitle: feature.placeName,
                              distance: distance,
                              onTap: () {
                                print('feature: $feature');
                                Navigator.pop(context, feature);
                              },
                            );
                          },
                        );
                      },
                      error: (message) => Center(child: Text(message)),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
