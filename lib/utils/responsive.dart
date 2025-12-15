import 'package:flutter/material.dart';

class Responsive {
  static double width(BuildContext context) => MediaQuery.of(context).size.width;
  static double height(BuildContext context) => MediaQuery.of(context).size.height;
  
  static double wp(BuildContext context, double percentage) => width(context) * percentage / 100;
  static double hp(BuildContext context, double percentage) => height(context) * percentage / 100;
  
  static double sp(BuildContext context, double size) {
    double screenWidth = width(context);
    return size * (screenWidth / 375);
  }
  
  static bool isMobile(BuildContext context) => width(context) < 600;
  static bool isTablet(BuildContext context) => width(context) >= 600 && width(context) < 1200;
  static bool isDesktop(BuildContext context) => width(context) >= 1200;
  
  static int getCrossAxisCount(BuildContext context) {
    if (isDesktop(context)) return 4;
    if (isTablet(context)) return 3;
    return 2;
  }
}