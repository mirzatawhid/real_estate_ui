import 'package:flutter/material.dart';
import '../utils/responsive_helper.dart';

class ResponsiveWrapper extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  final Widget? landscape;

  const ResponsiveWrapper({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.landscape,
  });

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    final isLandscape = orientation == Orientation.landscape;

    // If landscape-specific widget is provided and in landscape mode
    if (isLandscape && landscape != null) {
      return landscape!;
    }

    // Check screen size and return appropriate widget
    if (ResponsiveHelper.isDesktop(context)) {
      return desktop ?? tablet ?? mobile;
    } else if (ResponsiveHelper.isTablet(context)) {
      return tablet ?? mobile;
    } else {
      return mobile;
    }
  }
}

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, bool isMobile, bool isTablet, bool isDesktop) builder;

  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return builder(
      context,
      ResponsiveHelper.isMobile(context),
      ResponsiveHelper.isTablet(context),
      ResponsiveHelper.isDesktop(context),
    );
  }
}

class AdaptivePadding extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;

  const AdaptivePadding({
    super.key,
    required this.child,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? ResponsiveHelper.getAdaptivePadding(context),
      child: child,
    );
  }
}

class AdaptiveSpacing extends StatelessWidget {
  final double spacing;
  final bool isHorizontal;

  const AdaptiveSpacing({
    super.key,
    required this.spacing,
    this.isHorizontal = false,
  });

  @override
  Widget build(BuildContext context) {
    final adaptiveSpacing = ResponsiveHelper.getAdaptiveSpacing(context, spacing);
    
    if (isHorizontal) {
      return SizedBox(width: adaptiveSpacing);
    } else {
      return SizedBox(height: adaptiveSpacing);
    }
  }
}
