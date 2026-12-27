// Week 11: the fig, the tests, and the placenta taking over.
//
// The last of the weeks whose symptom list is week 4's. What is new: the bump
// beginning to ache as the muscles stretch, the extra blood making her hot and
// dizzy, the placenta replacing the yolk sac, and the tests that happen now.
//
// 12 cards of its own, plus the 15 standing cards. Groups: the baby 5, her body
// 5, appointments 2.
//
// Sources read on 27 December 2026: the week 11 page, Tommy's week 11 page, and
// antenatal care and appointments.

import '../spec.dart';

const week11Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About the size of a fig',
    titleAr: 'بحجم حبة تين',
    bodyEn: 'Your baby is around 41mm long from head to bottom, about the size of a fig. The head is still supersized, but the body is catching up.',
    bodyAr: 'طول طفلك نحو 41 مليمتراً من الرأس إلى المقعدة، أي بحجم حبة تين. والرأس ما زال كبيراً، لكن الجسم يلحق به.',
    source: Source('NHS · Week 11', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-11/', labelAr: 'الصحة البريطانية · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Fingers and toes separate',
    titleAr: 'الأصابع تنفصل',
    bodyEn: 'The fingers and toes are separating out, and there are tiny fingernails now.',
    bodyAr: 'تبدأ الأصابع بالانفصال، وظهرت أظافر صغيرة جداً.',
    source: Source('NHS · Week 11', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-11/', labelAr: 'الصحة البريطانية · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Ears that look like ears',
    titleAr: 'أذنان تشبهان الأذن',
    bodyEn: 'The buds on the sides of the head are starting to look more like ears as they grow.',
    bodyAr: 'البراعم على جانبي الرأس تبدأ بالشبه بالأذن مع نموها.',
    source: Source('Tommy\'s · Week 11', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/11-weeks-pregnant', labelAr: 'توميز · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The eyes stay closed for months',
    titleAr: 'العينان مغلقتان أشهراً',
    bodyEn: 'The eyes are completely closed now and will not open for a few months.',
    bodyAr: 'العينان مغلقتان تماماً الآن، ولن تنفتحا قبل أشهر.',
    source: Source('Tommy\'s · Week 11', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/11-weeks-pregnant', labelAr: 'توميز · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Kicking, though you cannot feel it',
    titleAr: 'يرفس دون أن تشعري',
    bodyEn: 'Your baby is kicking around inside your womb already. You will not feel it for a few weeks yet.',
    bodyAr: 'طفلك يرفس داخل رحمك بالفعل، لكنك لن تشعري بذلك قبل أسابيع.',
    source: Source('NHS · Week 11', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-11/', labelAr: 'الصحة البريطانية · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The symptoms are the same as week 4',
    titleAr: 'الأعراض هي نفسها كما في الأسبوع 4',
    bodyEn: 'Most of the early symptoms have not changed. Tap to open the full set from week 4.',
    bodyAr: 'معظم الأعراض المبكرة لم تتغير. اضغطي لفتح القائمة الكاملة من الأسبوع 4.',
    source: Source('NHS · Week 11', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-11/', labelAr: 'الصحة البريطانية · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensWeek: 4,
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Aches as the bump starts',
    titleAr: 'آلام مع بدء البطن',
    bodyEn: 'As you begin to bulge, the muscles and ligaments stretch, and that can give you pains around the stomach.',
    bodyAr: 'مع بدء ظهور البطن تتمدّد العضلات والأربطة، وقد يسبب ذلك آلاماً حول البطن.',
    source: Source('NHS · Week 11', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-11/', labelAr: 'الصحة البريطانية · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Half again as much blood',
    titleAr: 'دم أكثر بنصف',
    bodyEn: 'Your body is pumping up to 50 per cent more blood than usual. It feeds the womb, and it can make you feel hot, sweaty and dizzy.',
    bodyAr: 'جسمك يضخ دماً أكثر بنسبة تصل إلى 50 بالمئة. وهذا يغذي الرحم، وقد يجعلك تشعرين بالحر والتعرق والدوخة.',
    source: Source('NHS · Week 11', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-11/', labelAr: 'الصحة البريطانية · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Feeling hotter than normal',
    titleAr: 'حرّ أكثر من المعتاد',
    bodyEn: 'Hormones and the extra blood can make you feel hotter than normal. Drink plenty of water and wear layers you can take off.',
    bodyAr: 'الهرمونات والدم الزائد قد يجعلك تشعرين بحرّ أكثر من المعتاد. اشربي ماءً كثيراً والبسي طبقات يمكنك خلعها.',
    source: Source('Tommy\'s · Week 11', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/11-weeks-pregnant', labelAr: 'توميز · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The placenta takes over',
    titleAr: 'المشيمة تتولى المهمة',
    bodyEn: 'Until now a yolk sac fed your baby. The placenta is about to take over, nourishing the baby and removing waste.',
    bodyAr: 'حتى الآن كان كيس المح يغذي طفلك. والمشيمة على وشك أن تتولى المهمة، فتغذيه وتزيل الفضلات.',
    source: Source('NHS · Week 11', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-11/', labelAr: 'الصحة البريطانية · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Tests on your blood, urine and blood pressure',
    titleAr: 'فحوص الدم والبول والضغط',
    bodyEn: 'Around now you will be offered tests that look at your blood, your urine and your blood pressure, to check your health and your baby\'s.',
    bodyAr: 'في هذه الفترة تُعرض عليك فحوص للدم والبول وضغط الدم، للتحقق من صحتك وصحة طفلك.',
    source: Source('NHS · Week 11', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-11/', labelAr: 'الصحة البريطانية · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'What the dating scan measures',
    titleAr: 'ماذا يقيس تصوير تحديد الموعد',
    bodyEn: 'The dating scan can include a nuchal translucency measurement, which is part of the screening for Down\'s syndrome.',
    bodyAr: 'تصوير تحديد الموعد قد يشمل قياس شفافية الرقبة، وهو جزء من فحص متلازمة داون.',
    source: Source('NHS · Week 11', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-11/', labelAr: 'الصحة البريطانية · الأسبوع 11'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
