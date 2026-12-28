import 'package:material_ui/material_ui.dart';

/// Whether a date-only value is ahead of the reader's today by more than a day.
///
/// A reviewed-on date is a calendar date, not a moment. The runner that checks
/// it has its own clock and its own timezone, and a runner twelve hours behind
/// the person who wrote the date sees yesterday: on a UTC machine at 23:56 on
/// 19 December, a reviewed-on date of 20 December is a few minutes in the
/// future and the check went red for a date that is right in Istanbul.
///
/// One day of slack covers every timezone there is, from UTC-12 to UTC+14, and
/// still catches a date typed a week ahead. Pass [now] to pin the check.
bool isDateAheadOfToday(DateTime value, {DateTime? now}) {
  final today = now ?? DateTime.now();
  final todayDate = DateTime(today.year, today.month, today.day);
  final latestAllowed = todayDate.add(const Duration(days: 1));
  return DateTime(value.year, value.month, value.day).isAfter(latestAllowed);
}

enum FieldKind { scale, number, text, choice }

class Source {
  const Source(this.label, this.url,
      {this.labelAr = '', this.checkedEn = '', this.checkedAr = ''});
  final String label;
  final String url;

  /// The body's name in Arabic, when it has one people recognise. Empty means
  /// the Arabic screens name the body from its domain instead of printing an
  /// English sentence in the middle of an Arabic page.
  final String labelAr;

  /// The day this page was last read and confirmed to still say what it is
  /// cited for, and empty when nobody has read it since the field existed.
  ///
  /// The date belongs to the page, not to a claim drawn from it: a page that
  /// supports six cards is read once and all six are dated by it, and when it
  /// changes all six go stale together because they were all resting on the
  /// same thing. That is why it lives here and not on [Item], and why a week
  /// card keeps its own pair - a week card can cite several pages, so the card
  /// is the unit a reader sees and the page is the unit that gets read.
  ///
  /// Empty is not a failure: it is the truthful state of a citation nobody has
  /// re-checked. Filling it without reading the page is worse than leaving it.
  final String checkedEn;
  final String checkedAr;

  String checked(String lang) => lang == 'ar' ? checkedAr : checkedEn;
  bool get isChecked => checkedEn.isNotEmpty;
}

class Item {
  const Item({
    required this.titleEn,
    required this.titleAr,
    required this.bodyEn,
    required this.bodyAr,
    this.source,
    this.now = false,
  });
  final String titleEn;
  final String titleAr;
  final String bodyEn;
  final String bodyAr;
  final Source? source;

  /// True when this entry's own words ask for a call now rather than today.
  ///
  /// Only the red flags use it, and it is read off the sentence the entry
  /// already carries - "straight away, day or night", "today, whatever the
  /// amount" - rather than from a judgement made here about who is worse off.
  /// The mark it draws adds urgency to the marked entries and takes nothing
  /// away from the others, which keep their own call instruction in the body.
  final bool now;

  String title(String lang) => lang == 'ar' ? titleAr : titleEn;
  String body(String lang) => lang == 'ar' ? bodyAr : bodyEn;
}

class Section {
  const Section({
    required this.id,
    required this.titleEn,
    required this.titleAr,
    required this.items,
    this.subtitleEn = '',
    this.subtitleAr = '',
  });
  final String id;
  final String titleEn;
  final String titleAr;
  final String subtitleEn;
  final String subtitleAr;
  final List<Item> items;

  String title(String lang) => lang == 'ar' ? titleAr : titleEn;
  String subtitle(String lang) => lang == 'ar' ? subtitleAr : subtitleEn;
}

class PlanStep {
  const PlanStep(this.titleEn, this.titleAr);
  final String titleEn;
  final String titleAr;
  String title(String lang) => lang == 'ar' ? titleAr : titleEn;
}

/// Which half of a plan a week belongs to.
///
/// A plan that runs through a birth has two halves, and the app has to know
/// which one the person is in: before the birth the week comes from the due
/// date, after it from the birth date. Deciding that from a title string would
/// break the first time a title was reworded.
enum WeekPhase { pregnancy, afterBirth }

