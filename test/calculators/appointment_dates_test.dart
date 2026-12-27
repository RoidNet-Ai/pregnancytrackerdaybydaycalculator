import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/data/checklist.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/appointment_dates.dart';

/// What the sources say each appointment is, read on 27 December 2026.
///
/// This table is deliberately outside the app: it is the checklist's judge, so
/// a future edit to the list that is not in the source fails here. Two bodies
/// are named because they differ, and the app follows one of them per line:
/// NICE NG201 for the booking appointment (by 10 weeks) and the two scans (11
/// to 14 and 18 to 20), and the NHS antenatal appointments page for the
/// appointments at 16, 25, 28, 31, 34, 36, 38, 40 and 41 weeks.
const Map<String, (int, int)> sourcedWeeks = {
  'booking': (10, 10),
  'datingScan': (11, 14),
  'ntScan': (11, 14),
  'visit16': (16, 16),
  'tdap': (16, 32),
  'anatomyScan': (18, 20),
  'glucose': (24, 28),
  'visit25': (25, 25),
  'rhogam': (28, 28),
  'visit28': (28, 28),
  // Around week 28 and open-ended after that: the NHS gives the start and
  // says it can be given right up to labour, so there is no end week to set.
  'rsv': (28, 28),
  'visit31': (31, 31),
  'visit34': (34, 34),
  'visit36': (36, 36),
  'birthplan': (36, 36),
  'visit38': (38, 38),
  'visit40': (40, 40),
  'visit41': (41, 41),
  'kickcounts': (28, 28),
};

/// The lines the sources give no week for.
const Set<String> undatedInSource = {'earlyLabs', 'gbs'};

Set<int> numbersIn(String text) => RegExp(r'\d+')
    .allMatches(text)
    .map((match) => int.parse(match.group(0)!))
    .toSet();

