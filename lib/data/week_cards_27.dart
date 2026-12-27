// Week 27: the last week of the second trimester, and the sleep rule.
//
// The symptoms belong to the trimester's set, so the pointer card is here. What
// is new: the bloating that comes from the stomach being squeezed, the side-
// sleeping rule with its reason, and the fit-to-fly note that stops this week.
//
// The top of the week page is left alone: the graphics lane is drawing the week
// head, and the third trimester's own set starts next week.
//
// 8 cards of its own, plus the 15 standing cards. Groups: the baby 1, her body
// 4, appointments 2, what to ask 1.
//
// Sources read on 27 December 2026: the week 27 page.

import '../spec.dart';

const week27Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The lungs could breathe',
    titleAr: 'الرئتان تستطيعان التنفس',
    bodyEn: 'Your baby is around 36.6cm from head to heel. The lungs are now capable of breathing, and fat is filling out the folds of skin that made them look like a prune.',
    bodyAr: 'طول طفلك نحو 36.6 سنتيمتراً من الرأس إلى الكعب. والرئتان الآن قادرتان على التنفس، والدهن يملأ تجاعيد الجلد التي كانت تجعله يشبه حبة مجففة.',
    source: Source('NHS · Week 27', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-27/', labelAr: 'الصحة البريطانية · الأسبوع 27'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The second trimester symptoms, all together',
    titleAr: 'أعراض الثلث الثاني مجتمعة',
    bodyEn: 'The symptoms that last through the trimester are written once. Tap to open them.',
    bodyAr: 'الأعراض التي تستمر في الثلث مكتوبة مرة واحدة. اضغطي لفتحها.',
    source: Source('NHS · Week 27', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-27/', labelAr: 'الصحة البريطانية · الأسبوع 27'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Bloated and constipated',
    titleAr: 'انتفاخ وإمساك',
    bodyEn: 'Your stomach is being squeezed by your growing baby, and the hormone progesterone slows the bowel, so bloating and constipation are common now.',
    bodyAr: 'يضغط طفلك المتزايد على معدتك، وهرمون البروجسترون يبطئ الأمعاء، فيكثر الانتفاخ والإمساك الآن.',
    source: Source('NHS · Week 27', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-27/', labelAr: 'الصحة البريطانية · الأسبوع 27'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Water, fibre and fruit',
    titleAr: 'ماء وألياف وفواكه',
    bodyEn: 'Drink plenty of water, choose high-fibre food such as brown bread and wholewheat pasta, and eat fresh fruit and vegetables.',
    bodyAr: 'اشربي ماء كثيراً، واختاري طعاماً غنياً بالألياف كالخبز الأسمر والمعكرونة الكاملة، وكلي فواكه وخضار طازجة.',
    source: Source('NHS · Week 27', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-27/', labelAr: 'الصحة البريطانية · الأسبوع 27'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Sleep on your side, and why',
    titleAr: 'نامي على جانبك، ولماذا',
    bodyEn: 'Sleeping on either side is better than on your back: after 28 weeks, research suggests back sleeping can double the risk of stillbirth. If you roll onto your back, roll back.',
    bodyAr: 'النوم على أي من الجانبين أفضل من النوم على الظهر: فبعد الأسبوع 28 تشير الأبحاث إلى أن النوم على الظهر قد يضاعف خطر وفاة الجنين. وإن استدرت على ظهرك فارجعي إلى جانبك.',
    source: Source('NHS · Week 27', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-27/', labelAr: 'الصحة البريطانية · الأسبوع 27'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Protection that crosses the placenta',
    titleAr: 'حماية تصل إلى طفلك قبل ولادته',
    bodyEn: 'The vaccine makes your body produce antibodies that cross the placenta, so your baby is protected from whooping cough in the first weeks of life, before any jab of their own.',
    bodyAr: 'يجعل اللقاح جسمك ينتج أجساماً مضادة تعبر المشيمة، فيحمي طفلك من السعال الديكي في أسابيعه الأولى، قبل أن يأخذ أي لقاح بنفسه.',
    source: Source('NHS · Whooping cough', 'https://www.nhs.uk/pregnancy/keeping-well/whooping-cough-vaccination/', labelAr: 'الصحة البريطانية · السعال الديكي'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSection: 'appointments',
    opensCheck: 'tdap',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The last week you can fly without a note',
    titleAr: 'آخر أسبوع للسفر بلا شهادة',
    bodyEn: 'This is probably the last week you can fly without a fitness-to-fly note. After this you need a note from your midwife or doctor confirming the pregnancy is uncomplicated. The airline sets its own cut-off, so check the date with them before you book.',
    bodyAr: 'هذا غالباً آخر أسبوع يمكنك فيه السفر جواً بلا شهادة لياقة للسفر. وبعده تحتاجين شهادة من قابلتك أو طبيبتك تؤكد أن الحمل بلا مضاعفات. ولكل شركة طيران موعدها النهائي، فتحققي منه معها قبل الحجز.',
    source: Source('NHS · Week 27', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-27/', labelAr: 'الصحة البريطانية · الأسبوع 27'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask your airline for its cut-off date',
    titleAr: 'اسألي شركة الطيران عن آخر موعد',
    bodyEn: 'Airlines set their own cut-off dates for flying in pregnancy. Check yours with the airline before you book, not after.',
    bodyAr: 'كل شركة طيران تحدد موعدها الأخير للسفر في الحمل. فتأكدي من موعده قبل الحجز لا بعده.',
    source: Source('NHS · Week 27', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-27/', labelAr: 'الصحة البريطانية · الأسبوع 27'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