/// The groups a week's cards are read in, in the order they are read.
///
/// `standing` is not a week's group: it holds the cards that are true whatever
/// week she is in, they live in one file, and every week renders them at the
/// foot. They are kept out of the week's own count so the count means what it
/// says, and out of the week's own file so a correction is made once rather
/// than in fifty-four copies that drift.
///
/// The order is the one the owner set: the baby, her body, the appointments,
/// what to ask, what to avoid, and then the flags for that week. It is a
/// reading order, not a ranking: the flags are last because they are the part
/// nobody wants to read first, and they are tinted so they are found in one
/// glance when they are needed.
enum CardGroup { baby, body, appointments, ask, avoid, flags, standing }

/// One idea, with its own heading, its own source and the date that source was
/// checked.
///
/// The card is the unit, not the chapter: a week with
/// forty things worth knowing gets forty cards, and the reader still meets one
/// idea at a time. Nothing goes in without a source, and the source travels
/// with the card rather than sitting in a bibliography at the foot of a
/// section, because a card that cannot name where it came from is a claim this
/// app cannot keep.
class WeekCard {
  const WeekCard({
    required this.group,
    required this.titleEn,
    required this.titleAr,
    required this.bodyEn,
    required this.bodyAr,
    required this.source,
    required this.checkedEn,
    required this.checkedAr,
    this.alsoSource,
    this.opensWeek,
    this.opensSet,
    this.opensSection,
    this.opensCheck,
    this.hiddenIn = const [],
  });

  final CardGroup group;
  final String titleEn;
  final String titleAr;
  final String bodyEn;
  final String bodyAr;
  final Source source;

  /// The second page behind a card, when one sentence comes from each.
  ///
  /// A card that gives a route to care can need two pages: the one that owns
  /// the symptom and the one that owns the number. Printing only the first
  /// leaves the number unsourced, and printing only the second loses the
  /// symptom. Two sources is the honest shape, and it is the same rule the 3am
  /// page follows.
  final Source? alsoSource;

  /// The date the source above was read, printed on the card.
  final String checkedEn;
  final String checkedAr;

  /// The week this card opens, when the card is a way in rather than a fact.
  ///
  /// One card in each early week points at the week 4 symptom set instead of
  /// repeating it. A pointer that is only a sentence sends her looking; a card
  /// that opens the page is the navigation working, and at 3am that is the
  /// difference that matters.
  final int? opensWeek;

  /// The shared set this card opens, when the card is a way in to a set that
  /// spans many weeks rather than to one week. Weeks 13 to 27 point at
  /// "second-trimester"; the third trimester gets its own.
  final String? opensSet;

  /// The guide section this card opens, by id, when the card is a way in to a
  /// page rather than a fact of its own.
  ///
  /// The whooping cough vaccine is the case that forced it: three cards in
  /// weeks 21, 22 and 23 each named the same window, and the checklist already
  /// owns that window. They now open the appointments section instead.
  final String? opensSection;

  /// The checklist line whose dates this card would otherwise restate.
  ///
  /// The card carries the id, and the page prints the checklist's own label
  /// from it. That way the number is shown, and shown from the one place that
  /// holds it, rather than copied into a card that drifts.
  final String? opensCheck;

  /// Language codes this card must not appear in.
  ///
  /// One reason so far, and it is a legal one rather than a taste one: India's
  /// PCPNDT Act restricts prenatal sex determination, so the card that tells
  /// her the scan can reveal the sex is not written into the Hindi build. The
  /// English and Arabic builds keep it, because the card is true and useful
  /// where it is lawful. A card is hidden by name here rather than the whole
  /// file being written down to the strictest market.
  final List<String> hiddenIn;

  /// Whether this card belongs in the screen the reader has open.
  bool visibleIn(String lang) => !hiddenIn.contains(lang);

  String title(String lang) => lang == 'ar' ? titleAr : titleEn;
  String body(String lang) => lang == 'ar' ? bodyAr : bodyEn;
  String checked(String lang) => lang == 'ar' ? checkedAr : checkedEn;
}

