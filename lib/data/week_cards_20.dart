// Week 20: halfway, the vernix, and the form that pays.
//
// The symptoms are in the trimester's set, so the pointer card is here. What is
// new: the scan may fall this week, the white layer that protects the skin, the
// change to how the baby is measured, the calf cramp that wakes her, and the
// MAT B1 form, which is the one appointment fact with money attached.
//
// 10 cards of its own, plus the 15 standing cards. Groups: the baby 4, her body
// 3, appointments 3.
//
// Sources read on 27 December 2026: the week 20 page.

import '../spec.dart';

const week20Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A white greasy layer called vernix',
    titleAr: 'طبقة بيضاء دهنية اسمها الطلاء الدهني',
    bodyEn: 'Your baby is covered in a white, greasy layer called vernix. It protects the skin from drying out in the fluid, and helps them slip down the birth canal.',
    bodyAr: 'يغطي طفلك طبقة بيضاء دهنية تسمى الطلاء الدهني. تحمي جلده من الجفاف في السائل، وتساعده على النزول في قناة الولادة.',
    source: Source('NHS · Week 20', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-20/', labelAr: 'الصحة البريطانية · الأسبوع 20'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Measured from head to heel now',
    titleAr: 'يُقاس من الرأس إلى الكعب الآن',
    bodyEn: 'Your baby is about 25.6cm from head to heel. Before this the measurement was head to bottom, because the legs were curled up and hard to see.',
    bodyAr: 'طول طفلك نحو 25.6 سنتيمتراً من الرأس إلى الكعب. وقبل هذا كان القياس من الرأس إلى المقعدة، لأن الساقين كانتا مطويتين ويصعب رؤيتهما.',
    source: Source('NHS · Week 20', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-20/', labelAr: 'الصحة البريطانية · الأسبوع 20'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Sucking a thumb',
    titleAr: 'مص الإبهام',
    bodyEn: 'Your baby may be sucking their thumb, which builds the sucking reflex they will need to feed after the birth.',
    bodyAr: 'قد يمص طفلك إبهامه، وهذا يبني منعكس المص الذي سيحتاجه للرضاعة بعد الولادة.',
    source: Source('NHS · Week 20', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-20/', labelAr: 'الصحة البريطانية · الأسبوع 20'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'More active every day',
    titleAr: 'أنشط كل يوم',
    bodyEn: 'Your baby is getting more active: kicking, punching and turning around.',
    bodyAr: 'يزداد طفلك نشاطاً: يرفس ويكمش ويتقلب.',
    source: Source('NHS · Week 20', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-20/', labelAr: 'الصحة البريطانية · الأسبوع 20'),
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
    source: Source('NHS · Week 20', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-20/', labelAr: 'الصحة البريطانية · الأسبوع 20'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Cramp in your calves at night',
    titleAr: 'تشنج في ربلة الساق ليلاً',
    bodyEn: 'Sudden sharp pains in your calves are usually cramp, caused by muscle spasms. Rub the muscle hard, or pull your toes up towards your ankle.',
    bodyAr: 'الآلام الحادة المفاجئة في ربلة ساقك تشنج عضلي عادة. فافركي العضلة بقوة، أو اسحبي أصابع قدمك نحو كاحلك.',
    source: Source('NHS · Week 20', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-20/', labelAr: 'الصحة البريطانية · الأسبوع 20'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'You are halfway',
    titleAr: 'أنت في منتصف الطريق',
    bodyEn: 'You are halfway through the 40 weeks.',
    bodyAr: 'أنت في منتصف الأسابيع الأربعين.',
    source: Source('NHS · Week 20', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-20/', labelAr: 'الصحة البريطانية · الأسبوع 20'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The anomaly scan may be this week',
    titleAr: 'قد يكون التصوير التفصيلي هذا الأسبوع',
    bodyEn: 'You may have your anomaly scan now. The sonographer checks your baby\'s development and also looks at your placenta.',
    bodyAr: 'قد يكون تصويرك التفصيلي الآن. يفحص أخصائي التصوير نمو طفلك وينظر أيضاً إلى المشيمة.',
    source: Source('NHS · Week 20', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-20/', labelAr: 'الصحة البريطانية · الأسبوع 20'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The scan window, and why 21 is not late',
    titleAr: 'نافذة التصوير، ولماذا الأسبوع 21 ليس متأخراً',
    bodyEn: 'NICE offers the anomaly scan from 18 weeks and 0 days to 20 weeks and 6 days. The NHS books appointments up to 21 weeks, so a 21-week date is inside the national window, not late.',
    bodyAr: 'تحدد NICE التصوير التفصيلي بين الأسبوع 18 يوماً صفراً والأسبوع 20 يوماً ستة. وهيئة الصحة البريطانية تحجز المواعيد حتى الأسبوع 21، فموعد في الأسبوع 21 داخل النافذة الوطنية وليس متأخراً.',
    source: Source('NICE · NG201', 'https://www.nice.org.uk/guidance/ng201/chapter/Recommendations', labelAr: 'NICE · توصيات NG201'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Ask for your MAT B1',
    titleAr: 'اطلبي شهادة MAT B1',
    bodyEn: 'The MAT B1 form is issued from 20 weeks, and you need it to claim maternity pay and benefits. Ask your midwife or doctor for it.',
    bodyAr: 'تُصدر شهادة MAT B1 من الأسبوع 20، وتحتاجينها للمطالبة بأجر الأمومة والإعانات. اطلبيها من قابلتك أو طبيبتك.',
    source: Source('NHS · Week 20', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-20/', labelAr: 'الصحة البريطانية · الأسبوع 20'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
