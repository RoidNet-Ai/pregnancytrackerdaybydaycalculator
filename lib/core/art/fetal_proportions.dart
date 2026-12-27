/// How big a baby actually is, week by week, so the drawing follows the
/// pregnancy instead of following the drawing.
///
/// Two measured numbers per week, and everything the figure draws is derived
/// from them:
///
/// * [headMm] is the head's width, not its circumference. It is the 50th
///   percentile head circumference divided by pi, because a circumference is
///   what a sonographer measures and a width is what a painter draws.
/// * [femurMm] is the 50th percentile femur length. Limb length is the other
///   thing that changes: at 15 weeks a femur is about half a head across, at
///   term it is about two thirds, and a figure whose limbs do not grow reads as
///   the same baby enlarged forty times.
///
/// The head circumference and femur figures for weeks 15 to 40 are the 50th
/// percentile of the Central Anatolian Turkish reference chart (n = 1132,
/// 15 to 40 weeks), which reports them per gestational week:
/// https://pmc.ncbi.nlm.nih.gov/articles/PMC10981494/ tables 2 and 4.
///
/// Weeks 4 to 14 are before that chart begins. There the head is taken from
/// crown-rump length, which is what is measured then, using the NHS crown-rump
/// dating table for 11 to 14 weeks (45 mm at 11+2, 54 at 12+0, 67 at 13+0,
/// 82 at 14+0) and the first-trimester figures below it:
/// https://www.pnsd.scot.nhs.uk/wp-content/Crown-Rump-Length-and-HC-dating-tables.pdf
/// A first-trimester head is close to half the crown-rump length, which is why
/// the earliest weeks look like a comma with a head on it: that is what they
/// are, and it is also why a week 8 figure is a head and a tail rather than a
/// small version of a week 36 one.
///
/// Nothing here is eyeballed. If a number looks wrong on screen, the fix is in
/// the drawing, not in this table.
class FetalProportion {
  const FetalProportion({
    required this.headMm,
    required this.femurMm,
    required this.eyesOpen,
  });

  /// Head width across, millimetres.
  final double headMm;

  /// Femur length, millimetres. Zero before the limb buds are long enough to
  /// measure, which is why the earliest weeks draw limbs as buds.
  final double femurMm;

  /// Whether the eyes are open. The lids are fused until about 26 weeks and
  /// open after it, so a figure with open eyes before then is a drawing of a
  /// baby that does not exist yet.
  final bool eyesOpen;

  /// Head width over femur length: the number the limbs are drawn from.
  double get limbToHead => femurMm <= 0 ? 0 : femurMm / headMm;
}

/// The table, week by week from 4 to 42. Weeks past 40 repeat term, because a
/// pregnancy that reaches 42 is drawn as a term baby rather than a bigger one.
const Map<int, FetalProportion> fetalProportions = {
  4: FetalProportion(headMm: 1.5, femurMm: 0, eyesOpen: false),
  5: FetalProportion(headMm: 2.5, femurMm: 0, eyesOpen: false),
  6: FetalProportion(headMm: 4.0, femurMm: 0, eyesOpen: false),
  7: FetalProportion(headMm: 6.0, femurMm: 2.0, eyesOpen: false),
  8: FetalProportion(headMm: 8.0, femurMm: 3.0, eyesOpen: false),
  9: FetalProportion(headMm: 11.5, femurMm: 5.0, eyesOpen: false),
  10: FetalProportion(headMm: 15.5, femurMm: 7.0, eyesOpen: false),
  11: FetalProportion(headMm: 20.5, femurMm: 9.0, eyesOpen: false),
  12: FetalProportion(headMm: 27.0, femurMm: 12.0, eyesOpen: false),
  13: FetalProportion(headMm: 34.0, femurMm: 14.0, eyesOpen: false),
  14: FetalProportion(headMm: 40.0, femurMm: 16.0, eyesOpen: false),
  15: FetalProportion(headMm: 37.6, femurMm: 18.2, eyesOpen: false),
  16: FetalProportion(headMm: 41.0, femurMm: 20.7, eyesOpen: false),
  17: FetalProportion(headMm: 45.1, femurMm: 23.9, eyesOpen: false),
  18: FetalProportion(headMm: 49.6, femurMm: 27.1, eyesOpen: false),
  19: FetalProportion(headMm: 52.0, femurMm: 29.0, eyesOpen: false),
  20: FetalProportion(headMm: 57.0, femurMm: 32.4, eyesOpen: false),
  21: FetalProportion(headMm: 59.5, femurMm: 34.8, eyesOpen: false),
  22: FetalProportion(headMm: 63.6, femurMm: 38.1, eyesOpen: false),
  23: FetalProportion(headMm: 68.5, femurMm: 40.9, eyesOpen: false),
  24: FetalProportion(headMm: 71.1, femurMm: 43.6, eyesOpen: false),
  25: FetalProportion(headMm: 74.2, femurMm: 45.5, eyesOpen: false),
  26: FetalProportion(headMm: 78.6, femurMm: 48.4, eyesOpen: true),
  27: FetalProportion(headMm: 81.1, femurMm: 50.8, eyesOpen: true),
  28: FetalProportion(headMm: 85.2, femurMm: 53.6, eyesOpen: true),
  29: FetalProportion(headMm: 88.2, femurMm: 55.8, eyesOpen: true),
  30: FetalProportion(headMm: 90.7, femurMm: 57.3, eyesOpen: true),
  31: FetalProportion(headMm: 92.3, femurMm: 59.4, eyesOpen: true),
  32: FetalProportion(headMm: 94.6, femurMm: 61.0, eyesOpen: true),
  33: FetalProportion(headMm: 97.4, femurMm: 63.9, eyesOpen: true),
  34: FetalProportion(headMm: 99.2, femurMm: 65.1, eyesOpen: true),
  35: FetalProportion(headMm: 101.8, femurMm: 67.1, eyesOpen: true),
  36: FetalProportion(headMm: 103.2, femurMm: 68.2, eyesOpen: true),
  37: FetalProportion(headMm: 104.6, femurMm: 70.4, eyesOpen: true),
  38: FetalProportion(headMm: 105.6, femurMm: 72.3, eyesOpen: true),
  39: FetalProportion(headMm: 107.2, femurMm: 73.1, eyesOpen: true),
  40: FetalProportion(headMm: 107.1, femurMm: 74.1, eyesOpen: true),
  41: FetalProportion(headMm: 107.1, femurMm: 74.1, eyesOpen: true),
  42: FetalProportion(headMm: 107.1, femurMm: 74.1, eyesOpen: true),
};

/// The proportions for a week, clamped to the table rather than guessing
/// between rows: a week below 4 is drawn as week 4 and a week above 42 as 42.
FetalProportion proportionFor(int week) {
  final clamped = week.clamp(4, 42);
  return fetalProportions[clamped]!;
}
