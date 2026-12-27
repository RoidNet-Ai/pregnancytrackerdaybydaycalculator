// Week 9: the strawberry, the hormone peak, and the emotional week.
//
// The symptom list is still week 4's, so the pointer card is here again. What
// is new: hCG at its peak, the face and the tongue, the ridges where fingers
// will be, and the two things that are not symptoms at all - medicines and
// weight.
//
// 14 cards of its own, plus the 15 standing cards. Groups: the baby 6, her body
// 5, appointments 3.
//
// Sources read on 27 December 2026: the week 9 page and Tommy's week 9 page.

import '../spec.dart';

const week09Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About the size of a strawberry',
    titleAr: 'بحجم حبة فراولة',
    bodyEn: 'Your baby is around 22mm long from head to bottom this week, about the size of a strawberry.',
    bodyAr: 'طول طفلك هذا الأسبوع نحو 22 مليمتراً من الرأس إلى المقعدة، أي بحجم حبة فراولة.',
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The face is recognisable',
    titleAr: 'الوجه صار واضحاً',
    bodyEn: 'The face looks more like a face now: the eyes are protected by eyelids, there is a little mouth, and even a tongue with tiny taste buds.',
    bodyAr: 'الوجه أصبح أشبه بوجه: العينان محميتان بالجفون، وهناك فم صغير، ولسان عليه براعم تذوق دقيقة.',
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Ridges where the fingers will be',
    titleAr: 'أخاديد حيث ستكون الأصابع',
    bodyEn: 'The hands and feet are developing, but there are no fingers or toes yet, only grooves where they will grow.',
    bodyAr: 'تتكون اليدان والقدمان، لكن لا أصابع بعد، بل أخاديد ستنمو فيها.',
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Organs and bones are forming',
    titleAr: 'الأعضاء والعظام تتكون',
    bodyEn: 'All the major internal organs are developing - the heart, brain, lungs, kidneys and gut - and bones are starting to form.',
    bodyAr: 'كل الأعضاء الداخلية الرئيسية تتكون: القلب والدماغ والرئتان والكليتان والأمعاء، وتبدأ العظام بالتكون.',
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The eyes have colour now',
    titleAr: 'للعينين لون الآن',
    bodyEn: 'The eyes are bigger and have some pigment. It is a myth that all babies are born with blue eyes, and eye colour often changes after birth.',
    bodyAr: 'كبرت العينان وصار فيهما صباغ. ومن الخطأ الشائع أن كل الأطفال يولدون بعيون زرقاء، ولون العين يتغير غالباً بعد الولادة.',
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Boy or girl is not known yet',
    titleAr: 'لا يُعرف النوع بعد',
    bodyEn: 'The genitals are starting to take shape, but you will probably not find out whether it is a boy or a girl until the anomaly scan.',
    bodyAr: 'تبدأ الأعضاء التناسلية بالتشكل، لكنك غالباً لن تعرفي إن كان طفلك ذكراً أم أنثى قبل تصوير التشوهات.',
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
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
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensWeek: 4,
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The pregnancy hormone is at its peak',
    titleAr: 'هرمون الحمل في ذروته',
    bodyEn: 'Over the past few weeks hCG has been doubling every 2 or 3 days. At 9 weeks it is at its peak, which is why you may still feel unwell.',
    bodyAr: 'في الأسابيع الماضية كان هرمون hCG يتضاعف كل يومين أو ثلاثة. وهو في الأسبوع 9 في ذروته، ولهذا قد تشعرين بالتوعك.',
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'An emotional rollercoaster',
    titleAr: 'تقلب عاطفي',
    bodyEn: 'High levels of progesterone and oestrogen can make the emotions swing hard. Some women describe this stretch as a rollercoaster.',
    bodyAr: 'ارتفاع البروجسترون والإستروجين قد يجعل المشاعر تتقلب بشدة. وبعض النساء يصفن هذه الفترة بأنها كالسفينة المتأرجحة.',
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Little and often keeps sickness down',
    titleAr: 'قليل ومتكرر يخفف الغثيان',
    bodyEn: 'Eating little and often keeps your blood sugar steady, which can reduce morning sickness.',
    bodyAr: 'الأكل القليل المتكرر يحفظ سكر الدم مستقراً، وهذا قد يخفف غثيان الحمل.',
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Snacks that hold you',
    titleAr: 'وجبات خفيفة تسندك',
    bodyEn: 'A boiled egg with wholemeal toast, hummus with carrot sticks, or pitta with grated cheese will do more for you than biscuits.',
    bodyAr: 'بيضة مسلوقة مع خبز أسمر، أو حمص مع أعواد الجزر، أو خبز مع جبنة مبروشة، أنفع لك من البسكويت.',
    source: Source('NHS · Week 9', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-9/', labelAr: 'الصحة البريطانية · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Check every medicine',
    titleAr: 'تحققي من كل دواء',
    bodyEn: 'Paracetamol is fine for a headache, but not every over-the-counter medicine is safe in pregnancy. Check each one before you take it.',
    bodyAr: 'الباراسيتامول مناسب للصداع، لكن ليس كل دواء يُباع دون وصفة آمناً في الحمل. تحققي من كل دواء قبل أخذه.',
    source: Source('Tommy\'s · Week 9', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/9-weeks-pregnant', labelAr: 'توميز · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Weight is not about dieting',
    titleAr: 'الوزن ليس حمية',
    bodyEn: 'Dieting in pregnancy is not recommended. Looking after your weight means eating healthily and staying active, which lowers the risk of high blood pressure.',
    bodyAr: 'الحمية في الحمل لا يُنصح بها. والعناية بوزنك تعني غذاءً صحياً وحركة، وهذا يقلل خطر ارتفاع ضغط الدم.',
    source: Source('Tommy\'s · Week 9', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/9-weeks-pregnant', labelAr: 'توميز · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Anxiety after a loss',
    titleAr: 'القلق بعد فقد سابق',
    bodyEn: 'If you are pregnant after a loss, the anxiety can be heavy, especially while you are keeping the news to yourself. Tell your midwife or GP.',
    bodyAr: 'إن كان حملك بعد فقد سابق فقد يكون القلق ثقيلاً، خاصة وأنت تكتمين الخبر. أخبري قابلتك أو طبيبتك.',
    source: Source('Tommy\'s · Week 9', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/9-weeks-pregnant', labelAr: 'توميز · الأسبوع 9'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
