import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/app/app.dart';
import 'package:portfolio/common/constant/constants.dart';
import 'package:portfolio/common/theme/app_text_style.dart';

Future<void> mainCommon() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Flutter web paints to a canvas. This exposes the text, headings and links
  // to screen readers and search engines.
  SemanticsBinding.instance.ensureSemantics();

  // Load the portrait and fonts first, so they don't pop in after the page.
  final portraitLoaded = Completer<void>();
  const AssetImage(Constants.portraitImage)
      .resolve(ImageConfiguration.empty)
      .addListener(
        ImageStreamListener(
          (_, _) => portraitLoaded.complete(),
          onError: (_, _) => portraitLoaded.complete(),
        ),
      );
  try {
    await Future.wait([
      portraitLoaded.future,
      GoogleFonts.pendingFonts([
        appTextStyle(16),
        appTextStyle(16, fontWeight: FontWeight.w500),
        appTextStyle(16, fontWeight: FontWeight.w600),
      ]),
    ]).timeout(const Duration(seconds: 3));
  } catch (_) {
    // Slow or offline: open the page anyway instead of waiting.
  }

  runApp(const MyApp());
}
