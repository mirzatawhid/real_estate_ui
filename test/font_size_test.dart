import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:feature_real_estate_app/core/utils/responsive_helper.dart';

void main() {
  group('Font Size Tests', () {
    testWidgets('should have readable font sizes on mobile', (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(375, 812)); // iPhone X size
      
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              // Test various font sizes
              final smallText = ResponsiveHelper.getAdaptiveFontSize(context, 14);
              final mediumText = ResponsiveHelper.getAdaptiveFontSize(context, 16);
              final largeText = ResponsiveHelper.getAdaptiveFontSize(context, 18);
              final titleText = ResponsiveHelper.getAdaptiveFontSize(context, 20);
              
              // Verify minimum readable font sizes
              expect(smallText, greaterThanOrEqualTo(14));
              expect(mediumText, greaterThanOrEqualTo(16));
              expect(largeText, greaterThanOrEqualTo(18));
              expect(titleText, greaterThanOrEqualTo(20));
              
              return Scaffold(
                body: Column(
                  children: [
                    Text('Small Text', style: TextStyle(fontSize: smallText)),
                    Text('Medium Text', style: TextStyle(fontSize: mediumText)),
                    Text('Large Text', style: TextStyle(fontSize: largeText)),
                    Text('Title Text', style: TextStyle(fontSize: titleText)),
                  ],
                ),
              );
            },
          ),
        ),
      );
    });

    testWidgets('should scale appropriately for different screen sizes', (WidgetTester tester) async {
      // Test mobile size
      await tester.binding.setSurfaceSize(const Size(375, 812));
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              final mobileFontSize = ResponsiveHelper.getAdaptiveFontSize(context, 16);
              expect(mobileFontSize, equals(16)); // Should be base size for mobile
              return const Scaffold(body: Text('Test'));
            },
          ),
        ),
      );

      // Test tablet size
      await tester.binding.setSurfaceSize(const Size(768, 1024));
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              final tabletFontSize = ResponsiveHelper.getAdaptiveFontSize(context, 16);
              expect(tabletFontSize, equals(16 * 1.1)); // Should be 10% larger for tablet
              return const Scaffold(body: Text('Test'));
            },
          ),
        ),
      );

      // Test desktop size
      await tester.binding.setSurfaceSize(const Size(1920, 1080));
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              final desktopFontSize = ResponsiveHelper.getAdaptiveFontSize(context, 16);
              expect(desktopFontSize, equals(16 * 1.3)); // Should be 30% larger for desktop
              return const Scaffold(body: Text('Test'));
            },
          ),
        ),
      );
    });
  });
}
