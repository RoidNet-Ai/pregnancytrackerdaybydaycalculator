import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/calculators/gestation_math.dart';
import 'package:pregnancytrackerdaybydaycalculator/features/signature/gestation.dart';

void main() {
  final due = DateTime(2026, 10, 8);

  test('week 1 opens at one week pregnant, and week 40 opens on the due date',
      () {
    // Week N is N completed weeks, which is what the week pages print and what
    // the appointments list means by "weeks 11 to 14". The old count put week 1
    // on the first day of the last period and dated every window a week early.
    expect(weekStartDate(due, 1), DateTime(2026, 1, 8));
    expect(weekStartDate(due, 40), due);
    expect(weekStartDate(due, 41), due.add(const Duration(days: 7)));
  });

  test('the three trimesters are dated from the due date', () {
    final spans = trimesterSpans(due);
    expect(spans.length, 3);

    expect(spans[0].which, CalTrimester.first);
    expect(spans[0].start, DateTime(2026, 1, 8));
    expect(spans[0].end, DateTime(2026, 4, 1),
        reason: 'the first trimester ends on the last day of week 12');

    expect(spans[1].which, CalTrimester.second);
    expect(spans[1].start, DateTime(2026, 4, 2));
    expect(spans[1].end, DateTime(2026, 7, 15));

    expect(spans[2].which, CalTrimester.third);
    expect(spans[2].start, DateTime(2026, 7, 16));
    expect(spans[2].end, isNull, reason: 'the third trimester runs to the birth');
  });

  test('the reference view and the app count the same week, every day', () {
    // The one thing this screen must never do is disagree with the home card
    // about which week it is, so the two are compared day by day rather than at
    // a couple of points.
    for (var days = -7; days <= 300; days++) {
      final now = DateTime(2026, 1, 1).add(Duration(days: days));
      final view = gestationAt(dueDate: due, now: now);
      expect(view.weeks, weeksPregnant(dueDate: due, now: now),
          reason: 'week disagrees on $now');
      expect(view.daysLeft, daysToDue(dueDate: due, now: now));
      expect(view.days, inInclusiveRange(0, 6));
    }
  });

  test('the week and day read as a sentence in both languages', () {
    final view = gestationAt(dueDate: due, now: DateTime(2026, 3, 1));
    expect(view.label('en'), 'Week 8 day 3');
    expect(view.label('ar'), 'الأسبوع 8 واليوم 3');
  });

  test('a leap year keeps the trimester dates on the right days', () {
    // Due 5 December 2028, from a last period on 29 February.
    final leap = DateTime(2028, 12, 5);
    expect(weekStartDate(leap, 1), DateTime(2028, 3, 7));
    final spans = trimesterSpans(leap);
    expect(spans[0].start, DateTime(2028, 3, 7));
    expect(spans[0].end, spans[0].start.add(const Duration(days: 83)),
        reason: 'twelve weeks and six days after the first day');
    expect(spans[1].start, spans[0].end!.add(const Duration(days: 1)));
    expect(spans[2].start, spans[1].end!.add(const Duration(days: 1)));
  });
}
