// Week 37: full term, and the week the bump has usually dropped.
//
// What is new this week: the word "full term" and what it means for a birth
// now, the 95 in 100 who are head down and the few who are not, twins arriving
// early, the relief that comes when the baby settles, the one position the NHS
// suggests, and the two things that are expected rather than alarming.
//
// The piles, the heartburn and the general advice are not here: the second
// trimester's set and the shared sets own them, and a week that repeated them
// would be the copy that drifts.
//
// NO RED-FLAG CARDS IN THIS WEEK, deliberately. The pre-eclampsia list, the
// itching and the movement flags are the same sentences in every pack from 36
// to 42, and seven copies is the repetition the brief forbids. The late
// pregnancy red-flag set is being added to shared_sets by the wiring lane; when
// it exists this week carries one card that opens it, with one flag of this
// week's own inside it. Until then the week has no flags group, and the gap is
// named in the report rather than filled with a seventh copy.
//
// 12 cards of its own, plus the 15 standing cards. Groups: the baby 5, her
// body 4, appointments 1, what to ask 2, what to avoid 0, when to call 0.
//
// Sources read on 27 December 2026: the NHS week 37 page, the NHS appointments
// page, and the Tommy's week 37 page.

import '../spec.dart';

const week37Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'What full term means',
    titleAr: 'ماذا يعني تمام الحمل',
    bodyEn: 'The baby is probably big enough and mature enough to survive outside, so a birth from now on is not an early birth.',
    bodyAr: 'طفلك الآن على الأرجح كبير وناضج بما يكفي للحياة خارج الرحم، فالولادة من الآن ليست ولادة مبكرة.',
    source: Source('NHS · Week 37', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-37/', labelAr: 'الصحة البريطانية · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A leek long, and practising faces',
    titleAr: 'بطول عود كرّاث، يتدرب على تعبيرات وجهه',
    bodyEn: 'The baby is more than 48cm from head to heel, about the length of a leek, and is practising facial expressions such as frowning and smiling.',
    bodyAr: 'طول طفلك أكثر من 48 سنتيمتراً من الرأس إلى الكعب، نحو طول عود الكرّاث، وهو يتدرب على تعبيرات وجهه، فيعبس ويبتسم.',
    source: Source('Tommy\'s · Week 37', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/37-weeks-pregnant', labelAr: 'توميز · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Where almost every baby is lying',
    titleAr: 'أين يكون معظم الأطفال الآن',
    bodyEn: 'Around 95 in 100 babies are head down and facing your back, which is the best position for labour.',
    bodyAr: 'نحو 95 من كل 100 طفل صار رأسه إلى الأسفل ووجهه إلى ظهرك، وهو أفضل وضع للمخاض.',
    source: Source('NHS · Week 37', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-37/', labelAr: 'الصحة البريطانية · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'If yours is one of the five',
    titleAr: 'إن كان طفلك من الخمسة',
    bodyEn: 'If the baby is still breech there is time to turn, and some babies do not settle into position until labour starts.',
    bodyAr: 'إن كان طفلك ما زال مقعدياً فما زال أمامه وقت ليستدير، وبعض الأطفال لا يستقرون في وضعهم إلا مع بدء المخاض.',
    source: Source('NHS · Week 37', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-37/', labelAr: 'الصحة البريطانية · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Twins come earlier than the date says',
    titleAr: 'التوأم يأتي قبل الموعد',
    bodyEn: 'Twin pregnancies rarely go beyond 38 weeks, so if you are carrying twins you will probably give birth this week.',
    bodyAr: 'حمل التوأم قلّ أن يتجاوز الأسبوع 38، فإن كنت حاملاً بتوأم فالأرجح أن تلدي هذا الأسبوع.',
    source: Source('NHS · Week 37', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-37/', labelAr: 'الصحة البريطانية · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Breathing gets easier again',
    titleAr: 'يعود النفس أسهل',
    bodyEn: 'As the baby moves down, heartburn, indigestion and needing to pee every few minutes can all ease. The relief comes from the change in position, not from labour starting.',
    bodyAr: 'مع نزول الطفل قد تخف الحرقة وعسر الهضم والحاجة إلى التبول كل بضع دقائق. وهذا الارتياح سببه تغيّر الوضع، لا بداية المخاض.',
    source: Source('NHS · Week 37', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-37/', labelAr: 'الصحة البريطانية · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The one position the NHS suggests',
    titleAr: 'الوضع الوحيد الذي تنصح به الصحة البريطانية',
    bodyEn: 'Lean forwards when you sit, with your hips above your knees. It is not a proven technique, but many women say it helps a baby settle, and it will not do any harm.',
    bodyAr: 'ميلي إلى الأمام في جلستك، واجعل وركيك أعلى من ركبتيك. وهو ليس أسلوباً مثبتاً، لكن نساء كثيرات يقلن إنه يساعد الطفل على النزول، وهو لا يضر.',
    source: Source('NHS · Week 37', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-37/', labelAr: 'الصحة البريطانية · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'More discharge, more tightenings',
    titleAr: 'إفراز أكثر وشدّات أكثر',
    bodyEn: 'Both are expected now. The tightenings are Braxton Hicks, they can be uncomfortable, but they should not be painful.',
    bodyAr: 'هذان متوقعان الآن. والشدّات هي تقلصات براكستون هيكس، وقد تكون مزعجة، لكنها لا تكون مؤلمة.',
    source: Source('NHS · Week 37', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-37/', labelAr: 'الصحة البريطانية · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The sudden urge to spring clean',
    titleAr: 'الرغبة المفاجئة في التنظيف',
    bodyEn: 'That burst of energy is the nesting instinct. Do not overdo it, and rest as much as you can.',
    bodyAr: 'هذه الطاقة المفاجئة غريزة التعشيش. لا ترهقي نفسك، وارتاحي ما استطعت.',
    source: Source('NHS · Week 37', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-37/', labelAr: 'الصحة البريطانية · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'What the next appointment is for',
    titleAr: 'لماذا الموعد القادم',
    bodyEn: 'The midwife feels the bump to check the baby\'s position, measures it, checks your blood pressure and urine, and asks about movements and how you are feeling.',
    bodyAr: 'تتحسس القابلة بطنك لتعرف وضع الطفل، وتقيسه، وتفحص ضغط دمك وبولك، وتسأل عن حركة الطفل وعن حالك.',
    source: Source('NHS · Antenatal appointments', 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-care-and-appointments/', labelAr: 'الصحة البريطانية · مواعيد الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'The bag, if it is not packed',
    titleAr: 'الحقيبة، إن لم تكن جاهزة',
    bodyEn: 'Tommy\'s puts the hospital bag in the title of this week, and the list itself is the NHS one. Pack from that list rather than from memory.',
    bodyAr: 'توميز تجعل حقيبة المستشفى عنوان هذا الأسبوع، والقائمة نفسها قائمة الصحة البريطانية. جهزيها من القائمة لا من الذاكرة.',
    source: Source('Tommy\'s · Week 37', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/37-weeks-pregnant', labelAr: 'توميز · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'The week to slow down',
    titleAr: 'أسبوع التمهّل',
    bodyEn: 'If you are still working, or still doing everything at home, the NHS suggests resting as much as possible from now.',
    bodyAr: 'إن كنت ما زلت تعملين، أو ما زلت تقومين بكل شيء في البيت، فتنصح الصحة البريطانية بالراحة قدر الإمكان من الآن.',
    source: Source('NHS · Week 37', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-37/', labelAr: 'الصحة البريطانية · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
