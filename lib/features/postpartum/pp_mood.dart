/// The mood checks: a short one at two weeks, a short one at six weeks, and a
/// lighter one she can take on any day.
///
/// Three rules shape this file.
///
/// It does not diagnose. A score is a reason to talk to a person, never a
/// label, and the result text says so in the same breath as the number.
///
/// The question about harming herself or the baby is not weighted into the
/// total and cannot be outvoted by a low score. Any answer above "not at all"
/// is its own result, because a total that averages a suicidal thought against
/// eight comfortable ones is a total that hides it.
///
/// The questions are this app's own, not a copy of a clinical questionnaire.
/// The Edinburgh scale and the Whooley questions belong to the people who wrote
/// them, and a score computed from a copied instrument would be a score the app
/// has no right to present. What the app can honestly do is ask plainly, and
/// point to the person who will use the real instrument.
library;

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// One question, with the four answers both checks share.
class PpMoodQuestion {
  const PpMoodQuestion(this.key, this.en, this.ar);

  final String key;
  final String en;
  final String ar;

  String text(String lang) => lang == 'ar' ? ar : en;
}

/// The check at two weeks and at six weeks: six questions, each answered 0 to
/// 3, so the total runs 0 to 18.
const List<PpMoodQuestion> ppMoodCheck = [
  PpMoodQuestion(
    'low',
    'In the last seven days, have you felt low or hopeless?',
    'في الأيام السبعة الماضية، هل شعرت بانخفاض المزاج أو باليأس؟',
  ),
  PpMoodQuestion(
    'enjoy',
    'Have you found it hard to enjoy anything?',
    'هل صعب عليك أن تستمتعي بأي شيء؟',
  ),
  PpMoodQuestion(
    'anxious',
    'Have you felt anxious, tense or frightened without a clear reason?',
    'هل شعرت بالقلق أو التوتر أو الخوف دون سبب واضح؟',
  ),
  PpMoodQuestion(
    'sleep',
    'Have you been unable to sleep even when the baby was sleeping?',
    'هل تعذر عليك النوم حتى حين كان الطفل نائماً؟',
  ),
  PpMoodQuestion(
    'cope',
    'Have you felt unable to cope with the day?',
    'هل شعرت أنك لا تستطيعين التعامل مع يومك؟',
  ),
  PpMoodQuestion(
    'harm',
    'Have you had thoughts of harming yourself or your baby?',
    'هل خطرت لك أفكار بإيذاء نفسك أو طفلك؟',
  ),
];

/// The check for any day: three questions, so it takes a minute and she will
/// actually take it.
const List<PpMoodQuestion> ppMoodDaily = [
  PpMoodQuestion(
    'today',
    'Today, have you felt low or hopeless?',
    'اليوم، هل شعرت بانخفاض المزاج أو باليأس؟',
  ),
  PpMoodQuestion(
    'today_cope',
    'Today, have you felt unable to cope?',
    'اليوم، هل شعرت أنك لا تستطيعين التعامل؟',
  ),
  PpMoodQuestion(
    'today_harm',
    'Today, have you had thoughts of harming yourself or your baby?',
    'اليوم، هل خطرت لك أفكار بإيذاء نفسك أو طفلك؟',
  ),
];

/// What the answers call for. [none] is not "you are well": it is "nothing in
/// these answers asks for action today".
enum PpMoodBand { none, soon, today }

class PpMoodResult {
  const PpMoodResult({
    required this.total,
    required this.band,
    required this.harm,
  });

  final int total;
  final PpMoodBand band;

  /// True when the question about harm was answered above "not at all". It
  /// sets the band to [PpMoodBand.today] on its own, whatever the total says.
  final bool harm;
}

/// The key of the question about harm, in both checks.
const String ppMoodHarmKey = 'harm';
const String ppMoodDailyHarmKey = 'today_harm';

/// Scores the six-question check. Answers are 0 to 3 in the order of
/// [ppMoodCheck].
///
/// The edges are the whole point, so they are stated once, here: 5 or less
/// asks nothing of her; 6 to 11 asks her to speak to someone in the next few
/// days; 12 or more asks her to speak to someone today. A harm answer above
/// zero overrides all three.
PpMoodResult ppScoreMood(List<int> answers) {
  assert(answers.length == ppMoodCheck.length);
  var total = 0;
  for (final a in answers) {
    total += a.clamp(0, 3);
  }
  final harm = answers[5] > 0;
  if (harm) {
    return PpMoodResult(total: total, band: PpMoodBand.today, harm: true);
  }
  final band = total >= 12
      ? PpMoodBand.today
      : (total >= 6 ? PpMoodBand.soon : PpMoodBand.none);
  return PpMoodResult(total: total, band: band, harm: false);
}

/// Scores the three-question daily check: 0 to 9, with the edges at 3 and 6.
PpMoodResult ppScoreDailyMood(List<int> answers) {
  assert(answers.length == ppMoodDaily.length);
  var total = 0;
  for (final a in answers) {
    total += a.clamp(0, 3);
  }
  final harm = answers[2] > 0;
  if (harm) {
    return PpMoodResult(total: total, band: PpMoodBand.today, harm: true);
  }
  final band = total >= 6
      ? PpMoodBand.today
      : (total >= 3 ? PpMoodBand.soon : PpMoodBand.none);
  return PpMoodResult(total: total, band: band, harm: false);
}

/// One saved result, so the six-week check can say what the two-week one said.
class PpMoodRecord {
  const PpMoodRecord({
    required this.at,
    required this.kind,
    required this.total,
    required this.band,
    required this.harm,
  });

  /// 'two_week', 'six_week' or 'daily'.
  final String kind;
  final DateTime at;
  final int total;
  final PpMoodBand band;
  final bool harm;

  Map<String, Object?> toJson() => {
        'at': at.toIso8601String(),
        'kind': kind,
        'total': total,
        'band': band.name,
        'harm': harm,
      };

  static PpMoodRecord? fromJson(Map<String, Object?> json) {
    final at = json['at'];
    final kind = json['kind'];
    final total = json['total'];
    if (at is! String || kind is! String || total is! int) return null;
    final parsed = DateTime.tryParse(at);
    if (parsed == null) return null;
    return PpMoodRecord(
      at: parsed,
      kind: kind,
      total: total,
      band: PpMoodBand.values.firstWhere(
        (b) => b.name == json['band'],
        orElse: () => PpMoodBand.none,
      ),
      harm: json['harm'] == true,
    );
  }
}

/// The saved checks, kept apart from the feed log.
class PpMoodStore {
  PpMoodStore([SharedPreferences? prefs]) : _prefs = prefs;

  static const String key = 'pp_mood_v1';

  SharedPreferences? _prefs;

  Future<List<PpMoodRecord>> load() async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    final Object? decoded = jsonDecode(raw);
    if (decoded is! List) return [];
    final out = <PpMoodRecord>[];
    for (final item in decoded) {
      if (item is! Map) continue;
      final record = PpMoodRecord.fromJson(Map<String, Object?>.from(item));
      if (record != null) out.add(record);
    }
    out.sort((a, b) => b.at.compareTo(a.at));
    return out;
  }

  Future<void> add(PpMoodRecord record) async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    final existing = await load();
    await prefs.setString(
      key,
      jsonEncode([record, ...existing].map((r) => r.toJson()).toList()),
    );
  }
}
