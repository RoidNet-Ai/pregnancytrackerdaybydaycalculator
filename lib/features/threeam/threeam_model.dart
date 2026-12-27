import '../../data/app_spec.dart';
import '../../spec.dart';

/// The shape of the 3am answer: a curated index, not a chat box.
///
/// There is no model here and nothing is generated. Every entry is written,
/// sourced and dated the way the app's week cards are, and an entry that
/// cannot name its page does not exist. That is the whole difference between
/// this and the forum or the chat box the big trackers offer at three in the
/// morning: a woman picks a question a woman actually asks, and reads three
/// short answers in a fixed order.
///
/// The order is the promise:
///   1. what it usually is,
///   2. what to do tonight,
///   3. when to call.
/// The third is the app's own danger cards where they cover the same ground,
/// so the rule set is written once, in `spec.redFlags`, and read here.

/// Which half of the plan an entry belongs to.
///
/// The app already runs through a birth: the weeks before it and the twelve
/// after it. An entry carries the same split, so the index can put her own
/// half first without asking her a question at 3am.
enum ThreeAmStage { pregnancy, afterBirth }

/// How soon the answer is "call".
///
/// Four levels, and no fifth: an entry either needs the emergency number, the
/// maternity unit now, a call today, or a mention at the next appointment.
/// A level is never inferred on screen; it is written on the entry, because a
/// screen that worked out its own urgency would be diagnosing.
enum CallLevel { emergency, maternityNow, today, nextVisit }

/// How insistent a level is, smallest first. Used to compare an entry's level
/// with the level a reused card states, so the screen can tell a stronger rule
/// from a weaker one instead of showing both.
int callLevelRank(CallLevel level) => switch (level) {
      CallLevel.emergency => 0,
      CallLevel.maternityNow => 1,
      CallLevel.today => 2,
      CallLevel.nextVisit => 3,
    };

/// The danger cards the app already carries, named here so an entry can point
/// at one instead of repeating its words.
///
/// The id is a pointer, not a copy: [redFlagCard] finds the card in
/// `spec.redFlags` by the English title below, and the screen prints that
/// card's own title and body. If the card is reworded, the content test goes
/// red rather than the app quietly showing two versions of the same rule.
enum RedFlagId { bleeding, movements, headacheSwelling, watersFever, abdominalPain }

/// The exact titles of the cards in `spec.redFlags` that this feature reuses.
const Map<RedFlagId, String> redFlagTitles = {
  RedFlagId.bleeding: 'Bleeding from the vagina',
  RedFlagId.movements: 'Your baby is moving less than usual',
  RedFlagId.headacheSwelling:
      'A severe headache, flashing lights or sudden swelling',
  RedFlagId.watersFever: 'Waters breaking, or a fever',
  RedFlagId.abdominalPain: 'Severe abdominal pain',
};

/// The danger card for [id], found in [flags], or null when it is not there.
///
/// A plain loop rather than a package helper, so the lookup is the same in a
/// test as in the app and the missing case is visible at the call site.
Item? redFlagCard(RedFlagId id, List<Item> flags) {
  final title = redFlagTitles[id];
  if (title == null) return null;
  for (final item in flags) {
    if (item.titleEn == title) return item;
  }
  return null;
}

/// The same lookup against the app's own list.
Item? redFlagFor(RedFlagId id) => redFlagCard(id, spec.redFlags);

/// One question, with its three answers and the page they came from.
///
/// Each of the three answers is a short list of lines rather than a paragraph:
/// the owner's rule is that text past a few lines splits, and at 3am on a phone
/// a wall of words is the thing that stops her reading. One line is one
/// sentence, and the screen gives each line its own gap.
class ThreeAmEntry {
  const ThreeAmEntry({
    required this.id,
    required this.stage,
    required this.questionEn,
    required this.questionAr,
    required this.usuallyEn,
    required this.usuallyAr,
    required this.tonightEn,
    required this.tonightAr,
    required this.level,
    required this.callEn,
    required this.callAr,
    required this.source,
    this.alsoSource,
    this.cardLevel,
    this.checkedEn = '27 Dec 2026',
    this.checkedAr = '27 ديسمبر 2026',
    this.redFlag,
    this.keywordsEn = const [],
    this.keywordsAr = const [],
  });

  /// Stable across languages and releases: it is what a route carries.
  final String id;
  final ThreeAmStage stage;

  /// The question in her words, not the clinical name. The clinical name lives
  /// in [keywords] so search finds it either way.
  final String questionEn;
  final String questionAr;

  final List<String> usuallyEn;
  final List<String> usuallyAr;
  final List<String> tonightEn;
  final List<String> tonightAr;
  final CallLevel level;
  final List<String> callEn;
  final List<String> callAr;

  final Source source;

  /// The second page behind the same card, when there is one.
  ///
  /// Red-flag content has two documents behind it by nature: the page that
  /// names the symptom and says who to call about it, and the page that says
  /// how loud to shout when it is an emergency. They are often not the same
  /// page, and a card with one source slot had to choose which of the two to
  /// leave uncited. One extra field, rendered under the first, is the whole of
  /// the change: no list, no precedence, no merge.
  final Source? alsoSource;

  /// The day the page above was read. On the screen, beside the source.
  final String checkedEn;
  final String checkedAr;

  /// The app's own danger card, when one covers this ground.
  final RedFlagId? redFlag;

  /// The level the reused card itself states, in its own words.
  ///
  /// A card is written to stand alone, so its sentence carries its own urgency
  /// ("call today", "straight away, day or night"). On this screen the entry
  /// has already stated one level, and two levels for one symptom is the one
  /// thing a frightened woman must never have to reconcile. So the card
  /// declares what it says, and where it says something softer than the entry
  /// the screen prints its name and one sentence that says so, rather than two
  /// answers. Where it agrees, the card's own words are printed in full.
  final CallLevel? cardLevel;

  /// Other words for the same thing, so search finds it by the name she knows.
  final List<String> keywordsEn;
  final List<String> keywordsAr;

  String question(String lang) => lang == 'ar' ? questionAr : questionEn;
  List<String> usually(String lang) => lang == 'ar' ? usuallyAr : usuallyEn;
  List<String> tonight(String lang) => lang == 'ar' ? tonightAr : tonightEn;
  List<String> call(String lang) => lang == 'ar' ? callAr : callEn;
  String checked(String lang) => lang == 'ar' ? checkedAr : checkedEn;
}

/// The number to call, and the country those numbers belong to.
///
/// The app's clinical guidance is England's and it says so on the about page
/// and on every week page, so the numbers are England's too: 999 for an
/// emergency and 111 when she is not sure. There is no country setting in this
/// app, so this does not pretend to know where she is: it names the country the
/// numbers are for, and every screen that shows them also says what to do if
/// she is somewhere else. A default that silently stood in for a country she
/// never chose would be exactly the missing input the owner's rules forbid.
class EmergencyNumbers {
  const EmergencyNumbers({
    required this.countryEn,
    required this.countryAr,
    required this.emergency,
    required this.urgent,
  });

  final String countryEn;
  final String countryAr;

  /// The number for an emergency: 999 in England.
  final String emergency;

  /// The number when it is urgent but not an emergency: 111 in England.
  final String urgent;

  String country(String lang) => lang == 'ar' ? countryAr : countryEn;
}

/// The numbers the app's own guidance belongs to.
const EmergencyNumbers appEmergency = EmergencyNumbers(
  countryEn: 'England',
  countryAr: 'إنكلترا',
  emergency: '999',
  urgent: '111',
);
