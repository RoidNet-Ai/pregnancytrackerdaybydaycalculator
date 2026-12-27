// Week 16: the midwife visit, the results, and the gas you cannot smell.
//
// This is the week the care gets concrete: a blood pressure, a urine sample,
// the results of the booking bloods, the whooping cough vaccine and a carbon
// monoxide reading. The symptoms themselves live in the trimester's set, and
// the card that opens it is here.
//
// 21 cards of its own, plus the 15 standing cards. Groups: the baby 4, her body
// 5, appointments 8, what to ask 1, what to avoid 2, when to call 1.
//
// Sources read on 27 December 2026: the week 16 page and Tommy's week 16 page.

import '../spec.dart';

const week16Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A fist that grips the cord',
    titleAr: 'قبضة تمسك الحبل',
    bodyEn: 'The nervous system is growing and the muscles in the tiny limbs can flex. Your baby can make a fist, and might grab and pull the umbilical cord.',
    bodyAr: 'ينمو الجهاز العصبي وتستطيع عضلات الأطراف الصغيرة الانقباض. فطفلك يقبض كفه، وقد يمسك الحبل السري ويشده.',
    source: Source('Tommy\'s · Week 16', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/16-weeks-pregnant', labelAr: 'توميز · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A face with no control yet',
    titleAr: 'وجه بلا تحكم بعد',
    bodyEn: 'Your baby is starting to pull faces, but any smiling or frowning is random, because the muscles are not under control yet.',
    bodyAr: 'بدأ طفلك يغيّر ملامح وجهه، لكن الابتسام أو التقطيب عشوائي، لأن العضلات ليست تحت سيطرته بعد.',
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Arms and legs begin to move',
    titleAr: 'الذراعان والساقان تتحركان',
    bodyEn: 'The nervous system is developing enough for your baby to move their arms and legs. The hands can form fists, and there may be punching too.',
    bodyAr: 'يتطور الجهاز العصبي بما يكفي لتحريك الذراعين والساقين، وتستطيع الكفان الانقباض. وقد تبدأ الرفسات داخل بطنك.',
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A flutter could be the first movement',
    titleAr: 'الرفّة قد تكون أول حركة',
    bodyEn: 'A flutter or a bubbling feeling could be your baby moving. Movements can feel like a kick, a flutter, a swish or a roll.',
    bodyAr: 'الرفّة أو الإحساس بالفقاعات قد تكون حركة طفلك. والحركة قد تشبه رفسة أو رفّة أو انزلاقاً أو تدحرجاً.',
    source: Source('Tommy\'s · Week 16', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/16-weeks-pregnant', labelAr: 'توميز · الأسبوع 16'),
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
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Constipation is common now',
    titleAr: 'الإمساك شائع الآن',
    bodyEn: 'Constipation is common in early pregnancy: it is hard to poo, and it can leave you bloated, sick and sore.',
    bodyAr: 'الإمساك شائع في الحمل المبكر: يصعب عليك التبرز، وقد يتركك منتفخة وغثيثة ومتألمة.',
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Easing constipation',
    titleAr: 'تخفيف الإمساك',
    bodyEn: 'Eat more fibre: wholemeal bread, fruit and veg, beans and lentils. Drink plenty of water and keep moving. Iron tablets can make it worse, so ask before you stop one.',
    bodyAr: 'أكثري من الألياف: خبز أسمر وفواكه وخضار وبقول. واشربي ماء كثيراً وتحركي. وأقراص الحديد قد تزيده، فاسألي قبل أن تتوقفي عن واحدة.',
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Varicose veins',
    titleAr: 'الدوالي',
    bodyEn: 'Varicose veins are swollen veins, blue or dark purple and often lumpy. They rarely need treatment, but tell your doctor if they hurt, because they can raise the risk of a clot.',
    bodyAr: 'الدوالي أوردة متضخمة، زرقاء أو بنفسجية، وغالباً نافرة. ونادراً ما تحتاج علاجاً، لكن أخبري طبيبتك إن كانت تؤلمك، لأنها قد ترفع خطر الجلطة.',
    source: Source('Tommy\'s · Week 16', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/16-weeks-pregnant', labelAr: 'توميز · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Leg cramps that wake you',
    titleAr: 'تشنجات الساق التي توقظك',
    bodyEn: 'If sharp pains in your leg keep you awake, exercise your legs, ankles and feet gently during the day.',
    bodyAr: 'إن كانت الآلام الحادة في ساقك تمنعك من النوم، فحركي ساقيك وكاحليك وقدَميك بلطف خلال النهار.',
    source: Source('Tommy\'s · Week 16', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/16-weeks-pregnant', labelAr: 'توميز · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'You may hear the heartbeat',
    titleAr: 'قد تسمعين النبض',
    bodyEn: 'You may see a midwife around now, who will weigh you and ask how you are getting on. You might hear your baby\'s heartbeat for the first time.',
    bodyAr: 'قد ترين قابلة في هذه الفترة، ستزنك وتسأل عن حالك. وقد تسمعين نبض طفلك لأول مرة.',
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The booking blood results',
    titleAr: 'نتائج تحاليل الحجز',
    bodyEn: 'You will get the results of the blood tests taken at your booking appointment.',
    bodyAr: 'ستحصلين على نتائج تحاليل الدم التي أُخذت في موعد الحجز.',
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Three infections are screened for',
    titleAr: 'ثلاثة التهابات تُفحص',
    bodyEn: 'You will probably have been offered tests for HIV, hepatitis B and syphilis. If one is found, your midwife or doctor will talk you through protecting your baby.',
    bodyAr: 'غالباً عُرضت عليك فحوص لفيروس نقص المناعة والتهاب الكبد B والزهري. وإن وُجد أحدها فستشرح لك قابلتك أو طبيبتك كيف تحمين طفلك.',
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Blood pressure and a urine sample',
    titleAr: 'ضغط الدم وعينة بول',
    bodyEn: 'Your blood pressure will be checked and your urine tested for protein, which can be an early sign of pre-eclampsia.',
    bodyAr: 'سيُقاس ضغط دمك ويُفحص بولك بحثاً عن البروتين، وقد يكون وجوده علامة مبكرة على تسمم الحمل.',
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Carbon monoxide is tested now',
    titleAr: 'فحص أول أكسيد الكربون الآن',
    bodyEn: 'Carbon monoxide tests are now done at midwife appointments. You cannot see, smell or taste the gas, and it comes from cigarette smoke or faulty appliances.',
    bodyAr: 'تُجرى فحوص أول أكسيد الكربون الآن في مواعيد القابلة. فالغاز لا يُرى ولا يُشم ولا يُتذوق، ومصدره دخان السجائر أو أجهزة معطلة.',
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The second appointment checks growth',
    titleAr: 'الموعد الثاني يفحص النمو',
    bodyEn: 'You will have a second appointment with your midwife to check your baby\'s growth. If you were given a booklet of pregnancy notes, take it with you.',
    bodyAr: 'سيكون لك موعد ثانٍ مع قابلتك لفحص نمو طفلك. وإن أُعطيت كتيب متابعة الحمل فلا تنسي أخذه معك.',
    source: Source('Tommy\'s · Week 16', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/16-weeks-pregnant', labelAr: 'توميز · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'If your blood is rhesus negative',
    titleAr: 'إن كان دمك سالب الريسوس',
    bodyEn: 'The booking bloods find out whether your blood is rhesus negative. That is not a problem in a first pregnancy, but later babies may need anti-D injections to protect them.',
    bodyAr: 'تكشف تحاليل الحجز إن كان دمك سالب الريسوس. وهذا ليس مشكلة في الحمل الأول، لكن الأطفال اللاحقين قد يحتاجون إبراً واقية تسمى مضاد D.',
    source: Source('Tommy\'s · Week 16', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/16-weeks-pregnant', labelAr: 'توميز · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The whooping cough vaccine',
    titleAr: 'لقاح السعال الديكي',
    bodyEn: 'Your GP or midwife will offer you the whooping cough vaccine around this time. It is safe in pregnancy and protects your baby in the first weeks of life.',
    bodyAr: 'ستعرض عليك طبيبتك أو قابلتك لقاح السعال الديكي في هذه الفترة. وهو آمن في الحمل ويحمي طفلك في أسابيعه الأولى.',
    source: Source('Tommy\'s · Week 16', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/16-weeks-pregnant', labelAr: 'توميز · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask about how you feel',
    titleAr: 'اسألي عن شعورك',
    bodyEn: 'If you feel anxious, tell someone close to you, and ask your midwife about anything that worries you. If it keeps going, say so to your doctor.',
    bodyAr: 'إن كنت قلقة فتكلمي مع من هو قريب منك، واسألي قابلتك عن أي شيء يقلقك. وإن استمر الأمر فأخبري طبيبتك.',
    source: Source('Tommy\'s · Week 16', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/16-weeks-pregnant', labelAr: 'توميز · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ------------------------------------------------------------ what to avoid
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'No lying on your back from now',
    titleAr: 'لا تستلقي على ظهرك من الآن',
    bodyEn: 'After 16 weeks, lying on your back can cause low blood pressure and dizziness. Do not stay on your back for long, and tell any exercise instructor you are pregnant.',
    bodyAr: 'بعد الأسبوع 16 قد يسبب الاستلقاء على ظهرك انخفاض ضغط الدم ودوخة. فلا تبقي على ظهرك طويلاً، وأخبري مدربة التمارين بأنك حامل.',
    source: Source('Tommy\'s · Week 16', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/16-weeks-pregnant', labelAr: 'توميز · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Cleaning products',
    titleAr: 'منتجات التنظيف',
    bodyEn: 'Avoid cleaning sprays and aerosols, and keep the windows open while you use other cleaning products.',
    bodyAr: 'تجنبي بخاخات التنظيف والرشّاشات، وافتحي النوافذ عند استعمال بقية منتجات التنظيف.',
    source: Source('Tommy\'s · Week 16', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/16-weeks-pregnant', labelAr: 'توميز · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ----------------------------------------------------------- when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Check your detector',
    titleAr: 'تحققي من جهاز الإنذار',
    bodyEn: 'If you have a carbon monoxide detector, check it works. Press the test button; if it does not beep, change the battery or the detector.',
    bodyAr: 'إن كان عندك جهاز إنذار لأول أكسيد الكربون فتحققي أنه يعمل. اضغطي زر الاختبار؛ فإن لم يصدر صوتاً فبدلي البطارية أو الجهاز.',
    source: Source('NHS · Week 16', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-16/', labelAr: 'الصحة البريطانية · الأسبوع 16'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
