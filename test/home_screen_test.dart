import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/app/app.dart';
import 'package:portfolio/common/constant/constants.dart';

Future<void> pumpApp(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
}

void main() {
  // Overflowing layouts throw in tests, so each width checks for them.
  for (final width in [320.0, 360.0, 412.0, 760.0, 800.0, 1000.0, 1440.0]) {
    testWidgets('lays out at $width wide', (tester) async {
      await pumpApp(tester, width);

      expect(find.text('See my work'), findsOneWidget);
      expect(find.text('Members app for Lions Club'), findsOneWidget);
    });
  }

  testWidgets('nav link scrolls to its section', (tester) async {
    await pumpApp(tester, 1440);
    await tester.tap(find.text('Skills').first);
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(find.text('Skills').last).dy, lessThan(300));
  });

  testWidgets('phone menu scrolls to its section', (tester) async {
    await pumpApp(tester, 360);
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skills').last);
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(find.text('Skills')).dy, lessThan(300));
  });

  testWidgets('failed load shows an error, and retry recovers', (tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    var isOffline = true;
    messenger.setMockMessageHandler('flutter/assets', (message) async {
      final key = Uri.decodeFull(const StringCodec().decodeMessage(message)!);
      final file = File(key);
      final isMissing = isOffline && key == Constants.portfolioData;
      if (isMissing || !file.existsSync()) return null;
      return ByteData.sublistView(file.readAsBytesSync());
    });
    addTearDown(
      () => messenger.setMockMessageHandler('flutter/assets', null),
    );

    await pumpApp(tester, 1440);
    expect(find.text('Try again'), findsOneWidget);

    isOffline = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('See my work'), findsOneWidget);
  });
}
