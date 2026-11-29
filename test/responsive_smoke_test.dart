import 'dart:ui' show PointerDeviceKind;
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:roman_portfolio/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpAtSize(WidgetTester tester, Size size) async {
    final List<FlutterErrorDetails> errors = [];
    final originalOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      errors.add(details);
    };

    try {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(const MyApp());
      await tester.runAsync(() => GoogleFonts.pendingFonts());
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(milliseconds: 200));
    } finally {
      FlutterError.onError = originalOnError;
    }

    if (errors.isNotEmpty) {
      fail('Errors at $size:\n${errors.map((e) => e.toString()).join('\n---\n')}');
    }
    expect(tester.takeException(), isNull);
  }

  group('Responsive portfolio smoke tests', () {
    testWidgets(
      'renders cleanly without overflow across mobile, tablet, and desktop',
      (tester) async {
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        const sizes = <Size>[
          Size(360, 800),
          Size(390, 844),
          Size(768, 1024),
          Size(1024, 768),
          Size(1440, 900),
          Size(1920, 1080),
        ];

        for (final size in sizes) {
          await pumpAtSize(tester, size);
          expect(find.text('< RD />'), findsAtLeastNWidgets(1));
          expect(find.text('PulseNet'), findsAtLeastNWidgets(1));
          expect(find.text('netly'), findsAtLeastNWidgets(1));
          expect(find.text('posprint_kit'), findsAtLeastNWidgets(1));
        }

        // Flush any pending font-change frame callback before test teardown.
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
      },
    );

    testWidgets('opens mobile navigation drawer and Hire Me modal cleanly', (
      tester,
    ) async {
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await pumpAtSize(tester, const Size(390, 844));

      await tester.tap(find.byIcon(Icons.menu_rounded));
      for (int i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 80));
      }
      expect(tester.takeException(), isNull);
      expect(find.text('Hire Me / Contact'), findsOneWidget);

      await tester.tap(find.text('Hire Me / Contact'));
      for (int i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 80));
      }
      expect(tester.takeException(), isNull);
      expect(find.text('Send Email'), findsOneWidget);
    });

    testWidgets(
      'opens project detail modal when tapping Explore Architecture',
      (tester) async {
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await pumpAtSize(tester, const Size(1440, 900));

        final exploreBtn = find.text('Explore Architecture');
        await tester.scrollUntilVisible(
          exploreBtn,
          400,
          scrollable: find.byType(Scrollable).first,
        );
        final scrollableState = tester.state<ScrollableState>(
          find.byType(Scrollable).first,
        );
        scrollableState.position.jumpTo(scrollableState.position.pixels - 200);
        await tester.pump(const Duration(milliseconds: 100));

        await tester.tap(exploreBtn);
        for (int i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 80));
        }

        expect(tester.takeException(), isNull);
        expect(find.text('KEY IMPLEMENTATION HIGHLIGHTS'), findsOneWidget);
        expect(find.text('GitHub Profile'), findsOneWidget);
      },
    );

    testWidgets('supports mouse hover on navigation items and CTA buttons', (
      tester,
    ) async {
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await pumpAtSize(tester, const Size(1440, 900));

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);

      await gesture.moveTo(tester.getCenter(find.text('View My Work')));
      await tester.pump(const Duration(milliseconds: 220));
      expect(tester.takeException(), isNull);

      await gesture.moveTo(tester.getCenter(find.text('Experience').first));
      await tester.pump(const Duration(milliseconds: 220));
      expect(tester.takeException(), isNull);
    });
  });
}
