// Week 3: the week conception can happen, and nothing can be tested yet.
//
// The NHS week-by-week guide begins at week 4, so there is no week 3 page to
// write from. What is left is what the cycle pages and the pregnancy test page
// actually say about fertilisation, implantation and the wait for a test. That
// is seven cards, and seven is what this week ships with.
//
// There is no baby group because there is no baby yet, no flags group because
// there is nothing to flag, and no avoid group because the advice that applies
// now - alcohol, smoking, caffeine - is in the standing group at the foot.

import '../spec.dart';

const week03Cards = <WeekCard>[
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Conception',
    titleAr: 'الإخصاب',
    bodyEn: 'Pregnancy happens when a man\'s sperm meet and fertilise the egg.',
    bodyAr: 'يحدث الحمل حين يلتقي مني الرجل بالبويضة ويخصبها.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Where fertilisation happens',
    titleAr: 'أين يحدث الإخصاب',
    bodyEn: 'Fertilisation happens in the fallopian tube, the tube that carries the egg to the womb, and sperm can wait there up to 7 days.',
    bodyAr: 'يحدث الإخصاب في قناة فالوب، وهي القناة التي تحمل البويضة إلى الرحم، ويستطيع المني أن ينتظر فيها حتى 7 أيام.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The egg travels to the womb',
    titleAr: 'البويضة تنتقل إلى الرحم',
    bodyEn: 'The fertilised egg travels down the fallopian tube to the womb, where it implants in the lining.',
    bodyAr: 'تنتقل البويضة المخصبة عبر قناة فالوب إلى الرحم، وتنغرس هناك في بطانته.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Progesterone prepares the lining',
    titleAr: 'البروجسترون يهيّئ البطانة',
    bodyEn: 'In the second half of the cycle, progesterone helps the womb prepare for the egg to implant.',
    bodyAr: 'في النصف الثاني من الدورة يساعد البروجسترون الرحم على الاستعداد لانغراس البويضة.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'If the egg is not fertilised',
    titleAr: 'إن لم تُخصَّب البويضة',
    bodyEn: 'If pregnancy does not happen, oestrogen and progesterone fall, the lining comes away, and your period starts.',
    bodyAr: 'إن لم يحدث الحمل ينخفض الإستروجين والبروجسترون، وتتساقط البطانة، ويبدأ الحيض.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'A test this week is too early',
    titleAr: 'الاختبار هذا الأسبوع مبكر',
    bodyEn: 'Pregnancy tests detect hCG, which starts to be produced around 6 days after fertilisation. Most tests are reliable from the first day of a missed period.',
    bodyAr: 'تكشف اختبارات الحمل هرمون hCG، ويبدأ إنتاجه بعد نحو 6 أيام من الإخصاب. ومعظم الاختبارات موثوقة من أول يوم يتأخر فيه الحيض.',
    source: Source('NHS · Doing a pregnancy test', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/doing-a-pregnancy-test/', labelAr: 'الصحة البريطانية · اختبار الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Folic acid every day',
    titleAr: 'حمض الفوليك كل يوم',
    bodyEn: 'Keep taking 400 micrograms of folic acid daily. It matters most before conception and in the first 12 weeks.',
    bodyAr: 'واصلي 400 ميكروغرام من حمض الفوليك يومياً. فهو الأهم قبل الحمل وفي الأسابيع الاثني عشر الأولى.',
    source: Source('NHS · Vitamins', 'https://www.nhs.uk/pregnancy/keeping-well/pregnancy-vitamins-and-supplements/', labelAr: 'الصحة البريطانية · الفيتامينات'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Taking it longer is not harmful',
    titleAr: 'المتابعة أطول ليست ضارة',
    bodyEn: 'If it takes longer than 2 or 3 months to get pregnant, it is not harmful to keep taking folic acid.',
    bodyAr: 'إن تأخر الحمل أكثر من شهرين أو ثلاثة، فمتابعة حمض الفوليك ليست ضارة.',
    source: Source('Tommy\'s · Folic acid', 'https://www.tommys.org/pregnancy-information/planning-a-pregnancy/are-you-ready-to-conceive/benefits-taking-folic-acid-pregnancy', labelAr: 'توميز · حمض الفوليك'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