class Week {
  const Week({
    required this.titleEn,
    required this.titleAr,
    // Weeks 1 to 3 are deliberately empty and tools/gen.py writes no `steps:`
    // line for a week with none, so the field has to accept its absence. This
    // is the optional steps you approved, re-applied to set 9's model; the
    // body fields in that model are its own and were left alone.
    this.steps = const [],
    this.phase = WeekPhase.pregnancy,
    this.weekNumber = 0,
    this.sizeEn = '',
    this.sizeAr = '',
    this.developmentEn = '',
    this.developmentAr = '',
    this.symptomsEn = '',
    this.symptomsAr = '',
    this.tipEn = '',
    this.tipAr = '',
    this.bodyEn = '',
    this.bodyAr = '',
    this.cards = const [],
  });
  final String titleEn;
  final String titleAr;
  final List<PlanStep> steps;
  final WeekPhase phase;

  /// How big the baby is around this week, as a fruit or a vegetable people
  /// can picture: "a lemon", "an avocado".
  ///
  /// It is an illustration, not a measurement. No growth chart says a lemon,
  /// and a card that printed it as a fact about the baby's size would be
  /// making a claim this app cannot keep, so the screens print the note in
  /// `size_illustration` beside it. Empty means the week is not a pregnancy
  /// week: the twelve recovery weeks have no size and must not invent one.
  final String sizeEn;
  final String sizeAr;

  /// What is developing this week, what she may feel, and the week's own tip.
  ///
  /// Carried from the app that came before this one, which showed all three
  /// beside the size and whose users read them every week. The words are that
  /// app's own copy, kept because they are already the app's voice and because
  /// the people who have it open it for exactly this. Every screen that prints
  /// them prints the app's disclaimer under them: this is educational content,
  /// not medical advice, and the week card is where that is easiest to forget.
  final String developmentEn;
  final String developmentAr;
  final String symptomsEn;
  final String symptomsAr;
  final String tipEn;
  final String tipAr;

  /// What her body is doing this week: the measurable change and its cause,
  /// which is not the same thing as what she feels.
  ///
  /// Symptoms say "you may feel fluttering"; this says what is actually moving
  /// and why, which is what turns a strange sensation into an ordinary one. The
  /// two were one field in the app this content came from, and separating them
  /// is the point of the fifth field.
  final String bodyEn;
  final String bodyAr;

  /// The week in full, one idea per card.
  ///
  /// Empty on the weeks not written yet. The week page
  /// keeps its short fields either way: the cards are the depth behind the
  /// surface, not a replacement for it, so a reader who wants the week at a
  /// glance never has to walk through forty cards to get it.
  final List<WeekCard> cards;

  /// The week's own number: the gestational week for a pregnancy week, the
  /// recovery week (1 to 12) for a week after the birth.
  final int weekNumber;

  String title(String lang) => lang == 'ar' ? titleAr : titleEn;

  /// The illustration for this week, or an empty string when it has none.
  String size(String lang) => lang == 'ar' ? sizeAr : sizeEn;

  /// What is developing, in this language.
  String development(String lang) => lang == 'ar' ? developmentAr : developmentEn;

  /// What she may feel this week, in this language.
  String symptoms(String lang) => lang == 'ar' ? symptomsAr : symptomsEn;

  /// The week's tip, in this language.
  String tip(String lang) => lang == 'ar' ? tipAr : tipEn;

  /// What her body is doing this week, in this language.
  String body(String lang) => lang == 'ar' ? bodyAr : bodyEn;
}

class Choice {
  const Choice(this.value, this.labelEn, this.labelAr);
  final String value;
  final String labelEn;
  final String labelAr;
  String label(String lang) => lang == 'ar' ? labelAr : labelEn;
}

class LogField {
  const LogField({
    required this.key,
    required this.labelEn,
    required this.labelAr,
    this.kind = FieldKind.scale,
    this.choices = const [],
    this.min = 1,
    this.max = 10,
  });
  final String key;
  final String labelEn;
  final String labelAr;
  final FieldKind kind;
  final List<Choice> choices;
  final int min;
  final int max;

  String label(String lang) => lang == 'ar' ? labelAr : labelEn;
}

/// What the guidance says about a food, in the shapes the NHS page uses.
enum FoodStatus { avoid, cook, limit, check, fine }

class FoodEntry {
  const FoodEntry({
    required this.nameEn,
    required this.nameAr,
    required this.status,
    required this.noteEn,
    required this.noteAr,
    required this.sources,
  });

