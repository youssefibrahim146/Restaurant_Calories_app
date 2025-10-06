import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/helpers/extensions.dart';
import 'package:restaurant_calorie/core/routing/routes.dart';
import 'package:restaurant_calorie/features/nearby_result/data/nearby_result_arguments.dart';
import 'package:restaurant_calorie/features/nearby_result/logic/search_for_nearby_meals_cubit.dart';
import 'package:restaurant_calorie/core/widgets/app_text_form_field.dart';
import 'package:restaurant_calorie/features/nearby/ui/widgets/gradient_button.dart';
import 'package:restaurant_calorie/features/nearby_result/ui/nearby_result_screen.dart';

import '../../location_search/data/models/mapbox_search_response.dart';
import '../logic/nearby_cubit.dart';
import '../logic/nearby_state.dart';

class NearbyScreen extends StatefulWidget {
  const NearbyScreen({super.key});

  @override
  State<NearbyScreen> createState() => _NearbyScreenState();
}

class _NearbyScreenState extends State<NearbyScreen> {
  MapboxMap? _mapboxMap;
  PointAnnotationManager? _pointAnnotationManager;

  Future<void> _addDefaultMarker() async {
    if (_pointAnnotationManager == null) return;

    final cubit = context.read<NearbyCubit>();

    if (!cubit.hasTargetLocation) {
      debugPrint("No user location available, skipping default marker.");
      return;
    }

    try {
      final bytes = await AppAssets.myLocation.loadAssetAsUint8List();
      final marker = await _pointAnnotationManager!.create(
        PointAnnotationOptions(
          geometry: Point(coordinates: Position(cubit.targetLng!, cubit.targetLat!)),
          image: bytes,
          iconSize: 0.2,
          iconAnchor: IconAnchor.BOTTOM,
        ),
      );
      cubit.updateDefaultMarker(marker);
    } catch (e) {
      debugPrint("Error adding default marker: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NearbyCubit>();

    return Column(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12),
          child: SizedBox(
            height: 40,
            child: AppTextFormField(
              iconWidget: Icon(Icons.search, color: const Color(0xFFAFB2AE)),
              hintText: AppStrings.searchLocation,
              borderRadius: 8,
              hintTextColor: const Color(0xFFAFB2AE),
              borderColor: const Color(0xFFE7E7E6),
              keyboardType: TextInputType.none,
              readOnly: true,
              onTap: () async {
                final MapboxFeature? feature = await context.pushNamed(Routes.locationSearchScreen);
                if (feature != null) {
                  final lat = feature.lat;
                  final lng = feature.lng;

                  await _mapboxMap?.flyTo(
                    CameraOptions(center: Point(coordinates: Position(lng, lat)), zoom: 15),
                    MapAnimationOptions(duration: 1000),
                  );

                  if (_pointAnnotationManager != null) {
                    final bytes = await AppAssets.marker.loadAssetAsUint8List();

                    if (cubit.state.lastMarker != null) {
                      await _pointAnnotationManager!.delete(cubit.state.lastMarker!);
                    }

                    final newMarker = await _pointAnnotationManager!.create(
                      PointAnnotationOptions(
                        geometry: Point(coordinates: Position(lng, lat)),
                        image: bytes,
                        iconSize: 0.2,
                        iconAnchor: IconAnchor.BOTTOM,
                      ),
                    );
                    cubit.updateLastMarker(newMarker);
                  }
                }
              },
            ),
          ),
        ),
        Expanded(
          child: Stack(
            children: [
              MapWidget(
                key: const ValueKey("mapWidget"),
                cameraOptions: CameraOptions(
                  center: (cubit.targetLat != null && cubit.targetLng != null)
                      ? Point(coordinates: Position(cubit.targetLng!, cubit.targetLat!))
                      : null,
                  zoom: 13,
                ),
                onMapCreated: (mapboxMap) async {
                  _mapboxMap = mapboxMap;
                  _pointAnnotationManager = await _mapboxMap!.annotations
                      .createPointAnnotationManager();
                  await _addDefaultMarker();
                },
                onCameraChangeListener: (cameraChangedEventData) {
                  cubit.checkProximity(cameraChangedEventData.cameraState.center.coordinates);
                },
                onTapListener: (context) async {
                  if (_pointAnnotationManager == null) return;

                  final tapLat = context.point.coordinates.lat;
                  final tapLng = context.point.coordinates.lng;

                  if (cubit.isTappedDefault(tapLat as double, tapLng as double)) {
                    if (cubit.state.lastMarker != null) {
                      await _pointAnnotationManager!.delete(cubit.state.lastMarker!);
                      cubit.updateLastMarker(null);
                    }
                    return;
                  }

                  if (cubit.state.lastMarker != null) {
                    await _pointAnnotationManager!.delete(cubit.state.lastMarker!);
                  }

                  final bytes = await AppAssets.marker.loadAssetAsUint8List();
                  final newMarker = await _pointAnnotationManager!.create(
                    PointAnnotationOptions(
                      geometry: Point(coordinates: context.point.coordinates),
                      image: bytes,
                      iconSize: 0.2,
                      iconAnchor: IconAnchor.BOTTOM,
                    ),
                  );

                  cubit.updateLastMarker(newMarker);

                  debugPrint(
                    "Tapped at: lat=${context.point.coordinates.lat}, lng=${context.point.coordinates.lng}",
                  );
                },
              ),
              BlocBuilder<NearbyCubit, NearbyState>(
                builder: (context, state) {
                  return PositionedDirectional(
                    bottom: 150,
                    end: 16,
                    child: AnimatedOpacity(
                      opacity:
                          (cubit.targetLat != null &&
                              cubit.targetLng != null &&
                              state.showLocationButton)
                          ? 1.0
                          : 0.0,
                      duration: const Duration(milliseconds: 300),
                      child: GestureDetector(
                        onTap:
                            (cubit.targetLat != null &&
                                cubit.targetLng != null &&
                                state.showLocationButton)
                            ? () async {
                                await _mapboxMap?.flyTo(
                                  CameraOptions(
                                    center: Point(
                                      coordinates: Position(cubit.targetLng!, cubit.targetLat!),
                                    ),
                                    zoom: 15,
                                  ),
                                  MapAnimationOptions(duration: 1000),
                                );
                              }
                            : null,
                        child: Container(
                          padding: const EdgeInsetsDirectional.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
                            ],
                          ),
                          child: const Icon(Icons.my_location, color: Colors.black),
                        ),
                      ),
                    ),
                  );
                },
              ),
              PositionedDirectional(
                bottom: 100,
                start: 0,
                end: 0,
                child: GradientButton(
                  text: AppStrings.showResult,
                  width: MediaQuery.of(context).size.width,
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 40),
                  onPressed: () async {
                    final nearbyCubit = context.read<NearbyCubit>();

                    double? latitude;
                    double? longitude;

                    if (nearbyCubit.state.lastMarker != null) {
                      latitude = nearbyCubit.state.lastMarker!.geometry.coordinates.lat as double;
                      longitude = nearbyCubit.state.lastMarker!.geometry.coordinates.lng as double;
                    } else if (nearbyCubit.state.defaultMarker != null) {
                      latitude =
                          nearbyCubit.state.defaultMarker!.geometry.coordinates.lat as double;
                      longitude =
                          nearbyCubit.state.defaultMarker!.geometry.coordinates.lng as double;
                    } else {
                      final granted = await nearbyCubit.initDefaultMarker(_pointAnnotationManager!);
                      if (!granted) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(AppStrings.locationPermissionIsRequiredToContinue),
                            ),
                          );
                        }
                        return;
                      }
                      latitude = nearbyCubit.targetLat;
                      longitude = nearbyCubit.targetLng;
                    }

                    if (latitude != null && longitude != null && context.mounted) {
                      context.pushNamed(
                        Routes.nearbyResultScreen,
                        arguments: NearbyResultArguments(latitude: latitude, longitude: longitude),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
