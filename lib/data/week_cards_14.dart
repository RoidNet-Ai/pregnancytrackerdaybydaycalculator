// Week 14: the kiwi, the placenta in detail, and the first yellow stain.
//
// The symptom list is still the week 13 one, so the pointer card opens the set
// written once. What is new: how the placenta works and why the two bloods do
// not mix, colostrum in the bra, sleep positions, and a baby that is already
// passing urine.
//
// 12 cards of its own, plus the 15 standing cards. Groups: the baby 4, her body
// 5, appointments 1, when to call 1.
//
// Sources read on 27 December 2026: the week 14 page.

import '../spec.dart';

const week14Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About the size of a kiwi fruit',
    titleAr: 'بحجم حبة كيوي',
    bodyEn: 'Your baby is around 8.5cm long from head to bottom, about the size of a kiwi fruit. The head is getting rounder and more in proportion.',
    bodyAr: 'طول طفلك نحو 8.5 سنتيمترات من الرأس إلى المقعدة، أي بحجم حبة كيوي. والرأس يستدير ويصبح أكثر تناسباً.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Your baby is having a wee',
    titleAr: 'طفلك يتبول',
    bodyEn: 'Your baby swallows small amounts of amniotic fluid, the kidneys filter it, and it passes back out as urine.',
    bodyAr: 'يبتلع طفلك كميات صغيرة من السائل الأمنيوسي، وتصفيه الكليتان، ثم يخرج بولاً.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The heartbeat may be heard',
    titleAr: 'قد يُسمع نبض القلب',
    bodyEn: 'Your baby is kicking around, though you probably will not feel it. Your midwife might be able to hear the heartbeat with a handheld monitor on your tummy.',
    bodyAr: 'طفلك يرفس، وإن كنت غالباً لن تشعري بذلك. وقد تستطيع قابلتك سماع النبض بجهاز محمول على بطنك.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Two bloods that do not mix',
    titleAr: 'دمان لا يختلطان',
    bodyEn: 'Your blood and your baby\'s blood come close together in the placenta but do not mix, because different blood groups mixing could be dangerous.',
    bodyAr: 'يقترب دمك من دم طفلك في المشيمة لكنهما لا يختلطان، لأن اختلاط فصيلتين مختلفتين قد يكون خطيراً.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The symptoms are in week 13 and week 4',
    titleAr: 'الأعراض في الأسبوعين 13 و4',
    bodyEn: 'This week\'s list is the week 13 one plus the early symptoms. Tap to open the set written once.',
    bodyAr: 'قائمة هذا الأسبوع هي قائمة الأسبوع 13 مع الأعراض المبكرة. اضغطي لفتح القائمة المكتوبة مرة واحدة.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensWeek: 13,
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'What the placenta does now',
    titleAr: 'ما تفعله المشيمة الآن',
    bodyEn: 'The placenta is full of blood. It pumps out nutrients, oxygen and hormones, and removes waste such as carbon dioxide.',
    bodyAr: 'المشيمة مليئة بالدم. وهي تضخ الغذاء والأكسجين والهرمونات، وتزيل الفضلات مثل ثاني أكسيد الكربون.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Yellow stains in your bra',
    titleAr: 'بقع صفراء في حمالتك',
    bodyEn: 'Yellow stains are probably colostrum, the first milk. If you are worried about any change in your breasts, ask your midwife or doctor to look.',
    bodyAr: 'البقع الصفراء هي غالباً اللبأ، وهو الحليب الأول. وإن قلقت من أي تغيّر في ثدييك فاطلبي من قابلتك أو طبيبتك فحصه.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Sleeping on your stomach',
    titleAr: 'النوم على بطنك',
    bodyEn: 'Early on it is fine to sleep on your stomach. It will stop being comfortable as the bump grows.',
    bodyAr: 'في البداية لا بأس بالنوم على بطنك. وسيصبح غير مريح مع نمو البطن.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Relationships come under strain',
    titleAr: 'العلاقة قد تتعرض لضغط',
    bodyEn: 'Relationships can come under strain in pregnancy, for all kinds of reasons. Talk about how you feel, and tell your doctor or midwife if you are not coping.',
    bodyAr: 'قد تتعرض العلاقة لضغط في الحمل لأسباب كثيرة. تكلمي عما تشعرين به، وأخبري طبيبتك أو قابلتك إن لم تعودي قادرة على التكيف.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Most people tell work after the scan',
    titleAr: 'معظمهن يخبرن العمل بعد التصوير',
    bodyEn: 'Many women tell their employer after the first pregnancy scan.',
    bodyAr: 'كثير من النساء يخبرن جهة عملهن بعد تصوير الحمل الأول.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Ask to listen to the heartbeat',
    titleAr: 'اطلبي سماع النبض',
    bodyEn: 'You can ask your midwife to listen to the heartbeat at a routine appointment, though it is often hard for them to find this early.',
    bodyAr: 'يمكنك أن تطلبي من قابلتك سماع النبض في موعد روتيني، وإن كان العثور عليه صعباً في هذه المرحلة المبكرة.',
    source: Source('Tommy\'s · Week 14', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/14-weeks-pregnant', labelAr: 'توميز · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  // ----------------------------------------------------------- when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Travel and the Zika virus',
    titleAr: 'السفر وفيروس زيكا',
    bodyEn: 'Seek advice before travelling to any area affected by the Zika virus, because it can cause birth defects.',
    bodyAr: 'اطلبي المشورة قبل السفر إلى أي منطقة ينتشر فيها فيروس زيكا، لأنه قد يسبب تشوهات خلقية.',
    source: Source('NHS · Week 14', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-14/', labelAr: 'الصحة البريطانية · الأسبوع 14'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