void main() {
  group('the appointments list says what the sources say', () {
    test('every line is checked against the sources, and none is missing', () {
      expect(
        prenatalChecklist.map((item) => item.id).toSet(),
        sourcedWeeks.keys.toSet().union(undatedInSource),
        reason: 'a line with no entry here would never be checked against a '
            'source, and a line that left the list should leave this table too',
      );
    });

    test('the weeks in each line are the weeks the sources give', () {
      for (final item in prenatalChecklist) {
        // The label and its own sentence together: a line whose window needs
        // explaining carries the window in the sentence rather than in a label
        // too long to read.
        final numbers = numbersIn('${item.labelEn} ${item.bodyEn}');
        if (undatedInSource.contains(item.id)) {
          expect(numbers, isEmpty,
              reason: '${item.id} names a week the source does not give');
          continue;
        }
        final sourced = sourcedWeeks[item.id]!;
        final wanted =
            sourced.$1 == sourced.$2 ? {sourced.$1} : {sourced.$1, sourced.$2};
        expect(numbers.containsAll(wanted), isTrue,
            reason: '${item.id} says ${numbers.toList()} and the source says '
                '${sourced.$1} to ${sourced.$2}');
      }
    });

    test('the anomaly scan says both windows and says why', () {
      // The one line where two bodies disagree and both are right: NICE sets
      // the window, the NHS books later, and a woman holding a 21-week letter
      // must not read this list and think she is late.
      final scan = checkItemFor('anatomyScan')!;
      expect(scan.labelEn, 'The anomaly scan, from 18 weeks');
      expect(numbersIn(scan.bodyEn), containsAll(<int>{18, 20, 6, 21}));
      expect(scan.bodyEn.toLowerCase(), contains('not late'));
      expect(numbersIn(scan.bodyAr), containsAll(<int>{18, 20, 6, 21}));
      expect(scan.bodyAr, contains('ليس متأخراً'));
    });

    test('the Arabic line carries the same weeks as the English one', () {
      for (final item in prenatalChecklist) {
        // A zero is the one number Arabic does not carry: "18 weeks and 0 days"
        // is written as week 18, so the Arabic has every number the English has
        // except the zero that phrase adds.
        expect(
          numbersIn('${item.labelAr} ${item.bodyAr}'),
          numbersIn('${item.labelEn} ${item.bodyEn}')
              .where((number) => number != 0)
              .toSet(),
          reason: '${item.id} says one thing in English and another in Arabic',
        );
      }
    });
  });

  group('the calculator says what the appointments list says', () {
    test('the schedule and the list name the same items', () {
      final ids = prenatalChecklist.map((item) => item.id).toList();
      final scheduled = antenatalSchedule.map((entry) => entry.id).toList();
      expect(scheduled.toSet(), ids.toSet());
      expect(scheduled.length, ids.length,
          reason: 'an item must not be scheduled twice');
    });

    test('the weeks in the schedule are the weeks written in each line', () {
      for (final entry in antenatalSchedule) {
        final item = checkItemFor(entry.id)!;
        final numbers = numbersIn('${item.labelEn} ${item.bodyEn}');
        if (entry.startWeek == null) {
          expect(numbers, isEmpty,
              reason: '${entry.id} is scheduled with no week, but its line '
                  'names a week');
          continue;
        }
        expect(numbers, contains(entry.startWeek));
        if (entry.endWeek != null && entry.endWeek != entry.startWeek) {
          expect(numbers, contains(entry.endWeek));
        }
      }
    });

    test('the two lines the sources give no week for carry no date', () {
      final undated = antenatalSchedule
          .where((entry) => entry.startWeek == null)
          .map((entry) => entry.id)
          .toSet();
      expect(undated, undatedInSource);
    });
  });

  group('the dates', () {
    final due = DateTime(2026, 10, 8);

    test('week 1 is the first day of the last period', () {
      final dated = datedAppointments(due);
      final booking = dated.firstWhere((row) => row.schedule.id == 'booking');
      expect(booking.first, DateTime(2026, 3, 12),
          reason: 'the booking appointment is due by week 10');
      expect(booking.last, DateTime(2026, 3, 18));
    });

    test('a range is the first day of the first week to the last of the last',
        () {
      final dated = datedAppointments(due);
      final anatomy =
          dated.firstWhere((row) => row.schedule.id == 'anatomyScan');
      expect(anatomy.first, DateTime(2026, 5, 7));
      expect(anatomy.last, DateTime(2026, 5, 27));
    });

    test('a single-week line is one date, not a week of dates', () {
      final dated = datedAppointments(due);
      final rhogam = dated.firstWhere((row) => row.schedule.id == 'rhogam');
      expect(rhogam.first, DateTime(2026, 7, 16));
      expect(rhogam.last, DateTime(2026, 7, 22));
    });

    test('the last two weeks each keep their own seven days', () {
      // Week 41 used to be clamped to the due date, which collapsed it onto a
      // day week 40 already covered: the list promised a visit at 41 weeks and
      // the page could never show it. Both weeks now run their own course, and
      // 41 opens on the due date.
      final dated = datedAppointments(due);
      final week40 = dated.firstWhere((row) => row.schedule.id == 'visit40');
      final week41 = dated.firstWhere((row) => row.schedule.id == 'visit41');
      expect(week40.first, due);
      expect(week40.last, due.add(const Duration(days: 6)));
      expect(week41.first, due.add(const Duration(days: 7)));
      expect(week41.last, due.add(const Duration(days: 13)));
    });

    test('a due date in a leap year does not shift the schedule', () {
      // From a last period on 29 February 2028: due 5 December 2028.
      final leap = DateTime(2028, 12, 5);
      final dated = datedAppointments(leap);
      final booking = dated.firstWhere((row) => row.schedule.id == 'booking');
      expect(booking.first, DateTime(2028, 5, 9));
      expect(booking.last, DateTime(2028, 5, 15));
      final dating = dated.firstWhere((row) => row.schedule.id == 'datingScan');
      expect(dating.first, DateTime(2028, 5, 16));
      expect(dating.last, DateTime(2028, 6, 12),
          reason: 'the last day of week 14, six days after it opens');
    });

    test('a line with no week carries no date', () {
      final dated = datedAppointments(due);
      for (final id in undatedInSource) {
        final row = dated.firstWhere((entry) => entry.schedule.id == id);
        expect(row.dated, isFalse);
        expect(row.first, isNull);
        expect(row.last, isNull);
      }
    });
  });

  group('where today sits in a window', () {
    final due = DateTime(2026, 10, 8);
    final dated = datedAppointments(due);
    DatedAppointment byId(String id) =>
        dated.firstWhere((entry) => entry.schedule.id == id);

    test('both ends are inside, and the day either side is not', () {
      final tdap = byId('tdap');
      expect(windowState(tdap, tdap.first!.subtract(const Duration(days: 1))),
          WindowState.before);
      expect(windowState(tdap, tdap.first!), WindowState.open);
      expect(windowState(tdap, tdap.last!.subtract(const Duration(days: 1))),
          WindowState.open);
      expect(windowState(tdap, tdap.last!), WindowState.lastDay);
      expect(windowState(tdap, tdap.last!.add(const Duration(days: 1))),
          WindowState.past);
    });

    test('the last day is the last day, and it is still the next one', () {
      final tdap = byId('tdap');
      expect(nextAppointment(dated, tdap.last!)!.schedule.id, 'tdap',
          reason: 'on the last day she is inside it, not past it');
    });

    test('week 41 keeps its own week instead of collapsing onto the birth', () {
      final v40 = byId('visit40');
      final v41 = byId('visit41');
      expect(v41.first, v40.last!.add(const Duration(days: 1)),
          reason: 'the two weeks sit next to each other, not on top');
      expect(v41.last!.difference(v41.first!).inDays, 6,
          reason: 'a week is seven days, including the last one in the list');
      // At 41 weeks the line is reachable rather than lost behind week 40.
      final at41 = v41.first!.add(const Duration(days: 3));
      expect(nextAppointment(dated, at41)!.schedule.id, 'visit41');
      expect(windowState(v41, at41), WindowState.open);
    });
  });

  group('which one is next', () {
    final due = DateTime(2026, 10, 8);
    final dated = datedAppointments(due);

    test('the first one still ahead is the next one', () {
      expect(nextAppointment(dated, DateTime(2026, 1, 20))!.schedule.id,
          'booking');
      expect(nextAppointment(dated, DateTime(2026, 3, 1))!.schedule.id,
          'booking',
          reason: 'the booking window is still open on 1 March');
      expect(nextAppointment(dated, DateTime(2026, 3, 19))!.schedule.id,
          'datingScan',
          reason: 'the booking window has closed by then');
    });

    test('the next one includes a window that has already opened', () {
      expect(nextAppointment(dated, DateTime(2026, 3, 13))!.schedule.id,
          'booking',
          reason: 'a window that opened yesterday is still the next one');
    });

    test('past every date there is no next one', () {
      expect(nextAppointment(dated, DateTime(2027, 1, 1)), isNull);
    });
  });
}
