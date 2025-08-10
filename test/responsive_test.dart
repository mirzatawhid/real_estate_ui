import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:feature_real_estate_app/core/utils/responsive_helper.dart';

void main() {
  group('ResponsiveHelper Tests', () {
    testWidgets('should detect mobile screen correctly', (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(375, 812)); // iPhone X size
      
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              expect(ResponsiveHelper.isMobile(context), isTrue);
              expect(ResponsiveHelper.isTablet(context), isFalse);
              expect(ResponsiveHelper.isDesktop(context), isFalse);
              return const Scaffold(body: Text('Test'));
            },
          ),
        ),
      );
    });

    testWidgets('should detect tablet screen correctly', (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(768, 1024)); // iPad size
      
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              expect(ResponsiveHelper.isMobile(context), isFalse);
              expect(ResponsiveHelper.isTablet(context), isTrue);
              expect(ResponsiveHelper.isDesktop(context), isFalse);
              return const Scaffold(body: Text('Test'));
            },
          ),
        ),
      );
    });

    testWidgets('should detect desktop screen correctly', (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(1920, 1080)); // Desktop size
      
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              expect(ResponsiveHelper.isMobile(context), isFalse);
              expect(ResponsiveHelper.isTablet(context), isFalse);
              expect(ResponsiveHelper.isDesktop(context), isTrue);
              return const Scaffold(body: Text('Test'));
            },
          ),
        ),
      );
    });

    testWidgets('should calculate adaptive dimensions correctly', (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(375, 812));
      
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              final width = ResponsiveHelper.getAdaptiveWidth(context, 0.5);
              final height = ResponsiveHelper.getAdaptiveHeight(context, 0.25);
              
              expect(width, equals(375 * 0.5));
              expect(height, equals(812 * 0.25));
              return const Scaffold(body: Text('Test'));
            },
          ),
        ),
      );
    });

    testWidgets('should calculate adaptive font sizes correctly', (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(375, 812));
      
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              final fontSize = ResponsiveHelper.getAdaptiveFontSize(context, 16);
              expect(fontSize, equals(16)); // Base size for mobile
              return const Scaffold(body: Text('Test'));
            },
          ),
        ),
      );
    });

    testWidgets('should calculate adaptive spacing correctly', (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(375, 812));
      
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              final spacing = ResponsiveHelper.getAdaptiveSpacing(context, 16);
              expect(spacing, equals(16)); // Base spacing for mobile
              return const Scaffold(body: Text('Test'));
            },
          ),
        ),
      );
    });
  });
}
