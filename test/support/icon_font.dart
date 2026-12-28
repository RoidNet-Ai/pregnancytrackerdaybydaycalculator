// The SDK's icon font, or every icon in a captured frame is an empty square.
//
// This was a real defect and it reached a person: the postpartum rows showed two
// squares and the 3am search field showed one where a magnifier belongs, and it
// was reported as a design fault when the harness was the thing at fault.
//
// The old shape in every harness was the same: read FLUTTER_ROOT, and if it was
// unset or the font file was missing, return quietly and capture anyway. So a run
// without that variable recorded a frame full of squares and passed, and the bad
// frame was committed. A harness that records that frame and passes is worse than
// one that fails, because the failure is visible and the frame is not.
//
// So: the SDK is resolved from the running Dart executable rather than from an
// environment variable that a run can simply not have, and a missing font is an
// error rather than a silent skip.
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';

/// Loads MaterialIcons, or throws with the path it looked for.
Future<void> loadIconFont() async {
  final file = File('${_flutterRoot().path}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (!file.existsSync()) {
    throw StateError(
      'The SDK icon font is not at ${file.path}, so every icon in this frame '
      'would be drawn as an empty square. Fix the environment rather than '
      'capturing a frame that is wrong: run the test through `flutter test`.',
    );
  }
  final loader = FontLoader('MaterialIcons')
    ..addFont(Future.value(ByteData.view(file.readAsBytesSync().buffer)));
  await loader.load();
}

/// The Flutter SDK this test is running under.
///
/// `Platform.resolvedExecutable` is the Dart binary, which lives at
/// <sdk>/bin/cache/dart-sdk/bin/dart, so the SDK root is five levels up. The
/// walk is written as a search for `bin/flutter` so it does not depend on that
/// depth staying the same. FLUTTER_ROOT is still honoured when it is set, because
/// a runner that sets it is telling us something true; it is just no longer the
/// only way to find the SDK.
Directory _flutterRoot() {
  final fromEnv = Platform.environment['FLUTTER_ROOT'];
  if (fromEnv != null && Directory(fromEnv).existsSync()) return Directory(fromEnv);
  var dir = File(Platform.resolvedExecutable).parent;
  for (var i = 0; i < 8; i++) {
    if (File('${dir.path}/bin/flutter').existsSync()) return dir;
    final up = dir.parent;
    if (up.path == dir.path) break;
    dir = up;
  }
  throw StateError(
    'Could not find the Flutter SDK from ${Platform.resolvedExecutable}, so the '
    'icon font cannot be loaded and a captured frame would be full of empty '
    'squares.',
  );
}
