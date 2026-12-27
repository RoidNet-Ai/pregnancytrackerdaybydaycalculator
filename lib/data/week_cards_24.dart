// Week 24: the week the baby would have a chance, and the hunger arrives.
//
// The symptoms belong to the trimester's set, so the pointer card is here. What
// is new: what viable means and what a neonatal unit does, the growth spurt
// behind the hunger, and the rib and back pains of loosening ligaments.
//
// The top of the week page is left alone: the graphics lane is drawing the week
// head, and this file is cards only.
//
// 10 cards of its own, plus the 15 standing cards. Groups: the baby 3, her body
// 4, appointments 1, what to avoid 1, what to ask 1.
//
// Sources read on 27 December 2026: the week 24 page and Tommy's week 24 page.

import '../spec.dart';

const week24Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Viable: a chance of surviving',
    titleAr: 'قابل للحياة: فرصة للبقاء',
    bodyEn: 'Your baby is now considered viable, which means they could survive if they were born now and given the right support.',
    bodyAr: 'يُعدّ طفلك الآن قابلاً للحياة، أي قد يبقى على قيد الحياة لو وُلد الآن وحصل على الرعاية المناسبة.',
    source: Source('NHS · Week 24', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-24/', labelAr: 'الصحة البريطانية · الأسبوع 24'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Everything in proportion',
    titleAr: 'كل شيء بتناسب',
    bodyEn: 'Your baby is around 30cm from head to heel, about the size of a corn on the cob. Everything is in proportion, but they are smaller than a baby who stays longer.',
    bodyAr: 'طول طفلك نحو 30 سنتيمتراً من الرأس إلى الكعب، أي بحجم كوز ذرة. وكل شيء متناسب، لكنه أصغر من طفل يبقى مدة أطول.',
    source: Source('NHS · Week 24', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-24/', labelAr: 'الصحة البريطانية · الأسبوع 24'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'What a neonatal unit does',
    titleAr: 'ما تفعله وحدة الحضانة',
    bodyEn: 'If a baby is born early, a neonatal unit helps them breathe, feed, keep warm and fight infection. That support is why being born now is survivable.',
    bodyAr: 'إن وُلد الطفل مبكراً فوحدة الحضانة تساعده على التنفس والتغذية والدفء ومقاومة الالتهاب. وبهذه الرعاية يمكنه البقاء إن وُلد الآن.',
    source: Source('NHS · Week 24', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-24/', labelAr: 'الصحة البريطانية · الأسبوع 24'),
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
    source: Source('NHS · Week 24', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-24/', labelAr: 'الصحة البريطانية · الأسبوع 24'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Really hungry, and no extra food yet',
    titleAr: 'جوع شديد بلا طعام إضافي بعد',
    bodyEn: 'You may start to feel really hungry. You still do not need any extra calories until the third trimester.',
    bodyAr: 'قد تشعرين بجوع شديد. لكنك لا تحتاجين سعرات إضافية بعد حتى الثلث الثالث.',
    source: Source('NHS · Week 24', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-24/', labelAr: 'الصحة البريطانية · الأسبوع 24'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'A bump that is hard to see is still normal',
    titleAr: 'بطن بالكاد يُرى أمر طبيعي',
    bodyEn: 'You are probably putting on weight, but do not worry if you can barely see your bump. Every pregnancy is different.',
    bodyAr: 'يزداد وزنك غالباً، ولا تقلقي إن كان بطنك بالكاد يُرى. فكل حمل مختلف.',
    source: Source('NHS · Week 24', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-24/', labelAr: 'الصحة البريطانية · الأسبوع 24'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Pains in the ribs and the back',
    titleAr: 'آلام في الأضلاع والظهر',
    bodyEn: 'Pregnancy hormones loosen ligaments and muscles, and your growing baby presses on the parts around them, so ribs, back and breasts can ache.',
    bodyAr: 'هرمونات الحمل ترخي الأربطة والعضلات، وضغط الجنين المتزايد على ما حولها يجعل الأضلاع والظهر والثديين تؤلم.',
    source: Source('NHS · Week 24', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-24/', labelAr: 'الصحة البريطانية · الأسبوع 24'),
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

  // ------------------------------------------------------------ what to avoid
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Alcohol reaches your baby',
    titleAr: 'الكحول تصل إلى طفلك',
    bodyEn: 'Alcohol goes straight to your baby, and the risks include miscarriage, early birth, low birth weight, and learning and behaviour problems later. Ask for help if stopping is hard.',
    bodyAr: 'الكحول تعبر إلى طفلك، ومن مخاطرها فقدان الحمل والولادة المبكرة ونقص الوزن وصعوبات التعلم والسلوك لاحقاً. واطلبي المساعدة إن كان التوقف صعباً.',
    source: Source('NHS · Week 24', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-24/', labelAr: 'الصحة البريطانية · الأسبوع 24'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask what would happen if you gave birth now',
    titleAr: 'اسألي ماذا يحدث لو ولدت الآن',
    bodyEn: 'If you want to know what care a baby born now would get, ask your midwife which neonatal unit covers you and what it can do.',
    bodyAr: 'إن أردت معرفة الرعاية التي يحصل عليها طفل يُولد الآن، فاسألي قابلتك عن وحدة الحضانة التي تخدم منطقتك وما تستطيع تقديمه.',
    source: Source('NHS · Week 24', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-24/', labelAr: 'الصحة البريطانية · الأسبوع 24'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
