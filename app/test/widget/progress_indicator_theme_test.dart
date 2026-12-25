import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final brightness in Brightness.values) {
    for (final direction in TextDirection.values) {
      testWidgets('updated M3 linear indicator paints rounded corners, gap and end marker: $brightness $direction', (tester) async {
        final theme = getTheme(ColorMode.localsend, Colors.blue, brightness, null, isTv: false);
        final key = GlobalKey();
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: Center(
              child: Directionality(
                textDirection: direction,
                child: RepaintBoundary(
                  key: key,
                  child: const SizedBox(width: 100, child: LinearProgressIndicator(value: .5)),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        expect(boundary.size, const Size(100, 4));
        final raw = await tester.runAsync(() async {
          final image = await boundary.toImage(pixelRatio: 4);
          final bytes = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
          image.dispose();
          return bytes;
        });
        expect(raw, isNotNull);
        int pixel(double x, double y) {
          final index = ((y * 4).floor() * 400 + (x * 4).floor()) * 4;
          return (raw!.getUint8(index + 3) << 24) | (raw.getUint8(index) << 16) | (raw.getUint8(index + 1) << 8) | raw.getUint8(index + 2);
        }

        double x(double logical) => direction == TextDirection.ltr ? logical : 100 - logical;
        final primary = theme.colorScheme.primary.toARGB32();
        final track = theme.colorScheme.secondaryContainer.toARGB32();
        expect(pixel(x(15), 2), primary, reason: 'active indicator');
        expect(pixel(x(52), 2) >> 24, 0, reason: 'gap between progress and track');
        expect(pixel(x(80), 2), track, reason: 'remaining track');
        expect(pixel(x(98), 2), primary, reason: 'end stop marker');
        expect(pixel(x(.125), .125) >> 24, lessThan(128), reason: 'rounded active outer corner');
        expect(pixel(x(99.875), .125) >> 24, lessThan(128), reason: 'rounded track outer corner');
      });
    }
  }
}
