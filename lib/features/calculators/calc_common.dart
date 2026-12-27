/// The words, the sources and the small pieces the five calculators share.
///
/// The calculators are a workstream of their own. They live under this
/// directory, they carry their own strings, and they touch nothing the rest of
/// the app owns - which is why these words are here rather than in
/// core/l10n/strings.dart. A calculator that edited the shared table would
/// collide with every other screen being written at the same time.
///
/// A string missing here falls back to the app's own table through [t], so a
/// calculator that needs a word the app already has (week, day, trimester) does
/// not grow a second name for it.
library;

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/arabic.dart';
import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/theme/spacing.dart';

/// A body a calculator's numbers come from, with the day that body was read.
///
/// Every medical number in this app carries its source and the date it was
/// checked, on the screen rather than in a document. The calculators are held to
/// the same rule as the encyclopedia cards: a number without a source beside it
/// is a claim this app cannot keep.
class CalcSource {
  const CalcSource({
    required this.labelEn,
    required this.labelAr,
    required this.url,
    required this.checkedEn,
    required this.checkedAr,
  });

  final String labelEn;
  final String labelAr;
  final String url;
  final String checkedEn;
  final String checkedAr;

  String label(String lang) => lang == 'ar' ? labelAr : labelEn;
  String checked(String lang) => lang == 'ar' ? checkedAr : checkedEn;
}

/// The day every source on these screens was read: 27 December 2026.
const String _readEn = '27 Dec 2026';
const String _readAr = '27 ديسمبر 2026';

const CalcSource dueDateSource = CalcSource(
  labelEn: 'NHS: due date calculator',
  labelAr: 'الصحة البريطانية: حاسبة موعد الولادة',
  url: 'https://www.nhs.uk/pregnancy/finding-out/due-date-calculator/',
  checkedEn: _readEn,
  checkedAr: _readAr,
);

const CalcSource trimesterSource = CalcSource(
  labelEn: 'NHS: week-by-week guide to pregnancy',
  labelAr: 'الصحة البريطانية: دليل الحمل أسبوعاً بأسبوع',
  url: 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/',
  checkedEn: _readEn,
  checkedAr: _readAr,
);

const CalcSource weightGainSource = CalcSource(
  labelEn: 'IOM 2009: Weight gain during pregnancy',
  labelAr: 'معهد الطب 2009: زيادة الوزن في الحمل',
  url: 'https://www.nationalacademies.org/read/12584/chapter/2',
  checkedEn: _readEn,
  checkedAr: _readAr,
);

const CalcSource weightGainNhsSource = CalcSource(
  labelEn: 'NHS: weight gain in pregnancy',
  labelAr: 'الصحة البريطانية: زيادة الوزن في الحمل',
  url: 'https://www.nhs.uk/pregnancy/keeping-well/weight-gain/',
  checkedEn: _readEn,
  checkedAr: _readAr,
);

const CalcSource labourSource = CalcSource(
  labelEn: 'NHS: signs that labour has begun',
  labelAr: 'الصحة البريطانية: علامات بدء المخاض',
  url: 'https://www.nhs.uk/pregnancy/labour-and-birth/signs-of-labour/signs-that-labour-has-begun/',
  checkedEn: _readEn,
  checkedAr: _readAr,
);

/// The 5-1-1 rule itself. The NHS page says when to call but does not state
/// the rule in that shape, so the rule carries the source that does, and the
/// page it is drawn from also says how "apart" is measured.
const CalcSource fiveOneOneSource = CalcSource(
  labelEn: 'OHSU: when to come to the hospital',
  labelAr: 'جامعة أورغون للصحة: متى تأتين إلى المستشفى',
  url: 'https://www.ohsu.edu/womens-health/when-come-hospital',
  checkedEn: _readEn,
  checkedAr: _readAr,
);

/// The clinical guideline the booking appointment and the two scans follow.
const CalcSource niceSource = CalcSource(
  labelEn: 'NICE NG201: antenatal care',
  labelAr: 'المعهد الوطني للصحة والرعاية: رعاية الحمل',
  url: 'https://www.nice.org.uk/guidance/ng201/chapter/Recommendations',
  checkedEn: _readEn,
  checkedAr: _readAr,
);

