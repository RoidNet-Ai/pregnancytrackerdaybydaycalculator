// Week 13: the peach, the second trimester, and the teeth.
//
// The NHS symptom list changes shape here - gums, nosebleeds, cramps, hot
// flushes and urine infections join it - so week 13 stops pointing at week 4
// and writes what is new to this stretch. The items that already have a home
// elsewhere in the app are not copied: the pointer stays for the rest.
//
// 17 cards of its own, plus the 15 standing cards. Groups: the baby 4, her body
// 9, appointments 2.
//
// Sources read on 27 December 2026: the week 13 page.

import '../spec.dart';

const week13Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About the size of a peach',
    titleAr: 'بحجم حبة خوخ',
    bodyEn: 'Your baby is around 7.4cm long this week, about the size of a peach.',
    bodyAr: 'طول طفلك هذا الأسبوع نحو 7.4 سنتيمترات، أي بحجم حبة خوخ.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Ovaries or testes are complete',
    titleAr: 'المبايض أو الخصيتان اكتملتا',
    bodyEn: 'Inside, the ovaries or the testes are fully developed, and final touches are being made on the outside.',
    bodyAr: 'في الداخل اكتمل تكوّن المبايض أو الخصيتين، وتُجرى اللمسات الأخيرة في الخارج.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Movements become deliberate',
    titleAr: 'الحركات تصبح مقصودة',
    bodyEn: 'Your baby is moving around. The movements start jerky and random, and then begin to look deliberate.',
    bodyAr: 'طفلك يتحرك داخل الرحم. تبدأ الحركات متعثرة وعشوائية، ثم تصبح أشبه بشيء مقصود.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'You may not feel it until week 17',
    titleAr: 'قد لا تشعرين بها قبل الأسبوع 17',
    bodyEn: 'Your baby is moving, but you may not feel any of it until around week 17.',
    bodyAr: 'طفلك يتحرك، لكنك قد لا تشعرين بشيء قبل الأسبوع 17 تقريباً.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The second trimester symptoms, all together',
    titleAr: 'أعراض الثلث الثاني مجتمعة',
    bodyEn: 'Sore breasts, headaches, indigestion, dizziness, cramps, nosebleeds and the rest are written once for the whole trimester. Tap to open them.',
    bodyAr: 'ألم الثديين والصداع وعسر الهضم والدوخة والتشنّج ونزيف الأنف وغيرها مكتوبة مرة واحدة لكل الثلث. اضغطي لفتحها.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'A small bump appears',
    titleAr: 'يظهر بطن صغير',
    bodyEn: 'A small bump may now be visible as the womb grows upwards and outwards.',
    bodyAr: 'قد يظهر الآن بطن صغير، إذ ينمو الرحم صعوداً وإلى الخارج.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The constant need to pee eases',
    titleAr: 'الحاجة الدائمة للتبول تخف',
    bodyEn: 'If you have been needing to pee more often, that should stop now as the womb moves away from the bladder.',
    bodyAr: 'إن كنت تتبولين كثيراً فقد يخف ذلك الآن، إذ يبتعد الرحم عن المثانة.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'More blood, and more desire',
    titleAr: 'دم أكثر ورغبة أكثر',
    bodyEn: 'There is a lot more blood pumping around your pelvic area. Some women find that increases their sex drive, and it can make you thirstier.',
    bodyAr: 'يتدفق دم أكثر بكثير في منطقة الحوض. وبعض النساء يجدن أن ذلك يزيد الرغبة، وقد يزيد العطش أيضاً.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Sex is safe',
    titleAr: 'الجماع آمن',
    bodyEn: 'Sex during pregnancy is perfectly safe, unless your midwife or doctor has advised you otherwise.',
    bodyAr: 'الجماع في الحمل آمن تماماً، إلا إن نصحتك قابلتك أو طبيبتك بغير ذلك.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Swollen, bleeding gums',
    titleAr: 'لثة متورمة تنزف',
    bodyEn: 'Swollen, painful and bleeding gums are common in pregnancy. Clean your teeth twice a day and use a soft brush.',
    bodyAr: 'تورّم اللثة وألمها ونزيفها شائعة في الحمل. نظفي أسنانك مرتين يومياً واستخدمي فرشاة ناعمة.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'If you are sick, rinse your mouth',
    titleAr: 'إن تقيأت فاشطفي فمك',
    bodyEn: 'Vomit is acidic. Rinsing your mouth with water after being sick flushes the acid away and protects your teeth.',
    bodyAr: 'القيء حمضي. وشطف الفم بالماء بعده يزيل الحمض ويحمي أسنانك.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Elbows, wrists and fingers',
    titleAr: 'مرفقان ورسغان وأصابع',
    bodyEn: 'The arms have grown a lot. The elbows, wrists and hands with fingers can now be seen clearly on a 3D ultrasound.',
    bodyAr: 'نمت الذراعان كثيراً. ويمكن الآن رؤية المرفقين والرسغين واليدين بأصابعها بوضوح في تصوير ثلاثي الأبعاد.',
    source: Source('Tommy\'s · Week 13', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/13-weeks-pregnant', labelAr: 'توميز · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The sex may be seen at the 20-week scan',
    titleAr: 'قد يُعرف النوع في تصوير الأسبوع 20',
    bodyEn: 'The external genitalia are growing, and you may be able to find out the sex at your 20-week scan.',
    bodyAr: 'تنمو الأعضاء التناسلية الخارجية، وقد تتمكنين من معرفة النوع في تصوير الأسبوع 20.',
    source: Source('Tommy\'s · Week 13', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/13-weeks-pregnant', labelAr: 'توميز · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Free dental care',
    titleAr: 'علاج أسنان مجاني',
    bodyEn: 'You are entitled to free NHS dental care during pregnancy and for a year after the birth. Ask your doctor or midwife for a maternity exemption certificate.',
    bodyAr: 'يحق لك علاج أسنان مجاني في الحمل وفي السنة التي تليه. اطلبي شهادة إعفاء الأمومة من طبيبتك أو قابلتك.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Ask about contraception for after',
    titleAr: 'اسألي عن مانع بعد الولادة',
    bodyEn: 'Getting pregnant again may be the last thing on your mind, but too short a gap between babies causes problems. Your midwife can help you choose.',
    bodyAr: 'قد لا تفكرين في حمل آخر الآن، لكن الفاصل القصير بين الحملين يسبب مشكلات. وقابلتك تساعدك في الاختيار.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ----------------------------------------------------------- when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Chickenpox or rubella contact',
    titleAr: 'مخالطة الجدري أو الحصبة الألمانية',
    bodyEn: 'Avoid contact with anyone who has chickenpox or rubella, and tell your doctor or midwife straight away if you think you could be infected.',
    bodyAr: 'تجنبي مخالطة من لديه جدري الماء أو الحصبة الألمانية، وأخبري طبيبتك أو قابلتك فوراً إن ظننت أنك مصابة.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Cat litter',
    titleAr: 'صندوق فضلات القط',
    bodyEn: 'If you have a cat, get someone else to empty the litter tray. The faeces can carry a bug that causes toxoplasmosis, which can damage your baby.',
    bodyAr: 'إن كان عندك قط فليُفرغ شخص آخر صندوق فضلاته. فالفضلات قد تحمل جرثومة تسبب داء المقوسات، وقد تؤذي طفلك.',
    source: Source('NHS · Week 13', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-13/', labelAr: 'الصحة البريطانية · الأسبوع 13'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
