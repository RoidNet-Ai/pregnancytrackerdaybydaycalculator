// Week 40: the due week, and the number that decides when to ring.
//
// What is new this week: the baby who still has room and should not slow down,
// the swelling that is ordinary and what actually helps it, practice
// contractions against real ones, the appointment in the due week, the three
// stages, the 60-seconds-every-5-minutes rule, what to do at night and in the
// day before that rule is met, and the two things that are a call rather than a
// wait.
//
// The general advice and the movement flags are not repeated: they live in the
// shared sets and the standing cards, and every week renders them.
//
// 11 cards of its own, plus the 15 standing cards. Groups: the baby 1, her
// body 2, appointments 3, what to ask 3, what to avoid 0, when to call 2.
//
// Sources read on 27 December 2026: the NHS week 40 page, the NHS appointments
// page, the Tommy's week 40 page, and the NHS week 39 page for the waters.

import '../spec.dart';

const week40Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Still room, still moving',
    titleAr: 'ما زال هناك متسع، وما زالت الحركة',
    bodyEn: 'The baby has all the space they need at this stage and should not be moving less in late pregnancy.',
    bodyAr: 'لطفلك في هذه المرحلة ما يحتاجه من متسع، ولا يصح أن تقل حركته في آخر الحمل.',
    source: Source('Tommy\'s · Week 40', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/40-weeks-pregnant', labelAr: 'توميز · الأسبوع 40'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Swelling: what actually helps',
    titleAr: 'التورم: ما يساعد فعلاً',
    bodyEn: 'Avoid standing for long stretches, wear comfortable shoes and socks, rest with your feet up, and drink plenty of water, which helps your body get rid of the extra.',
    bodyAr: 'تجنبي الوقوف الطويل، والبسي حذاء وجوارب مريحة، واستريحي رافعة قدميك، واشربي ماءً كثيراً، فالماء يساعد جسمك على التخلص من الزائد.',
    source: Source('Tommy\'s · Week 40', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/40-weeks-pregnant', labelAr: 'توميز · الأسبوع 40'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Practice contractions against real ones',
    titleAr: 'انقباضات التمرين مقابل الحقيقية',
    bodyEn: 'Braxton Hicks are frequent now and should not be painful. Real contractions hurt as the bump goes tight, and the pain goes away when the muscles relax.',
    bodyAr: 'شدّات براكستون هيكس متكررة الآن ولا تكون مؤلمة. أما الانقباضات الحقيقية فتؤلم حين يتشدد البطن، ويزول الألم حين ترتخي العضلات.',
    source: Source('NHS · Week 40', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-40/', labelAr: 'الصحة البريطانية · الأسبوع 40'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The appointment in the due week',
    titleAr: 'موعد أسبوع الموعد',
    bodyEn: 'For a first baby there is an appointment this week: blood pressure, the bump measured, a urine sample, and a check for signs of pre-eclampsia.',
    bodyAr: 'إن كان هذا طفلك الأول فلك موعد هذا الأسبوع: ضغط الدم، وقياس البطن، وعينة بول، وفحص لعلامات تسمم الحمل.',
    source: Source('NHS · Week 40', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-40/', labelAr: 'الصحة البريطانية · الأسبوع 40'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Labour has three stages',
    titleAr: 'للمخاض ثلاث مراحل',
    bodyEn: 'The first is contractions opening the cervix to 10cm, the second is the birth itself, and the third is the placenta coming away.',
    bodyAr: 'الأولى انقباضات تفتح عنق الرحم إلى 10 سنتيمترات، والثانية الولادة نفسها، والثالثة خروج المشيمة.',
    source: Source('NHS · Week 40', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-40/', labelAr: 'الصحة البريطانية · الأسبوع 40'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The number to ring on',
    titleAr: 'الرقم الذي تتصلين عنده',
    bodyEn: 'When your contractions last for at least 60 seconds and come every 5 minutes, call your hospital or your midwife.',
    bodyAr: 'حين تستمر الانقباضة 60 ثانية على الأقل وتأتي كل 5 دقائق، اتصلي بمستشفاك أو بقابلتك.',
    source: Source('NHS · Week 40', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-40/', labelAr: 'الصحة البريطانية · الأسبوع 40'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'If it starts at night',
    titleAr: 'إن بدأ ليلاً',
    bodyEn: 'Try to sleep through as much of it as you can. The rest prepares you for the birth, and the cervix opens while you sleep.',
    bodyAr: 'حاولي أن تنامي خلال أكبر جزء منه. فالراحة تهيئك للولادة، وعنق الرحم يتسع وأنت نائمة.',
    source: Source('NHS · Week 40', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-40/', labelAr: 'الصحة البريطانية · الأسبوع 40'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'If it starts in the day',
    titleAr: 'إن بدأ في النهار',
    bodyEn: 'Stay upright and keep moving. It helps the baby down, can speed labour up, and can reduce the need for painkilling drugs.',
    bodyAr: 'ابقي واقفة وتحركي. فهذا يساعد الطفل على النزول، وقد يقصر المخاض، ويقلل الحاجة إلى مسكنات الألم.',
    source: Source('NHS · Week 40', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-40/', labelAr: 'الصحة البريطانية · الأسبوع 40'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Two positions for the waiting',
    titleAr: 'وضعان للانتظار',
    bodyEn: 'Rock on a birth ball, or put your arms around your birth partner and lean on them.',
    bodyAr: 'تأرجحي على كرة الولادة، أو ضعي ذراعيك حول مرافقك واستندي إليه.',
    source: Source('NHS · Week 40', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-40/', labelAr: 'الصحة البريطانية · الأسبوع 40'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ------------------------------------------------------------ when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'A sudden jump in the swelling',
    titleAr: 'زيادة مفاجئة في التورم',
    bodyEn: 'Swelling that suddenly gets much worse needs a call to your midwife or maternity unit, because it can be a sign of pre-eclampsia.',
    bodyAr: 'التورم الذي يزداد فجأة زيادة كبيرة يحتاج اتصالاً بقابلتك أو وحدة الولادة، لأنه قد يكون علامة على تسمم الحمل.',
    source: Source('Tommy\'s · Week 40', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/40-weeks-pregnant', labelAr: 'توميز · الأسبوع 40'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'When the waters go, it may only trickle',
    titleAr: 'حين ينزل الماء قد يكون قطرات',
    bodyEn: 'Do not expect a flood; it can be a trickle. If you think it has happened, call your midwife or doctor for advice.',
    bodyAr: 'لا تنتظري سيلاً؛ فقد يكون قطرات. وإن ظننت أن الماء نزل فاتصلي بقابلتك أو طبيبتك للنصيحة.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