const CalcSource appointmentsSource = CalcSource(
  labelEn: 'NHS: antenatal care and appointments',
  labelAr: 'الصحة البريطانية: رعاية الحمل والمواعيد',
  url: 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-appointments/',
  checkedEn: _readEn,
  checkedAr: _readAr,
);

/// The calculators' own copy, in both languages.
///
/// Arabic here is written from the fact rather than from the English sentence:
/// short sentences, common words, one idea each, and no Latin letters on an
/// Arabic line.
const Map<String, Map<String, String>> calcStrings = {
  // The index.
  'calc_index_title': {'en': 'Calculators', 'ar': 'الحاسبات'},
  'calc_index_note': {
    'en': 'Five small tools. Each one works on its own.',
    'ar': 'خمس أدوات صغيرة. كل واحدة تعمل وحدها.',
  },
  'calc_due_title': {'en': 'Due date', 'ar': 'موعد الولادة'},
  'calc_due_tile': {
    'en': 'From your period, from conception, or from a date you were given',
    'ar': 'من دورتك، أو من يوم الحمل، أو من موعد ولادتك',
  },
  'calc_age_title': {'en': 'Week and day', 'ar': 'الأسبوع واليوم'},
  'calc_age_tile': {
    'en': 'Where you are today, the days left, and the three trimesters',
    'ar': 'أين أنت اليوم، والأيام المتبقية، وأثلاث الحمل',
  },
  'calc_weight_title': {'en': 'Weight gain', 'ar': 'زيادة الوزن'},
  'calc_weight_tile': {
    'en': 'Your BMI, the gain recommended for it, and where you are',
    'ar': 'مؤشر كتلتك، والزيادة الموصى بها له، وأين أنت منها',
  },
  'calc_contraction_title': {'en': 'Contraction timer', 'ar': 'مؤقت الانقباضات'},
  'calc_contraction_tile': {
    'en': 'Time each contraction, see the last hour, and know when to call',
    'ar': 'قيسي كل انقباضة، وشاهدي الساعة الأخيرة، واعرفي متى تتصلين',
  },
  'calc_appointments_title': {'en': 'Appointment dates', 'ar': 'مواعيد الفحوص'},
  'calc_appointments_tile': {
    'en': 'Every appointment in this app\'s list, on your own dates',
    'ar': 'كل موعد في قائمة التطبيق، على تواريخك',
  },

  // Shared labels.
  'calc_due_label': {'en': 'Due date', 'ar': 'موعد الولادة'},
  'calc_trimester': {'en': 'Trimester', 'ar': 'الثلث'},
  'calc_kg': {'en': 'kg', 'ar': 'كغم'},
  'calc_cm': {'en': 'cm', 'ar': 'سم'},

  // Due date.
  'due_result_title': {'en': 'Your due date', 'ar': 'موعد ولادتك'},
  'due_none_title': {'en': 'No date yet', 'ar': 'لا يوجد موعد بعد'},
  'due_none_body': {
    'en': 'Pick the date you know below. One date is enough.',
    'ar': 'اختاري من الأسفل التاريخ الذي تعرفينه. تاريخ واحد يكفي.',
  },
  'due_today_title': {'en': 'Today', 'ar': 'اليوم'},
  'due_choose': {'en': 'Where does the date come from?', 'ar': 'من أين نأخذ الموعد؟'},
  'due_from_period': {'en': 'First day of my last period', 'ar': 'أول يوم من آخر دورة'},
  'due_from_conception': {'en': 'The day of conception', 'ar': 'يوم حدوث الحمل'},
  'due_known': {'en': 'I already have a due date', 'ar': 'عندي موعد ولادة'},
  'due_cycle': {'en': 'Cycle length', 'ar': 'طول الدورة'},
  'due_cycle_note': {
    'en': 'From the first day of one period to the first day of the next.',
    'ar': 'من أول يوم في الدورة إلى أول يوم في الدورة التالية.',
  },
  'due_cycle_days': {'en': 'days', 'ar': 'يوماً'},
  'due_rule_title': {'en': 'How this app counts', 'ar': 'كيف يحسب هذا التطبيق'},
  'due_rule_body': {
    'en': 'From the first day of your last period, 280 days later. That is 40 weeks, which is Naegele\'s rule and the convention the NHS uses.',
    'ar': 'من أول يوم في آخر دورة، بعد 280 يوماً. وهي أربعون أسبوعاً. وهذه قاعدة نايغيله، وهي الطريقة التي تستخدمها الصحة البريطانية.',
  },
  'due_rule_cycle': {
    'en': 'A cycle longer than 28 days moves the date later by the same number of days.',
    'ar': 'إن كانت دورتك أطول من 28 يوماً، تأخر الموعد بمقدار الفرق.',
  },
  'due_rule_normal': {
    'en': 'The NHS says a pregnancy normally lasts from 37 to 42 weeks.',
    'ar': 'تقول الصحة البريطانية إن الحمل يستمر عادة من 37 إلى 42 أسبوعاً.',
  },
  'due_saved': {
    'en': 'This is now the app\'s due date, so the week pages and the appointments follow it.',
    'ar': 'صار هذا موعد التطبيق، فتتبعه صفحات الأسابيع والمواعيد.',
  },
  'due_remove': {'en': 'Remove the date', 'ar': 'امسحي الموعد'},
  'due_remove_confirm': {
    'en': 'Remove the due date from the app?',
    'ar': 'حذف موعد الولادة من التطبيق؟',
  },
  'due_overdue': {'en': 'past the due date', 'ar': 'بعد الموعد'},

  // Week and day.
  'age_today_title': {'en': 'Today', 'ar': 'اليوم'},
  'age_left_title': {'en': 'Left', 'ar': 'الباقي'},
  'age_past_title': {'en': 'Past the date', 'ar': 'بعد الموعد'},
  'age_bounds_title': {'en': 'The three trimesters', 'ar': 'أثلاث الحمل'},
  'age_now': {'en': 'you are here', 'ar': 'أنت هنا'},
  'age_first_range': {'en': 'to the end of week 12', 'ar': 'إلى نهاية الأسبوع 12'},
  'age_second_range': {'en': 'weeks 13 to 27', 'ar': 'من الأسبوع 13 إلى 27'},
  'age_third_range': {'en': 'week 28 to the birth', 'ar': 'من الأسبوع 28 إلى الولادة'},
  'age_no_due': {'en': 'This needs your due date', 'ar': 'هذه تحتاج موعد الولادة'},
  'age_no_due_body': {
    'en': 'Set the due date once, and this screen reads it. It is the same date the rest of the app counts with.',
    'ar': 'حددي موعد الولادة مرة واحدة، وتقرأه هذه الشاشة. وهو الموعد نفسه الذي يحسب به باقي التطبيق.',
  },
  'age_open_due': {'en': 'Open the due date calculator', 'ar': 'افتحي حاسبة موعد الولادة'},
  'age_note': {
    'en': 'Some clinics start the second trimester at week 14. This app follows the NHS, which starts it at week 13.',
    'ar': 'بعض العيادات تبدأ الثلث الثاني من الأسبوع 14. وهذا التطبيق يتبع الصحة البريطانية، وهي تبدأه من الأسبوع 13.',
  },

  // Weight gain.
  'wg_pre': {'en': 'Weight before pregnancy', 'ar': 'الوزن قبل الحمل'},
  'wg_height': {'en': 'Height', 'ar': 'الطول'},
  'wg_now': {'en': 'Weight today', 'ar': 'الوزن اليوم'},
  'wg_bmi_title': {'en': 'BMI before pregnancy', 'ar': 'مؤشر كتلة الجسم قبل الحمل'},
  'wg_cat_under': {'en': 'Underweight', 'ar': 'نحافة'},
  'wg_cat_normal': {'en': 'Normal weight', 'ar': 'وزن طبيعي'},
  'wg_cat_over': {'en': 'Overweight', 'ar': 'زيادة في الوزن'},
  'wg_cat_obese': {'en': 'Obesity', 'ar': 'سمنة'},
  'wg_total_title': {'en': 'Recommended for the whole pregnancy', 'ar': 'الموصى به للحمل كله'},
  'wg_total_fact': {'en': 'Total for the pregnancy', 'ar': 'المجموع للحمل'},
  'wg_cat_label': {'en': 'Group', 'ar': 'المجموعة'},
  'wg_edges': {
    'en': 'The cut-offs are 18.5, 25 and 30.',
    'ar': 'الحدود بين المجموعات: 18.5 و 25 و 30',
  },
  'wg_week_title': {'en': 'Recommended by your week', 'ar': 'الموصى به حتى أسبوعك'},
  'wg_gain_title': {'en': 'Your gain so far', 'ar': 'زيادتك حتى الآن'},
  'wg_within': {'en': 'Inside the range.', 'ar': 'داخل المدى.'},
  'wg_below': {'en': 'Below the range.', 'ar': 'أقل من المدى.'},
  'wg_above': {'en': 'Above the range.', 'ar': 'أكثر من المدى.'},
  'wg_missing': {
    'en': 'Enter the three values to see the range for your week.',
    'ar': 'أدخلي القيم الثلاث لتري المدى حتى أسبوعك.',
  },
  'wg_missing_week': {
    'en': 'The range for your week needs your due date, which is set in the due date calculator.',
    'ar': 'مدى أسبوعك يحتاج موعد الولادة، ويُحدد في حاسبة موعد الولادة.',
  },
  'wg_method': {
    'en': 'The range starts at 0.5 to 2 kg in the first trimester. After week 13 it grows by the weekly rate for your BMI.',
    'ar': 'يبدأ المدى من نصف كيلوغرام إلى كيلوغرامين في الثلث الأول. وبعد الأسبوع 13 ينمو بالمعدل الأسبوعي الذي يخص مؤشر كتلتك.',
  },
  'wg_units_note': {
    'en': 'Weights in kilograms, height in centimetres.',
    'ar': 'الأوزان بالكيلوغرام، والطول بالسنتيمتر.',
  },
  'wg_sources_title': {
    'en': 'Where the sources differ',
    'ar': 'حيث تختلف المصادر',
  },
  'wg_nhs_fact': {'en': 'NHS: most women', 'ar': 'الصحة البريطانية: أكثر النساء'},
  'wg_nhs_value': {'en': '10 to 12.5 kg', 'ar': 'من 10 إلى 12.5 كغم'},
  'wg_nhs_note': {
    'en': 'One figure, not split by BMI.',
    'ar': 'رقم واحد، بلا تقسيم حسب مؤشر الكتلة.',
  },
  'wg_iom_fact': {
    'en': 'IOM 2009, by BMI group',
    'ar': 'معهد الطب 2009، حسب المجموعة',
  },
  'wg_iom_value': {'en': '5 to 18 kg', 'ar': 'من 5 إلى 18 كغم'},
  'wg_iom_note': {
    'en': 'Four ranges, one for each group.',
    'ar': 'أربع فئات، ولكل فئة مداها.',
  },
  'wg_first_trim': {'en': 'First trimester', 'ar': 'الثلث الأول'},

  // Contraction timer.
  'ct_start': {'en': 'Start a contraction', 'ar': 'ابدئي انقباضة'},
  'ct_stop': {'en': 'It has stopped', 'ar': 'توقفت'},
  'ct_running': {'en': 'Timing', 'ar': 'قيد القياس'},
  'ct_length': {'en': 'Length', 'ar': 'المدة'},
  'ct_apart': {'en': 'Apart', 'ar': 'الفاصل'},
  'ct_last_hour': {'en': 'The last hour', 'ar': 'الساعة الأخيرة'},
  'ct_empty': {
    'en': 'Nothing timed in the last hour.',
    'ar': 'لا شيء مقيس في الساعة الأخيرة.',
  },
  'ct_avg_length': {'en': 'Average length', 'ar': 'متوسط المدة'},
  'ct_avg_apart': {'en': 'Average apart', 'ar': 'متوسط الفاصل'},
  'ct_count': {'en': 'In the last hour', 'ar': 'في الساعة الأخيرة'},
  'ct_apart_note': {
    'en': 'Apart is measured from the start of one contraction to the start of the next. That is how the guidance counts it.',
    'ar': 'الفاصل يقاس من بداية انقباضة إلى بداية التي بعدها. وهكذا يحسبه الإرشاد.',
  },
  'ct_rule_title': {'en': 'When to call', 'ar': 'متى تتصلين'},
  'ct_rule_511': {
    'en': 'The common rule is 5-1-1: about five minutes apart, each about a minute long, for an hour.',
    'ar': 'القاعدة الشائعة: خمس دقائق بين الانقباضة والتي بعدها، وكل واحدة نحو دقيقة، ولمدة ساعة.',
  },
  'ct_rule_nhs': {
    'en': 'The NHS says to call your midwife or maternity unit if you think you are in labour, or if your contractions come every five minutes or more often.',
    'ar': 'تقول الصحة البريطانية: اتصلي بقابلتك أو وحدة الولادة إن ظننت أنك في المخاض، أو إن صارت الانقباضات كل خمس دقائق أو أكثر.',
  },
  'ct_urgent': {
    'en': 'Call urgently if one contraction lasts longer than two minutes, or if you have six or more in ten minutes.',
    'ar': 'اتصلي فوراً إن استمرت انقباضة أكثر من دقيقتين، أو إن جاءتك ست انقباضات أو أكثر في عشر دقائق.',
  },
  'ct_urgent_title': {'en': 'Call the maternity unit', 'ar': 'اتصلي بوحدة الولادة'},
  'ct_not_diagnosis': {
    'en': 'This is guidance, not a diagnosis. What your own midwife tells you comes first.',
    'ar': 'هذا إرشاد وليس تشخيصاً. وما تقوله لك قابلتك أنت يسبق هذا.',
  },
  'ct_clear': {'en': 'Clear the list', 'ar': 'امسحي القائمة'},
  'ct_clear_confirm': {
    'en': 'Delete every contraction timed here?',
    'ar': 'حذف كل الانقباضات المقيسة هنا؟',
  },
  'ct_first': {'en': 'The first one', 'ar': 'الأولى'},
  'ct_start_time': {'en': 'Time', 'ar': 'الوقت'},
  'ct_none': {'en': 'not yet', 'ar': 'بعد'},

  // Appointment dates.
  'ap_title': {'en': 'Your dates', 'ar': 'تواريخك'},
  'ap_no_due': {'en': 'These dates need your due date', 'ar': 'هذه التواريخ تحتاج موعد الولادة'},
  'ap_no_due_body': {
    'en': 'Each date is counted back from the due date, so the due date has to be set first.',
    'ar': 'كل تاريخ يُحسب رجوعاً من موعد الولادة، فلا بد من تحديد الموعد أولاً.',
  },
  'ap_next': {'en': 'Next', 'ar': 'التالي'},
  // A window she is inside is not "next". A woman at week 21 who reads "next"
  // decides she has time and does not ask at the appointment she is already in,
  // which is the opposite of what this card is for.
  'ap_due_now': {'en': 'Due now', 'ar': 'حان موعده'},
  // The note carries the ask, because the home screen already makes it: at week
  // 21 the home says "ask your midwife or GP for the whooping cough vaccine
  // around now" while this card said "next". Two answers to one question, one
  // tap apart. The card now says the same thing the home does.
  'ap_due_now_note': {
    'en': 'You are inside the weeks for this now. The last date above is the last day it can be given, so ask about it at your next visit.',
    'ar': 'أنت داخل أسابيعه الآن. والتاريخ الأخير أعلاه هو آخر يوم يمكن الحصول عليه فيه، فاسألي عنه في أقرب زيارة.',
  },
  // The last day is the one morning on which "you are inside the weeks" is the
  // wrong sentence: it leaves her to compare a date with her own calendar when
  // the app already knows the answer.
  'ap_due_last_day_note': {
    'en': 'Today is the last day for this one. Ask about it today, not at the next visit.',
    'ar': 'اليوم آخر يوم لهذا، فاسألي عنه اليوم لا في الزيارة القادمة.',
  },
  'ap_no_week': {
    'en': 'No week is given in the appointments list. Ask your midwife when this happens where you live.',
    'ar': 'لا يوجد أسبوع في قائمة المواعيد. اسألي قابلتك متى يكون هذا حيث تسكنين.',
  },
  'ap_week_start_note': {
    'en': 'Each date is the first day of that week.',
    'ar': 'كل تاريخ هو أول يوم في ذلك الأسبوع.',
  },
  'ap_list_note': {
    'en': 'The weeks are the same weeks the appointments list gives, so the two cannot disagree.',
    'ar': 'الأسابيع هي نفسها في قائمة المواعيد، فلا يمكن أن تختلف.',
  },
  'ap_where_bodies': {
    'en': 'NICE sets the booking appointment and the two scans. The NHS page sets the rest.',
    'ar': 'المعهد الوطني يحدد موعد الحجز والتصويرين. وصفحة الصحة البريطانية تحدد الباقي.',
  },
};

