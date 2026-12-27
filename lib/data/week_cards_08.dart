// Week 8: the raspberry, and the week the embryo becomes a foetus.
//
// The symptom list on the NHS page is still week 4's, so the pointer card is
// here once more. This is the last week that repeats it: from week 9 the lists
// start to differ and the weeks write their own again.
//
// 12 cards of its own, plus the 15 standing cards. Groups: the baby 6, her body
// 5, appointments 1.
//
// Sources read on 27 December 2026: the week 8 page and antenatal care and
// appointments.

import '../spec.dart';

const week08Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About the size of a raspberry',
    titleAr: 'بحجم حبة توت العليق',
    bodyEn: 'Your baby is now around 16mm long, about the size of a raspberry, and by next week will be twice that.',
    bodyAr: 'طول طفلك الآن نحو 16 مليمتراً، بحجم حبة توت العليق، وسيتضاعف بحلول الأسبوع القادم.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The head starts to uncurl',
    titleAr: 'الرأس يبدأ بالانفراج',
    bodyEn: 'The tiny head has started to uncurl a little, and the arms are longer than the legs for now.',
    bodyAr: 'بدأ الرأس الصغير بالانفراج قليلاً، والذراعان أطول من الساقين في هذه المرحلة.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The knees and toes are still to come',
    titleAr: 'الركب والأصابع لم تتكون بعد',
    bodyEn: 'The legs are getting longer, but the knees, ankles, thighs and toes have not developed yet.',
    bodyAr: 'تطول الساقان، لكن الركبتين والكاحلين والفخذين وأصابع القدم لم تتكون بعد.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Now it is called a foetus',
    titleAr: 'الآن يُسمى جنيناً',
    bodyEn: 'Around now the embryo becomes a foetus. The word means offspring in Latin.',
    bodyAr: 'في هذه المرحلة يتحول المضغة إلى جنين. والكلمة تعني النسل في اللاتينية.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The placenta sends out branches',
    titleAr: 'المشيمة ترسل فروعاً',
    bodyEn: 'The placenta is getting ready to feed your baby and take away waste, and it is sprouting little branches to attach to the wall of the womb.',
    bodyAr: 'تستعد المشيمة لتغذية طفلك وإزالة الفضلات، وهي تنبت فروعاً صغيرة لتلتصق بجدار الرحم.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The face is recognisable',
    titleAr: 'الوجه صار واضحاً',
    bodyEn: 'The forming head, eyes, arms and legs are now recognisable.',
    bodyAr: 'الرأس والعينان والذراعان والساقان أصبحت واضحة الآن.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The symptoms are the same as week 4',
    titleAr: 'الأعراض هي نفسها كما في الأسبوع 4',
    bodyEn: 'The early symptoms have not changed. Tap to open the full set from week 4.',
    bodyAr: 'الأعراض المبكرة لم تتغير. اضغطي لفتح القائمة الكاملة من الأسبوع 4.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensWeek: 4,
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Bloated, but not showing',
    titleAr: 'انتفاخ دون ظهور',
    bodyEn: 'You may feel bloated and your breasts may be slightly swollen, but it will probably be a few more weeks before you look pregnant.',
    bodyAr: 'قد تشعرين بانتفاخ وببعض التورم في ثدييك، لكن ظهور البطن قد يتأخر أسابيع أخرى.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The womb presses on the bladder',
    titleAr: 'الرحم يضغط على المثانة',
    bodyEn: 'You may be peeing more often because the growing womb presses on your bladder. Drink plenty in the day and less in the evening.',
    bodyAr: 'قد تتبولين أكثر لأن الرحم النامي يضغط على مثانتك. فاشربي كثيراً في النهار وأقل في المساء.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The pregnancy blues',
    titleAr: 'كآبة الحمل',
    bodyEn: 'There may be times when you feel anxious and stressed. Rest, eat small healthy meals, and share your worries with your midwife or doctor.',
    bodyAr: 'قد تمر عليك أوقات تشعرين فيها بالقلق والتوتر. فاستريحي، وكلي وجبات صغيرة صحية، وشاركي مخاوفك مع قابلتك أو طبيبتك.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Six small meals',
    titleAr: 'ست وجبات صغيرة',
    bodyEn: 'Eating 6 small healthy meals a day is easier on the sickness than three large ones.',
    bodyAr: 'ست وجبات صغيرة صحية في اليوم أسهل على الغثيان من ثلاث وجبات كبيرة.',
    source: Source('NHS · Week 8', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-8/', labelAr: 'الصحة البريطانية · الأسبوع 8'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'This is when the booking appointment happens',
    titleAr: 'الآن موعد الحجز',
    bodyEn: 'The booking appointment takes about an hour, and it is where your care is planned for the whole pregnancy. The appointments page carries the week it should happen by.',
    bodyAr: 'موعد الحجز يستغرق نحو ساعة، وفيه تُخطط رعايتك لكل الحمل. وصفحة المواعيد تحمل الأسبوع الذي يُفترض أن يقع فيه.',
    source: Source('NHS · Antenatal care', 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-care-and-appointments/', labelAr: 'الصحة البريطانية · رعاية الحمل والمواعيد'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
