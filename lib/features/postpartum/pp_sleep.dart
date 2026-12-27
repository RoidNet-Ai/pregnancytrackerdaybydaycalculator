/// What sleep and feeding look like, week by week, for the twelve weeks after
/// the birth.
///
/// Brief on purpose. At three in the morning the question is "is this normal",
/// and the answer needs to be one line she can read with one eye open, not a
/// page of advice she has to weigh.
library;

import 'postpartum_models.dart';
import 'postpartum_sources.dart';

const List<PpWeekExpectation> ppSleepWeeks = [
  PpWeekExpectation(
    week: 1,
    sleepEn: 'Sleep comes in two- to three-hour stretches, and the baby sleeps most of the day. There is no night yet.',
    sleepAr: 'النوم على فترات ساعتين إلى ثلاث، والطفل ينام معظم النهار. لا ليل بعد.',
    feedEn: 'Eight to twelve feeds in twenty-four hours, including at night. Colostrum comes in drops, and that is enough.',
    feedAr: 'من ثماني إلى اثنتي عشرة رضعة في أربع وعشرين ساعة، بما فيها الليل. اللبأ يأتي قطرات، وهذا يكفي.',
    source: ppFeedingSource,
  ),
  PpWeekExpectation(
    week: 2,
    sleepEn: 'The baby starts to have a longer stretch, often in the evening. Most babies are back to birth weight by now.',
    sleepAr: 'يبدأ الطفل بفترة أطول، غالباً في المساء. ومعظم الأطفال عادوا إلى وزن الولادة الآن.',
    feedEn: 'Feeding is still on demand, and a growth spurt brings a day or two of near-constant feeding.',
    feedAr: 'الرضاعة ما زالت عند الطلب، وطفرة النمو تجلب يوماً أو يومين من رضاعة شبه متواصلة.',
    source: ppReviewsSource,
  ),
  PpWeekExpectation(
    week: 3,
    sleepEn: 'More awake time in the day, and a night that still breaks every three hours.',
    sleepAr: 'وقت يقظة أطول في النهار، وليل ما زال ينقطع كل ثلاث ساعات.',
    feedEn: 'Feeds get shorter and more efficient as the baby learns.',
    feedAr: 'تصبح الرضعات أقصر وأكثر كفاءة مع تعلم الطفل.',
    source: ppFeedingSource,
  ),
  PpWeekExpectation(
    week: 4,
    sleepEn: 'One four-hour stretch at night is common, and it will feel enormous.',
    sleepAr: 'فترة أربع ساعات في الليل شائعة، وستشعرين أنها كبيرة.',
    feedEn: 'Six or more wet nappies a day, and a baby who is settled after most feeds.',
    feedAr: 'ست حفاضات مبللة أو أكثر يومياً، وطفل يهدأ بعد معظم الرضعات.',
    source: ppFeedingSource,
  ),
  PpWeekExpectation(
    week: 5,
    sleepEn: 'Evening cluster feeding peaks, then a longer first sleep.',
    sleepAr: 'تبلغ الرضعات المتلاحقة في المساء ذروتها، ثم تأتي نومة أولى أطول.',
    feedEn: 'The baby may feed every two hours in the evening and sleep four at night.',
    feedAr: 'قد يرضع الطفل كل ساعتين في المساء وينام أربعاً في الليل.',
    source: ppNewbornSource,
  ),
  PpWeekExpectation(
    week: 6,
    sleepEn: 'The six-week growth spurt: more feeding and less sleep for a few days, then it settles.',
    sleepAr: 'طفرة نمو الأسبوع السادس: رضاعة أكثر ونوم أقل لأيام، ثم تعود الأمور.',
    feedEn: 'Do not read a bad night as a supply problem. It is a spurt, and it passes.',
    feedAr: 'لا تقرئي ليلة سيئة كمشكلة في الحليب. إنها طفرة نمو وتمر.',
    source: ppFeedingSource,
  ),
  PpWeekExpectation(
    week: 7,
    sleepEn: 'Nights begin to lengthen slightly. Daytime naps shorten.',
    sleepAr: 'تبدأ الليالي بالطول قليلاً. وتقصر قيلولات النهار.',
    feedEn: 'Feeds space out to about six to eight in twenty-four hours for some babies.',
    feedAr: 'تتباعد الرضعات إلى نحو ست إلى ثمانٍ في أربع وعشرين ساعة عند بعض الأطفال.',
    source: ppNewbornSource,
  ),
  PpWeekExpectation(
    week: 8,
    sleepEn: 'Two months: many babies manage a five-hour stretch at night, not all of them.',
    sleepAr: 'شهران: كثير من الأطفال ينامون خمس ساعات متصلة في الليل، وليس كلهم.',
    feedEn: 'The first vaccinations are due this week, and a mild fever for a day is usual.',
    feedAr: 'التطعيمات الأولى هذا الأسبوع، وحرارة خفيفة ليوم أمر معتاد.',
    source: ppVaccineSource,
  ),
  PpWeekExpectation(
    week: 9,
    sleepEn: 'Sleep starts to organise into three naps and a longer night.',
    sleepAr: 'ينتظم النوم في ثلاث قيلولات وليل أطول.',
    feedEn: 'A baby who feeds well and gains weight can go longer between feeds at night.',
    feedAr: 'الطفل الذي يرضع جيداً ويزيد وزنه يمكنه أن يطيل الفاصل الليلي.',
    source: ppNewbornSource,
  ),
  PpWeekExpectation(
    week: 10,
    sleepEn: 'The four-month regression is still ahead. This week is usually calm.',
    sleepAr: 'تراجع النوم في الشهر الرابع ما زال بعيداً. هذا الأسبوع هادئ عادة.',
    feedEn: 'Milk supply is established, and the breasts feel softer than in the first weeks.',
    feedAr: 'الحليب صار ثابتاً، ويشعر الثديان أطرى من الأسابيع الأولى.',
    source: ppFeedingSource,
  ),
  PpWeekExpectation(
    week: 11,
    sleepEn: 'Longer nights, earlier bedtimes, and a baby who knows day from night.',
    sleepAr: 'ليالٍ أطول، ونوم أبكر، وطفل يفرق بين النهار والليل.',
    feedEn: 'Feeding is quicker now, and a full feed can take ten minutes.',
    feedAr: 'الرضاعة أسرع الآن، والرضعة الكاملة قد تأخذ عشر دقائق.',
    source: ppNewbornSource,
  ),
  PpWeekExpectation(
    week: 12,
    sleepEn: 'Three months: many babies sleep a six-hour stretch. Some still wake twice, and both are normal.',
    sleepAr: 'ثلاثة أشهر: كثير من الأطفال ينامون ست ساعات متصلة. وبعضهم ما زال يستيقظ مرتين، والاثنان طبيعيان.',
    feedEn: 'The twelve-week vaccinations are due, and the feeding rhythm is usually settled.',
    feedAr: 'تطعيمات الأسبوع الثاني عشر، وإيقاع الرضاعة صار مستقراً عادة.',
    source: ppVaccineSource,
  ),
];
