import 'package:flutter/material.dart';

class DeviceScreenSize {
  static double? screenWidth;
  static double? screenHeight;

  void init(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
  }

  static double width(double width) {
    return (width / 393) * screenWidth!;
  }

  static double height(double height) {
    return (height / 852) * screenHeight!;
  }
}

class AppSizes {}
