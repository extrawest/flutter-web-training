import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart' hide WidgetBuilder;

typedef ResponsiveWidgetBuilder = Widget Function(BuildContext context);

class ResponsiveLayoutBuilder extends StatelessWidget {
  const ResponsiveLayoutBuilder({
    super.key,
    required this.mobile,
    required this.desktop,
    this.breakpoints,
  });

  final ResponsiveWidgetBuilder mobile;
  final ResponsiveWidgetBuilder desktop;
  final ScreenBreakpoints? breakpoints;

  static const defaultBreakpoints = ScreenBreakpoints(
    watch: 300,
    tablet: 600,
    desktop: 800,
  );

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      breakpoints: breakpoints ?? defaultBreakpoints,
      mobile: mobile,
      tablet: desktop,
      desktop: desktop,
    );
  }
}
