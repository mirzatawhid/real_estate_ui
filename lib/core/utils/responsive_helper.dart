import 'package:flutter/material.dart';

class ResponsiveHelper {
  // Screen size breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1200;
  
  // Device type detection
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobileBreakpoint;
  
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= mobileBreakpoint && 
      MediaQuery.of(context).size.width < tabletBreakpoint;
  
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= tabletBreakpoint;
  
  // Responsive dimensions
  static double getAdaptiveWidth(BuildContext context, double percentage) =>
      MediaQuery.of(context).size.width * percentage;
  
  static double getAdaptiveHeight(BuildContext context, double percentage) =>
      MediaQuery.of(context).size.height * percentage;
  
  // Responsive padding
  static EdgeInsets getAdaptivePadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 320) return const EdgeInsets.all(8);
    if (width < 600) return const EdgeInsets.all(16);
    if (width < 1200) return const EdgeInsets.all(24);
    return const EdgeInsets.all(32);
  }
  
  static EdgeInsets getHorizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 320) return const EdgeInsets.symmetric(horizontal: 8);
    if (width < 600) return const EdgeInsets.symmetric(horizontal: 16);
    if (width < 1200) return const EdgeInsets.symmetric(horizontal: 24);
    return const EdgeInsets.symmetric(horizontal: 32);
  }
  
  // Responsive font sizes - Fixed to ensure readability
  static double getAdaptiveFontSize(BuildContext context, double baseSize) {
    final width = MediaQuery.of(context).size.width;
    
    // Ensure minimum readable font sizes
    if (width < 320) {
      // For very small screens, use minimum readable size
      return baseSize < 14 ? 14 : baseSize * 0.9;
    } else if (width < 600) {
      // For mobile, use base size or minimum 14
      return baseSize < 14 ? 14 : baseSize;
    } else if (width < 1200) {
      // For tablet, slightly larger
      return baseSize * 1.1;
    } else {
      // For desktop, larger text
      return baseSize * 1.3;
    }
  }
  
  // Responsive spacing
  static double getAdaptiveSpacing(BuildContext context, double baseSpacing) {
    final width = MediaQuery.of(context).size.width;
    if (width < 320) return baseSpacing * 0.8;
    if (width < 600) return baseSpacing;
    if (width < 1200) return baseSpacing * 1.2;
    return baseSpacing * 1.4;
  }
  
  // Safe area aware dimensions
  static double getSafeAreaHeight(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return mediaQuery.size.height - 
           mediaQuery.padding.top - 
           mediaQuery.padding.bottom;
  }
  
  static double getSafeAreaWidth(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return mediaQuery.size.width - 
           mediaQuery.padding.left - 
           mediaQuery.padding.right;
  }
}
