import 'package:material_ui/material_ui.dart';

enum DeviceScreenType { mobile, tablet, desktop }

class Responsive {
  Responsive._();
  static double mobilebreakpoint = 600;
  static double desktopbreakpoint = 1024;
  static bool isMobileWidth(double width) => width < mobilebreakpoint;
  static bool isTabletWidth(double width) =>
      width >= mobilebreakpoint && width < desktopbreakpoint;
  static bool isDesktopWidth(double width) => width >= desktopbreakpoint;

  static DeviceScreenType screenTypeForWidth(double width) {
    if (isDesktopWidth(width)) return DeviceScreenType.desktop;
    if (isTabletWidth(width)) return DeviceScreenType.tablet;
    return DeviceScreenType.mobile;
  }

  static bool isMobile(BuildContext context) =>
      isMobileWidth(MediaQuery.of(context).size.width);
  static bool isTablet(BuildContext context) =>
      isTabletWidth(MediaQuery.of(context).size.width);
  static bool isDesktop(BuildContext context) =>
      isDesktopWidth(MediaQuery.of(context).size.width);

  static DeviceScreenType screenType(BuildContext context) =>
      screenTypeForWidth(MediaQuery.of(context).size.width);
}

class ResponsiveLayout extends StatelessWidget {
  final WidgetBuilder mobileBuilder;
  final WidgetBuilder? tabletBuilder;
  final WidgetBuilder? desktopBuilder;
  const ResponsiveLayout({
    super.key,
    required this.mobileBuilder,
    required this.tabletBuilder,
    required this.desktopBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
         if(Responsive.isDesktopWidth(width)){
          return (desktopBuilder ?? tabletBuilder ?? mobileBuilder)(context);
         }
         if(Responsive.isTabletWidth(width)){
          return (tabletBuilder ?? mobileBuilder)(context);
         }
          return mobileBuilder(context);
      },
    );
  }
}
