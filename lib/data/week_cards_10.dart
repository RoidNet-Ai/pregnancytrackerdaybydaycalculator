// Week 10: the apricot, the wind, and the heartburn that has a cause.
//
// The symptom list gains two things the early weeks did not have - indigestion
// and dizziness - so those get their own cards here, and the rest still lives
// in week 4 behind the pointer.
//
// 14 cards of its own, plus the 15 standing cards. Groups: the baby 5, her body
// 7, appointments 1, when to call 1.
//
// Sources read on 27 December 2026: the week 10 page, the indigestion and
// heartburn page, and Tommy's week 10 page.

import '../spec.dart';

const week10Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About the size of an apricot',
    titleAr: 'بحجم حبة مشمش',
    bodyEn: 'Your baby is around 30mm long from head to bottom, about the size of a small apricot.',
    bodyAr: 'طول طفلك نحو 30 مليمتراً من الرأس إلى المقعدة، أي بحجم حبة مشمش صغيرة.',
    source: Source('NHS · Week 10', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-10/', labelAr: 'الصحة البريطانية · الأسبوع 10'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Jerky movements, visible on a scan',
    titleAr: 'حركات متعثرة تُرى في التصوير',
    bodyEn: 'Your baby is making jerky little movements, and they can be seen on a scan.',
    bodyAr: 'طفلك يقوم بحركات صغيرة متعثرة، ويمكن رؤيتها في التصوير.',
    source: Source('NHS · Week 10', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-10/', labelAr: 'الصحة البريطانية · الأسبوع 10'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The face evens out',
    titleAr: 'الوجه يتناسب',
    bodyEn: 'The head is still too big for the body, but the face is more recognisably in proportion now.',
    bodyAr: 'الرأس ما زال أكبر من الجسم، لكن الوجه أصبح أقرب إلى التناسب.',
    source: Source('NHS · Week 10', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-10/', labelAr: 'الصحة البريطانية · الأسبوع 10'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Eyes half closed, reacting to light',
    titleAr: 'عيون نصف مغلقة تتأثر بالضوء',
    bodyEn: 'The eyes are half closed but can already react to light.',
    bodyAr: 'العينان نصف مغلقتين لكنهما تتأثران بالضوء بالفعل.',
    source: Source('NHS · Week 10', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-10/', labelAr: 'الصحة البريطانية · الأسبوع 10'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Ears, lip, nostrils, jaw',
    titleAr: 'أذنان وشفة وأنف وفك',
    bodyEn: 'The ears are starting to grow on the sides of the head, there is an upper lip and 2 tiny nostrils, and the jaw already holds all the milk teeth.',
    bodyAr: 'تبدأ الأذنان بالنمو على جانبي الرأس، وهناك شفة عليا ونفران صغيران، والفك يحتوي أصلاً كل أسنان الحليب.',
    source: Source('Tommy\'s · Week 10', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/10-weeks-pregnant', labelAr: 'توميز · الأسبوع 10'),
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
    source: Source('NHS · Week 10', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-10/', labelAr: 'الصحة البريطانية · الأسبوع 10'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensWeek: 4,
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The womb is the size of a large orange',
    titleAr: 'الرحم بحجم برتقالة كبيرة',
    bodyEn: 'Your womb is around the size of a large orange, which is why your jeans may be hard to do up.',
    bodyAr: 'رحمك الآن بحجم برتقالة كبيرة، ولهذا قد يصعب إغلاق بنطالك.',
    source: Source('NHS · Week 10', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-10/', labelAr: 'الصحة البريطانية · الأسبوع 10'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Why you burp and pass wind',
    titleAr: 'لماذا تتجشئين وتخرج الريح',
    bodyEn: 'Progesterone relaxes the muscles of the womb so it can expand, and it relaxes the gut too. That is where the wind and the burping come from.',
    bodyAr: 'البروجسترون يرخي عضلات الرحم ليتمدد، ويرخي الأمعاء أيضاً. ومن هنا تأتي الغازات والتجشؤ.',
    source: Source('NHS · Week 10', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-10/', labelAr: 'الصحة البريطانية · الأسبوع 10'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'What heartburn feels like',
    titleAr: 'كيف تشعر حرقة المعدة',
    bodyEn: 'A burning feeling or pain in the chest, feeling full and bloated, burping, or bringing food back up. It usually comes soon after eating.',
    bodyAr: 'إحساس حارق أو ألم في الصدر، وامتلاء وانتفاخ، وتجشؤ، أو رجوع الطعام. ويأتي عادة بعد الأكل بقليل.',
    source: Source('NHS · Indigestion and heartburn', 'https://www.nhs.uk/pregnancy/related-conditions/common-symptoms/indigestion-and-heartburn/', labelAr: 'الصحة البريطانية · عسر الهضم وحرقة المعدة'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Small meals, and nothing late',
    titleAr: 'وجبات صغيرة ولا أكل متأخراً',
    bodyEn: 'Eat small meals often rather than three large ones, and try not to eat within 3 hours of going to bed.',
    bodyAr: 'كلي وجبات صغيرة متكررة بدل ثلاث كبيرة، وحاولي ألا تأكلي في الساعات الثلاث التي تسبق النوم.',
    source: Source('NHS · Indigestion and heartburn', 'https://www.nhs.uk/pregnancy/related-conditions/common-symptoms/indigestion-and-heartburn/', labelAr: 'الصحة البريطانية · عسر الهضم وحرقة المعدة'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Sit up, and prop your head',
    titleAr: 'اجلسي منتصبة وارفعي رأسك',
    bodyEn: 'Sit up straight while you eat and just after. In bed, prop your head and shoulders up, and sleeping on your left side can help too.',
    bodyAr: 'اجلسي منتصبة أثناء الأكل وبعده. وفي السرير ارفعي رأسك وكتفيك، والنوم على الجانب الأيسر يساعد أيضاً.',
    source: Source('NHS · Indigestion and heartburn', 'https://www.nhs.uk/pregnancy/related-conditions/common-symptoms/indigestion-and-heartburn/', labelAr: 'الصحة البريطانية · عسر الهضم وحرقة المعدة'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'What to cut down',
    titleAr: 'ما تقللينه',
    bodyEn: 'Caffeine, and food that is rich, spicy or fatty, can make the burning worse. Some people find a short walk after eating helps.',
    bodyAr: 'الكافيين والأطعمة الدسمة أو الحارة أو الغنية قد تزيد الحرقة. وبعض النساء تفيدهن مشية قصيرة بعد الأكل.',
    source: Source('NHS · Indigestion and heartburn', 'https://www.nhs.uk/pregnancy/related-conditions/common-symptoms/indigestion-and-heartburn/', labelAr: 'الصحة البريطانية · عسر الهضم وحرقة المعدة'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The booking appointment, around now',
    titleAr: 'موعد الحجز، في هذه الفترة',
    bodyEn: 'Around now you may have your booking appointment. The midwife will ask about your health and your history, and you can ask questions too.',
    bodyAr: 'في هذه الفترة قد يكون موعد الحجز. ستسأل القابلة عن صحتك وتاريخك الطبي، ويمكنك أن تسألي أنت أيضاً.',
    source: Source('NHS · Week 10', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-10/', labelAr: 'الصحة البريطانية · الأسبوع 10'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ----------------------------------------------------------- when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Stomach pain that worries you',
    titleAr: 'ألم في البطن يقلقك',
    bodyEn: 'Mild pain that eases when you change position, rest or go to the toilet is usually nothing. If something feels wrong, contact your GP or midwife.',
    bodyAr: 'الألم الخفيف الذي يخف عند تغيير الوضع أو الراحة أو دخول الحمام لا يعني شيئاً عادة. وإن شعرت أن شيئاً غير طبيعي فكلمي طبيبتك أو قابلتك.',
    source: Source('Tommy\'s · Week 10', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/10-weeks-pregnant', labelAr: 'توميز · الأسبوع 10'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