/// A calculator string in [lang], falling back to the app's own table.
String ct(String key, String lang) {
  final row = calcStrings[key];
  if (row == null) return t(key, lang);
  return row[lang] ?? row['en'] ?? key;
}

/// A number to one decimal place at most, rounded rather than truncated.
///
/// toStringAsFixed alone turns 3.65 into "3.6", which is the wrong way for a
/// weight: the value is rounded to the tenth first and printed after that.
String numLabel(double value) {
  final rounded = (value * 10).round() / 10;
  if (rounded == rounded.roundToDouble()) return lat(rounded.round());
  return lat(rounded.toStringAsFixed(1));
}

/// A weight or a gain with its unit, in either language.
String kgLabel(double value, String lang) =>
    '${numLabel(value)} ${ct('calc_kg', lang)}';

/// A length with its unit.
String cmLabel(double value, String lang) =>
    '${lat(value.round())} ${ct('calc_cm', lang)}';

/// A duration as minutes and seconds, never as a bare number of seconds.
///
/// "70 s" is a number to work out; "1 min 10 s" is a length. A contraction that
/// crosses a minute boundary is the case this exists for.
String durationLabel(Duration duration, String lang) {
  final total = duration.inSeconds < 0 ? 0 : duration.inSeconds;
  final minutes = total ~/ 60;
  final seconds = total % 60;
  // The Arabic noun agrees with its number: دقيقة واحدة, دقيقتان, 6 دقائق,
  // 126 دقيقة. A flat "6 دقيقة" is the tell that a string was assembled rather
  // than written.
  final minuteText = countWithUnit(
    minutes,
    lang,
    one: 'دقيقة واحدة',
    two: 'دقيقتان',
    few: 'دقائق',
    many: 'دقيقة',
    singular: 'min',
    plural: 'min',
  );
  final secondText = countWithUnit(
    seconds,
    lang,
    one: 'ثانية واحدة',
    two: 'ثانيتان',
    few: 'ثوانٍ',
    many: 'ثانية',
    singular: 's',
    plural: 's',
  );
  if (minutes == 0) return secondText;
  if (seconds == 0) return minuteText;
  return lang == 'ar'
      ? '$minuteText و$secondText'
      : '$minuteText $secondText';
}