  final String nameEn;
  final String nameAr;
  final FoodStatus status;

  /// What the cited page says about this food, in one sentence.
  final String noteEn;
  final String noteAr;

  /// The bodies this row's sentence comes from. Never empty: a food rule
  /// without a source is a claim, and this is a safety list.
  final List<Source> sources;

  String name(String lang) => lang == 'ar' ? nameAr : nameEn;
  String note(String lang) => lang == 'ar' ? noteAr : noteEn;
}

class AppSpec {
  const AppSpec({
    required this.id,
    required this.packageId,
    required this.nameEn,
    required this.nameAr,
    required this.taglineEn,
    required this.taglineAr,
    required this.seedColor,
    required this.introEn,
    required this.introAr,
    required this.sections,
    required this.sources,
    required this.disclaimerEn,
    required this.disclaimerAr,
    this.weeks = const [],
    this.logFields = const [],
    this.redFlags = const [],
    this.reportTitleEn = 'Summary',
    this.hasSignature = false,
    this.signatureTitleEn = '',
    this.signatureTitleAr = '',
    this.reportTitleAr = 'الملخص',
    this.foods = const [],
    this.foodsReviewedOn,
    this.foodTitleEn = '',
    this.foodTitleAr = '',
    this.hasSound = false,
    this.hasMedicines = false,
    this.proHeadlineEn = '',
    this.proHeadlineAr = '',
    this.proBenefitsEn = const [],
    this.proBenefitsAr = const [],
    this.sheetIntroEn = '',
    this.sheetIntroAr = '',
    this.feminine = false,
  });

  final String id;
  final String packageId;
  final String nameEn;
  final String nameAr;
  final String taglineEn;
  final String taglineAr;
  final Color seedColor;
  final String introEn;
  final String introAr;
  final List<Section> sections;
  final List<Week> weeks;
  final List<LogField> logFields;
  final List<Item> redFlags;
  final List<Source> sources;
  final String disclaimerEn;
  final String disclaimerAr;
  final bool hasSignature;
  final String signatureTitleEn;
  final String signatureTitleAr;
  final String reportTitleEn;
  final String reportTitleAr;
  final List<FoodEntry> foods;
  /// The day the food list was last read against its sources. Shown on the
  /// page: pregnancy food guidance changes, and a safety list with no date on
  /// it looks current forever.
  final DateTime? foodsReviewedOn;
  final String foodTitleEn;
  final String foodTitleAr;
  final bool hasSound;
  final bool hasMedicines;

  /// What Pro is for this app, in this app's own terms, and the one line the
  /// appointment sheet opens with. Both come from the spec, so the paywall and
  /// the sheet say something true about this app rather than a shared slogan.
  final String proHeadlineEn;
  final String proHeadlineAr;
  final List<String> proBenefitsEn;
  final List<String> proBenefitsAr;
  final String sheetIntroEn;
  final String sheetIntroAr;

  /// The app addresses a woman: postpartum recovery and the menopause tracker.
  /// Every Arabic imperative in the shared chrome follows it.
  final bool feminine;

  String foodTitle(String lang) => lang == 'ar' ? foodTitleAr : foodTitleEn;

  String name(String lang) => lang == 'ar' ? nameAr : nameEn;
  String tagline(String lang) => lang == 'ar' ? taglineAr : taglineEn;
  String intro(String lang) => lang == 'ar' ? introAr : introEn;
  String disclaimer(String lang) => lang == 'ar' ? disclaimerAr : disclaimerEn;
  String reportTitle(String lang) => lang == 'ar' ? reportTitleAr : reportTitleEn;
  String proHeadline(String lang) => lang == 'ar' ? proHeadlineAr : proHeadlineEn;
  List<String> proBenefits(String lang) =>
      lang == 'ar' ? proBenefitsAr : proBenefitsEn;
  String sheetIntro(String lang) => lang == 'ar' ? sheetIntroAr : sheetIntroEn;

  int get stepCount => weeks.fold(0, (sum, week) => sum + week.steps.length);
  int get itemCount => sections.fold(0, (sum, section) => sum + section.items.length);
}
