import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:restaurant_calorie/core/helpers/constants.dart';
import 'package:restaurant_calorie/core/theming/colors.dart';
import 'package:geocoding/geocoding.dart';

import '../theming/styles.dart';
import '../widgets/app_button.dart';
import '../widgets/app_dialog.dart';

extension Navigation on BuildContext {
  Future<dynamic> pushNamed(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed(routeName, arguments: arguments);
  }

  Future<dynamic> pushReplacementNamed(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushReplacementNamed(routeName, arguments: arguments);
  }

  Future<dynamic> pushNamedAndRemoveUntil(
    String routeName, {
    Object? arguments,
    required RoutePredicate predicate,
  }) {
    return Navigator.of(this).pushNamedAndRemoveUntil(routeName, predicate, arguments: arguments);
  }

  void pop() => Navigator.of(this).pop();

  void popUntil({required RoutePredicate predicate}) {
    return Navigator.of(this).popUntil(predicate);
  }
}

extension ToastMessage on String {
  void get showToast => Fluttertoast.showToast(msg: this, toastLength: Toast.LENGTH_SHORT);
}

extension Space on num {
  SizedBox get margin => SizedBox(height: toDouble(), width: toDouble());

  String get toCompactNumber {
    if (this < 1000) {
      return toString();
    }

    return '${(this / 1000).toStringAsFixed(0)}K';
  }

  String get withLeadingZero {
    if (this < 0) {
      return '';
    }

    if (this < 10) {
      return '0$this';
    }

    return '$this';
  }
}

extension DialogExtension on BuildContext {
  void showCustomDialog({
    required String title,
    required String message,
    required DialogType dialogType,
    required String btnOkText,
    VoidCallback? btnOkOnPress,
  }) {
    AwesomeDialog(
      context: this,
      dialogBackgroundColor: Colors.white,
      dialogType: dialogType,
      animType: AnimType.scale,
      title: title,
      dismissOnTouchOutside: false,
      titleTextStyle: dialogType == DialogType.error
          ? TextStyles.font18SemiBold.copyWith(color: Colors.red)
          : TextStyles.font18SemiBold.copyWith(color: ColorsManager.primary),
      desc: message,
      btnOkText: btnOkText,
      btnOkOnPress: btnOkOnPress ?? () {},
      btnOkColor: ColorsManager.primary,
    ).show();
  }

  void showLoadingDialog() {
    showDialog(
      context: this,
      barrierDismissible: false,
      builder: (_) => Center(
        child: Container(
          width: 60,
          height: 60,
          padding: const EdgeInsetsDirectional.all(12),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: const CircularProgressIndicator(color: ColorsManager.primary, strokeWidth: 4),
        ),
      ),
    );
  }

  void showAppDialog({
    String? icon,
    required String title,
    required String message,
    String? confirmText,
    required VoidCallback onConfirmTap,
    Color backgroundColor = Colors.white,
    bool showButtons = false,
    TextStyle? confirmButtonTextStyle,
    Color titleColor = ColorsManager.primary,
    String? titleSuffix,
    Color? titleSuffixColor,
    bool question = false,
  }) {
    showDialog(
      context: this,
      barrierDismissible: false,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: AppDialog(
          question: question,
          titleSuffix: titleSuffix,
          titleSuffixColor: titleSuffixColor,
          titleColor: titleColor,
          icon: icon ?? '',
          title: title,
          message: message,
          confirmButton: showButtons
              ? AppButton(
                  buttonText: confirmText!,
                  onPressed: onConfirmTap,
                  buttonHeight: 20,
                  buttonWidth: 140,
                  backgroundColor: backgroundColor,
                  textStyle: confirmButtonTextStyle,
                )
              : null,
          cancelButton: showButtons
              ? AppButton(
                  buttonText: AppStrings.cancel,
                  onPressed: () {
                    pop();
                  },
                  buttonHeight: 20,
                  buttonWidth: 140,
                  backgroundColor: Colors.white,
                  borderColor: ColorsManager.gray,
                  textStyle: TextStyles.font16SemiBold.copyWith(color: ColorsManager.gray),
                )
              : null,
          onClose: onConfirmTap,
        ),
      ),
    );
  }
}

extension FileExtension on File {
  bool get isImageFile {
    String filePath = path;
    if (!filePath.contains('.')) {
      return false;
    }
    String extension = filePath.split('.').last.toLowerCase();
    return extension == 'jpg' || extension == 'jpeg' || extension == 'png';
  }
}

