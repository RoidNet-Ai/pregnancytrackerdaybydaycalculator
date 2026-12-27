import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/monetize/ads_init.dart';
import 'core/monetize/billing.dart';
import 'core/state/app_state.dart';

/// DIAGNOSTIC BUILD. Not the shipping main().
///
/// The release build installs and closes before anything can be seen, and the
/// only way to learn why without a cable is to catch the error and paint it.
/// This wraps the whole of startup - the binding, the state load, both SDKs and
/// the first frame - in a guarded zone, keeps every error it sees, writes the
/// text to a file in the app's own storage, and runs a red screen with the
/// exception and the stack instead of letting the process die.
///
/// If the app still closes without showing this, the failure is native and
/// before Dart, and no amount of guarding will catch it - which is itself the
/// answer, and the reason the screen says so.
void main() {
  final seen = <String>[];

  void record(String what, String detail, [String? stack]) {
    final entry = StringBuffer()
      ..writeln('=== $what')
      ..writeln(detail);
    if (stack != null) entry.writeln(stack);
    seen.add(entry.toString());
    try {
      final dir = Directory.systemTemp;
      File('${dir.path}/startup-error.txt').writeAsStringSync(seen.join('\n\n'));
    } catch (_) {
      // Nothing left to do if even this fails; the screen still carries it.
    }
  }

  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      record(
        'FlutterError while building the first frame',
        details.exceptionAsString(),
        details.stack.toString(),
      );
    };
    try {
      final state = AppState();
      // DIAGNOSTIC BUILD: the strongest suspect. The stored entries are cast
      // to a List and the flags to a Map, and every date is parsed, with no
      // guard around any of it - so a value written by an older build, or one
      // truncated mid-write, kills the process before runApp. A failed load now
      // carries on with a clean state and records what broke.
      try {
        await state.load();
      } catch (e, st) {
        record('state.load() threw - carrying on with a clean state',
            e.toString(), st.toString());
      }
      unawaited(Billing.start());
      unawaited(AdsInit.start());
      runApp(AppRoot(state: state));
    } catch (e, st) {
      record('Exception during startup, before the first frame', e.toString(),
          st.toString());
      runApp(_StartupCrashApp(text: seen.join('\n\n')));
    }
  }, (e, st) {
    record('Uncaught error in the startup zone', e.toString(), st.toString());
    runApp(_StartupCrashApp(text: seen.join('\n\n')));
  });
}

class _StartupCrashApp extends StatelessWidget {
  const _StartupCrashApp({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFB00020),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'The app failed to start',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Screenshot this and send it on. '
                  'The same text is in the app\'s files as startup-error.txt.',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
                const SizedBox(height: 16),
                SelectableText(
                  text,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 12, height: 1.35),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