/// A card on a calculator screen: white, 20 of padding, one thought.
class CalcCard extends StatelessWidget {
  const CalcCard({super.key, this.title, required this.children});

  /// The card's own heading, when the card needs one. A card whose content
  /// already says what it is about goes without.
  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spaced = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) spaced.add(const SizedBox(height: gapS));
      spaced.add(children[i]);
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null) ...[
              Text(
                title!,
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: gapS),
            ],
            ...spaced,
          ],
        ),
      ),
    );
  }
}

/// One fact: a small label, the value, and a line of support under it.
///
/// Three registers at most, which is the app's rule for a card: a heading, one
/// subordinate line, and the value itself. Two facts that belong together stack
/// as two of these rather than as one paragraph holding both.
class CalcFact extends StatelessWidget {
  const CalcFact({
    super.key,
    this.label,
    required this.value,
    this.note,
    this.tone,
    this.valueStyle,
  });

  /// The fact's own heading. Omitted when the card's title already says it, so
  /// a screen does not print the same words twice on two lines.
  final String? label;
  final String value;
  final String? note;
  final Color? tone;

  /// Overrides the value's size. A long value - a range of two dates - wraps,
  /// and at the heading size the last word lands alone on its own line.
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
        ],
        Text(
          value,
          style: (valueStyle ?? theme.textTheme.titleLarge)?.copyWith(
            color: tone,
          ),
        ),
        if (note != null) ...[
          const SizedBox(height: 4),
          Text(note!, style: theme.textTheme.bodySmall),
        ],
      ],
    );
  }
}

/// Where a number on this screen came from, and the day it was read there.
///
/// Two lines, deliberately: the body, then the date. On one line the date
/// breaks after a stray word in Arabic, which reads as a mistake rather than as
/// metadata.
class CalcSourceLine extends StatelessWidget {
  const CalcSourceLine({super.key, required this.source, required this.lang});

  final CalcSource source;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodySmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(source.label(lang), style: style),
        Text(
          '${t('cards_checked', lang)} ${source.checked(lang)}',
          style: style?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

/// A page of a calculator: the app bar, the page margin, and the cards.
class CalcScaffold extends StatelessWidget {
  const CalcScaffold({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(title),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, gapM, 24, 40),
        children: children,
      ),
    );
  }
}
