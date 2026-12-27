// Week 26: heavier, clumsier, and the last stretch of the second trimester.
//
// The symptoms belong to the trimester's set, so the pointer card is here. What
// is new: the balance that changes with the bump, the leg cramps that come back
// at night, and the movements that are the sign she is asked to watch.
//
// The top of the week page is left alone: the graphics lane is drawing the week
// head.
//
// 7 cards of its own, plus the 15 standing cards. Groups: the baby 1, her body
// 4, appointments 1, when to call 1.
//
// Sources read on 27 December 2026: the week 26 page.

import '../spec.dart';

const week26Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A lot of activity in there',
    titleAr: 'نشاط كثير في الداخل',
    bodyEn: 'There is a lot going on inside your bump now. Movements are the sign that your baby is well.',
    bodyAr: 'هناك الكثير مما يجري داخل بطنك الآن. والحركة هي العلامة على أن طفلك بخير.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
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
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Tired, clumsy and slower',
    titleAr: 'تعب وترنح وبطء',
    bodyEn: 'Carrying extra weight and a changed centre of gravity affect your balance, so you may be slower and clumsier. Allow yourself more time for the usual things.',
    bodyAr: 'الوزن الإضافي وتغيّر مركز الثقل يؤثران في توازنك، فقد تصيرين أبطأ وأقل رشاقة. امنحي نفسك وقتاً أطول للأمور المعتادة.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Leg cramps at night come back',
    titleAr: 'تشنج الساق ليلاً يعود',
    bodyEn: 'Leg cramps often get worse around now, especially at night. Pulling your toes up or rubbing the muscle hard can ease one.',
    bodyAr: 'تشنج الساق يشتد غالباً في هذه الفترة، خاصة ليلاً. وسحب أصابع قدمك نحو الأعلى أو فرك العضلة بقوة يخفف التشنج.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Foot and ankle exercises help',
    titleAr: 'تمارين القدم والكاحل تساعد',
    bodyEn: 'A few foot and ankle exercises through the day make night cramps less likely.',
    bodyAr: 'بعض تمارين القدم والكاحل خلال النهار تجعل تشنج الليل أقل احتمالاً.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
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

  // ----------------------------------------------------------- when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Movements that slow or stop',
    titleAr: 'حركة تقل أو تتوقف',
    bodyEn: 'If you are worried that the movements have slowed down or stopped, contact your midwife or maternity unit straight away, day or night.',
    bodyAr: 'إن قلقت أن الحركة قلت أو توقفت فاتصلي بقابلتك أو وحدة الولادة فوراً، ليلاً أو نهاراً.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
