import 'package:flutter/widgets.dart';


class ResponsiveSize {
  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  /// Get percentage of screen width
  static double widthPercentage(BuildContext context, double percentage) =>
      screenWidth(context) * (percentage / 100);

  /// Get percentage of screen height
  static double heightPercentage(BuildContext context, double percentage) =>
      screenHeight(context) * (percentage / 100);

  /// Get font size as a percentage of screen width (responsive font)
  static double fontSize(BuildContext context, double percentage) =>
      screenWidth(context) * (percentage / 100);
}


