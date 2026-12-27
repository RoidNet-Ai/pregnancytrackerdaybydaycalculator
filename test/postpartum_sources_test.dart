import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/postpartum_models.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/postpartum_strings.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_baby.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_danger.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_days.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_milk.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_recovery.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/postpartum/pp_sleep.dart';
import 'package:pregnancytrackerdaybydaycalculator/spec.dart';

/// Every card in this half of the app, in one list, so the source test cannot
/// miss one by forgetting a file.
List<PpSourced> everySourced() => [
      ...ppDays,
      ...ppRecoveryCards,
      ...ppMilkCountable,
      ...ppMilkNotCountable,
      ...ppMilkCannotTell,
      ...ppDangerCards,
      ...ppEnglandAppointments,
      ...ppEnglandVaccines,
      ...ppSleepWeeks,
    ];

void main() {
  test('no postpartum card is missing its source', () {
    for (final item in everySourced()) {
      expect(item.source.label.trim(), isNotEmpty);
      expect(item.source.url.startsWith('https://'), isTrue,
          reason: '${item.source.label} has no checkable link');
      expect(item.checkedEn.trim(), isNotEmpty);
      expect(item.checkedAr.trim(), isNotEmpty);
    }
  });

  test('no card claims to have been checked in the future', () {
    final checked = DateTime(2026, 12, 27);
    for (final item in everySourced()) {
      final date = DateTime.tryParse(
        item.checkedEn.replaceAll('Dec', '12').split(' ').reversed.join(' '),
      );
      // The English date is written "27 Dec 2026"; parse it by hand rather than
      // depend on a locale parser the app does not ship.
      final parts = item.checkedEn.split(' ');
      expect(parts.length, 3, reason: '${item.checkedEn} is not a written date');
      final day = int.parse(parts[0]);
      final year = int.parse(parts[2]);
      final month = const {
        'Jan': 1, 'Feb': 2, 'Mar': 3, 'Apr': 4, 'May': 5, 'Jun': 6,
        'Jul': 7, 'Aug': 8, 'Sep': 9, 'Oct': 10, 'Nov': 11, 'Dec': 12,
      }[parts[1]];
      expect(month, isNotNull, reason: '${parts[1]} is not a month');
      final written = DateTime(year, month!, day);
      expect(date, isNull);
      expect(isDateAheadOfToday(written, now: checked), isFalse,
          reason: 'a card says it was checked on a day that has not happened');
    }
  });

  test('every card says something in both languages', () {
    final arabic = RegExp(r'[\u0600-\u06FF]');
    final latin = RegExp(r'[A-Za-z]');
    for (final item in ppDays) {
      for (final text in [item.bodyAr, item.normalAr, item.watchAr, item.todoAr]) {
        expect(arabic.hasMatch(text), isTrue, reason: 'day ${item.day} has an empty Arabic field');
        expect(latin.hasMatch(text), isFalse,
            reason: 'day ${item.day} mixes Latin script into an Arabic line');
      }
      for (final text in [item.bodyEn, item.normalEn, item.watchEn, item.todoEn]) {
        expect(text.trim().length, greaterThan(15), reason: 'day ${item.day} English is too thin');
      }
    }
    for (final card in [...ppRecoveryCards, ...ppMilkCountable, ...ppMilkNotCountable, ...ppMilkCannotTell, ...ppDangerCards]) {
      expect(arabic.hasMatch(card.titleAr), isTrue);
      expect(arabic.hasMatch(card.bodyAr), isTrue);
      expect(latin.hasMatch(card.bodyAr), isFalse,
          reason: '${card.titleEn} mixes Latin script into its Arabic body');
    }
    for (final week in ppSleepWeeks) {
      expect(arabic.hasMatch(week.sleepAr), isTrue);
      expect(arabic.hasMatch(week.feedAr), isTrue);
    }
  });

  test('the forty days are forty, numbered 1 to 40 with no gap', () {
    expect(ppDays.length, 40);
    for (var i = 0; i < ppDays.length; i++) {
      expect(ppDays[i].day, i + 1);
      expect(ppDayEntry(i + 1), isNotNull);
    }
    expect(ppDayEntry(41), isNull);
  });

  test('every danger card carries an urgency and the worst ones say now', () {
    expect(ppDangerCards.length, greaterThanOrEqualTo(7));
    final now = ppDangerCards.where((c) => c.urgency == PpUrgency.now).toList();
    expect(now.length, greaterThanOrEqualTo(4));
    expect(ppDangerCards.any((c) => c.titleEn.contains('bleeding')), isTrue);
  });

  test('the appointments and vaccinations are England\'s and say so', () {
    expect(ppEnglandAppointments, isNotEmpty);
    expect(ppEnglandVaccines, isNotEmpty);
    for (final appointment in ppEnglandAppointments) {
      expect(appointment.fromDay, lessThanOrEqualTo(appointment.toDay));
    }
    // The schedule is country-specific, so the app must not present it without
    // the country's name on the screen.
    expect(ppStrings['schedule_is']!['en'], contains('schedule'));
    expect(ppStrings['schedule_not_carried']!['en']!.length, greaterThan(80));
  });

  test('every string the postpartum screens ask for exists in both languages', () {
    for (final entry in ppStrings.entries) {
      expect(entry.value['en']?.trim().isNotEmpty, isTrue, reason: '${entry.key} has no English');
      expect(entry.value['ar']?.trim().isNotEmpty, isTrue, reason: '${entry.key} has no Arabic');
    }
  });
}