extension StringParsing on String {
  int toInt() => int.tryParse(this) ?? 0;
}

extension CrossAxisCount on double {
  int calculateCrossAxisCount() {
    if (this > 1200) {
      return 5;
    } else if (this > 600) {
      return 3;
    } else {
      return 2;
    }
  }
}

extension DateTimeFormatting on DateTime {
  String formatTime() {
    final hour = this.hour % 12 == 0 ? 12 : this.hour % 12;
    // final hour = this.hour > 12 ? this.hour - 12 : this.hour;
    final amPm = this.hour < 12 ? 'AM' : 'PM';
    return "$hour:${minute.toString().padLeft(2, '0')} $amPm";
  }

  String formatDate() {
    return "$day ${monthName(month)} $year";
  }

  String monthName(int m) {
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[m];
  }

  String get fullMonthName {
    final List<String> months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }

  List<DateTime> get daysInMonth {
    final firstDay = DateTime(year, month, 1);
    final lastDay = DateTime(year, month + 1, 0);

    List<DateTime> days = [];

    // Add empty spaces for days before the first day of the month
    int startWeekday = firstDay.weekday;
    for (int i = 1; i < startWeekday; i++) {
      days.add(DateTime(0));
    }

    // Add all days of the month
    for (int day = 1; day <= lastDay.day; day++) {
      days.add(DateTime(year, month, day));
    }

    return days;
  }

  bool isSameDay(DateTime date) => year == date.year && month == date.month && day == date.day;
}

extension AssetLoaderExtension on String {
  Future<Uint8List> loadAssetAsUint8List() async {
    final ByteData data = await rootBundle.load(this);
    return data.buffer.asUint8List();
  }
}

double calculateDistanceKm(double startLat, double startLng, double endLat, double endLng) {
  final distanceInMeters = Geolocator.distanceBetween(startLat, startLng, endLat, endLng);
  return distanceInMeters / 1000;
}

extension FormatWithNewlines on String {
  String formatWithFirstAndRest() {
    final words = trim().split(RegExp(r'\s+'));
    if (words.isEmpty) return this;

    final buffer = StringBuffer();

    buffer.writeln(words.first);

    for (var i = 1; i < words.length; i += 3) {
      final end = (i + 3 < words.length) ? i + 3 : words.length;
      buffer.writeln(words.sublist(i, end).join(' '));
    }

    return buffer.toString().trim();
  }
}

Future<String?> getAddressFromLatLng(double? latitude, double? longitude) async {
  try {
    if (latitude == null || longitude == null) return null;
    List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);

    if (placemarks.isNotEmpty) {
      final Placemark place = placemarks.first;
      return "${place.administrativeArea}, ${place.country}";
    }
    return null;
  } catch (e) {
    return null;
  }
}

double? calculateDistance(
  double? userLatitude,
  double? userLongitude,
  double? targetLatitude,
  double? targetLongitude,
) {
  try {
    if (userLatitude == null ||
        userLongitude == null ||
        targetLatitude == null ||
        targetLongitude == null) {
      return null;
    }

    double distanceInMeters = Geolocator.distanceBetween(
      userLatitude,
      userLongitude,
      targetLatitude,
      targetLongitude,
    );

    double distanceInKm = distanceInMeters / 1000;

    return distanceInKm;
  } catch (e) {
    return null;
  }
}

String? calculateTimeFormatted(
  double? userLatitude,
  double? userLongitude,
  double? targetLatitude,
  double? targetLongitude, {
  double avgSpeedKmh = 60,
}) {
  try {
    if (userLatitude == null ||
        userLongitude == null ||
        targetLatitude == null ||
        targetLongitude == null) {
      return null;
    }

    double distanceInKm = calculateDistance(
      userLatitude,
      userLongitude,
      targetLatitude,
      targetLongitude,
    )!;

    double timeInHours = distanceInKm / avgSpeedKmh;

    int hours = timeInHours.floor();
    int minutes = ((timeInHours - hours) * 60).floor();
    int seconds = (((timeInHours - hours) * 60 - minutes) * 60).floor();

    String formattedTime =
        '${hours.toString().padLeft(2, '0')}${AppStrings.h}:'
        '${minutes.toString().padLeft(2, '0')}${AppStrings.m}:'
        '${seconds.toString().padLeft(2, '0')}${AppStrings.s}';

    return formattedTime;
  } catch (e) {
    return null;
  }
}
