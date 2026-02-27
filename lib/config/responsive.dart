import 'package:flutter/material.dart';

class Responsive {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late double blockSizeHorizontal;
  static late double blockSizeVertical;
  
  static late double _safeAreaHorizontal;
  static late double _safeAreaVertical;
  static late double safeBlockHorizontal;
  static late double safeBlockVertical;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;

    _safeAreaHorizontal = _mediaQueryData.padding.left + _mediaQueryData.padding.right;
    _safeAreaVertical = _mediaQueryData.padding.top + _mediaQueryData.padding.bottom;
    safeBlockHorizontal = (screenWidth - _safeAreaHorizontal) / 100;
    safeBlockVertical = (screenHeight - _safeAreaVertical) / 100;
  }

  // Scale based on design width (e.g., 375 for standard mobile)
  static double w(double width) {
    return (width / 375.0) * screenWidth;
  }

  // Scale based on design height (e.g., 812 for standard mobile)
  // Added a minimum scale to prevent excessive shrinking on very short screens (e.g., desktop/web)
  static double h(double height) {
    final scale = screenHeight / 812.0;
    return height * (scale < 0.8 ? 0.8 : scale);
  }

  // Scale font size
  static double sp(double fontSize) {
    final scale = screenWidth / 375.0;
    return fontSize * (scale < 0.8 ? 0.8 : scale);
  }

  // Static getters for common values
  static double get padding => w(16);
  static double get margin => w(16);
  static double get cardRadius => 20.0;
}
