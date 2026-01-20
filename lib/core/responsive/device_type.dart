import 'package:flutter/widgets.dart';

class DeviceType {
  static const double tabletBreakpoint = 600;

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.shortestSide < tabletBreakpoint;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.shortestSide >= tabletBreakpoint;

  static bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  static bool isTabletPortrait(BuildContext context) =>
      isTablet(context) && !isLandscape(context);

  static bool isTabletLandscape(BuildContext context) =>
      isTablet(context) && isLandscape(context);
}
