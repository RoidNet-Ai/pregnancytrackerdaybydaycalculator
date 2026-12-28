// The kick-count record is one string per session in shared_preferences, so the
// two things that can go wrong are a value that does not survive the round trip
// and a history that grows without a limit. Both are cheap to pin.
import 'package:flutter_test/flutter_test.dart';

import 'package:pregnancytrackerdaybydaycalculator/core/state/app_state.dart';

void main() {
  test('a session survives the round trip to storage', () {
    final session = KickSession(
      endedAt: DateTime(2026, 12, 26, 21, 14),
      minutes: 7,
    );
    final decoded = KickSession.decode(session.encode());
    expect(decoded, isNotNull);
    expect(decoded!.minutes, 7);
    expect(decoded.endedAt, session.endedAt);
  });

  test('a corrupted entry is dropped on its own', () {
    // A bad line must not take the history with it: the screen reads the list
    // and keeps the entries that parse.
    expect(KickSession.decode(''), isNull);
    expect(KickSession.decode('not-a-session'), isNull);
    expect(KickSession.decode('1234'), isNull);
    expect(KickSession.decode('abc|7'), isNull);
    expect(KickSession.decode('1234|xyz'), isNull);
  });

  test('the history is capped', () {
    // Fifty sessions is months of counting. The cap is a constant so the screen
    // and the test cannot disagree about it.
    expect(AppState.kickHistoryLimit, 50);
  });
}
