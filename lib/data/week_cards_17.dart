// Week 17: the first movements, the fingerprint, and the waist that vanishes.
//
// The symptoms belong to the trimester's set, so the pointer card is here. What
// is new: what movement feels like and when it is more likely, the baby's own
// details, stretch marks, and the two things the pages say about food and
// vitamin D.
//
// 19 cards of its own, plus the 15 standing cards. Groups: the baby 8, her body
// 5, appointments 2, what to ask 1, what to avoid 2, when to call 1.
//
// Sources read on 27 December 2026: the week 17 page and Tommy's week 17 page.

import '../spec.dart';

const week17Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About 13cm and 150g',
    titleAr: 'نحو 13 سنتيمتراً و150 غراماً',
    bodyEn: 'Your baby is about 13cm long now and weighs around 150g.',
    bodyAr: 'طول طفلك الآن نحو 13 سنتيمتراً، ووزنه نحو 150 غراماً.',
    source: Source('Tommy\'s · Week 17', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/17-weeks-pregnant', labelAr: 'توميز · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Eyelashes and eyebrows',
    titleAr: 'رموش وحواجب',
    bodyEn: 'Eyelashes and eyebrows are starting to grow, and the eyes can move although the eyelids stay shut for most of the trimester.',
    bodyAr: 'تبدأ الرموش والحواجب بالنمو، وتستطيع العينان الحركة وإن بقيت الجفون مغلقة معظم الثلث.',
    source: Source('Tommy\'s · Week 17', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/17-weeks-pregnant', labelAr: 'توميز · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A fingerprint of its own',
    titleAr: 'بصمة إصبع خاصة',
    bodyEn: 'Your baby already has a unique fingerprint. Even identical twins have different ones.',
    bodyAr: 'لطفلك الآن بصمة إصبع خاصة به. وحتى التوائم المتماثلة تختلف بصماتها.',
    source: Source('NHS · Week 17', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-17/', labelAr: 'الصحة البريطانية · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The body catches up with the head',
    titleAr: 'الجسم يلحق بالرأس',
    bodyEn: 'The head is still quite big, but the body, arms and legs are growing fast to catch up.',
    bodyAr: 'ما زال الرأس كبيراً نسبياً، لكن الجسم والذراعين والساقين تنمو بسرعة للحاق به.',
    source: Source('Tommy\'s · Week 17', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/17-weeks-pregnant', labelAr: 'توميز · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Loud noises get a reaction',
    titleAr: 'الأصوات العالية تستدعي رداً',
    bodyEn: 'Your baby can open and close their mouth, and react to loud noises.',
    bodyAr: 'يستطيع طفلك فتح فمه وإغلاقه، والتفاعل مع الأصوات العالية.',
    source: Source('NHS · Week 17', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-17/', labelAr: 'الصحة البريطانية · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The placenta keeps growing',
    titleAr: 'المشيمة تستمر بالنمو',
    bodyEn: 'Your placenta grows with your baby and removes waste. By the end of pregnancy it will weigh around 500g.',
    bodyAr: 'تنمو المشيمة مع طفلك وتزيل الفضلات. وفي نهاية الحمل سيكون وزنها نحو 500 غرام.',
    source: Source('NHS · Week 17', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-17/', labelAr: 'الصحة البريطانية · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'What the first movements feel like',
    titleAr: 'كيف تبدو الحركات الأولى',
    bodyEn: 'You might feel bubbling, fluttering or rolling. Many women notice the first signs between 18 and 24 weeks.',
    bodyAr: 'قد تشعرين بفقاعات أو رفّات أو تدحرج. وكثير من النساء يلاحظن أول العلامات بين الأسبوع 18 و24.',
    source: Source('NHS · Week 17', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-17/', labelAr: 'الصحة البريطانية · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'When your baby moves more',
    titleAr: 'متى يتحرك طفلك أكثر',
    bodyEn: 'Your baby may move more after meals, when you listen to loud music, when you rub your tummy and talk, or when you are relaxing.',
    bodyAr: 'قد يتحرك طفلك أكثر بعد الأكل، أو عند سماع موسيقى عالية، أو حين تفركين بطنك وتكلمينه، أو وقت استرخائك.',
    source: Source('NHS · Week 17', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-17/', labelAr: 'الصحة البريطانية · الأسبوع 17'),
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
    source: Source('NHS · Week 17', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-17/', labelAr: 'الصحة البريطانية · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The waist starts to vanish',
    titleAr: 'الخصر يختفي',
    bodyEn: 'As the womb moves up and out of the pelvis, your waist starts to vanish and you look more obviously pregnant.',
    bodyAr: 'مع صعود الرحم وخروجه من الحوض يبدأ خصرك بالاختفاء، وتبدين حاملاً بوضوح.',
    source: Source('NHS · Week 17', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-17/', labelAr: 'الصحة البريطانية · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Stretch marks',
    titleAr: 'علامات التمدد',
    bodyEn: 'Pink, red, purple or brown streaks can appear on your tummy, breasts, bottom and thighs. They affect up to 8 in 10 women and fade to silver after the birth.',
    bodyAr: 'قد تظهر خطوط وردية أو حمراء أو بنفسجية أو بنية على بطنك وثدييك وأردافك وفخذيك. تصيب نحو ثماني من كل عشر نساء، وتخفت إلى الفضي بعد الولادة.',
    source: Source('NHS · Week 17', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-17/', labelAr: 'الصحة البريطانية · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Small problems feel large',
    titleAr: 'المشكلات الصغيرة تبدو كبيرة',
    bodyEn: 'Around 1 in 5 women feel stressed or anxious in pregnancy, and hormones can make small problems feel overwhelming. Talk to your midwife or doctor.',
    bodyAr: 'نحو واحدة من كل خمس نساء تشعر بالتوتر أو القلق في الحمل، والهرمونات تجعل المشكلات الصغيرة تبدو ثقيلة. فتكلمي مع قابلتك أو طبيبتك.',
    source: Source('NHS · Week 17', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-17/', labelAr: 'الصحة البريطانية · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The bump shows sooner next time',
    titleAr: 'البطن يظهر أبكر في الحمل التالي',
    bodyEn: 'If you have been pregnant before, your bump may show a little sooner, because the muscles of the womb and stomach may already be stretched.',
    bodyAr: 'إن كنت حاملاً من قبل فقد يظهر بطنك أبكر قليلاً، لأن عضلات الرحم والبطن قد تكون متمددة من حملك السابق.',
    source: Source('Tommy\'s · Week 17', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/17-weeks-pregnant', labelAr: 'توميز · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The anomaly scan is next',
    titleAr: 'التصوير التفصيلي هو التالي',
    bodyEn: 'Your second scan is the anomaly scan, which checks your baby\'s growth and development. Your midwife will tell you when yours is booked.',
    bodyAr: 'تصويرك الثاني هو التصوير التفصيلي، ويفحص نمو طفلك وتطوره. وقابلتك تخبرك بموعده.',
    source: Source('Tommy\'s · Week 17', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/17-weeks-pregnant', labelAr: 'توميز · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'An anterior placenta can hide movement',
    titleAr: 'المشيمة الأمامية قد تخفي الحركة',
    bodyEn: 'Some women find out at the scan that the placenta is at the front of the womb. It can make movements harder to feel, because it lies between your baby and your tummy.',
    bodyAr: 'تعرف بعض النساء من التصوير أن المشيمة في مقدمة الرحم. وقد يكون إحساسك بالحركة أخف، لأنها تقع بين طفلك وجدار بطنك.',
    source: Source('Tommy\'s · Week 17', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/17-weeks-pregnant', labelAr: 'توميز · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask where you would like to give birth',
    titleAr: 'اسألي أين تريدين الولادة',
    bodyEn: 'Think about where you would like to give birth: a hospital, a midwife-led unit or at home. Talk to your midwife about the options near you, and you can change your mind.',
    bodyAr: 'فكري أين تحبين الولادة: مستشفى أو وحدة بإشراف القابلات أو في البيت. تكلمي مع قابلتك عن الخيارات القريبة منك، ويمكنك تغيير رأيك لاحقاً.',
    source: Source('NHS · Week 17', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-17/', labelAr: 'الصحة البريطانية · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ------------------------------------------------------------ what to avoid
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Vitamin D every day',
    titleAr: 'فيتامين د كل يوم',
    bodyEn: 'Take 10 micrograms of vitamin D a day from October to the end of March. Take it all year if your skin is dark, you cover up, or you stay indoors. Never more than 100 micrograms a day.',
    bodyAr: 'خذي 10 ميكروغرامات من فيتامين د يومياً من أكتوبر إلى نهاية مارس. وخُذيه طوال السنة إن كانت بشرتك داكنة، أو تغطينها، أو تلزمين البيت. ولا تتجاوزي 100 ميكروغرام يومياً.',
    source: Source('Tommy\'s · Week 17', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/17-weeks-pregnant', labelAr: 'توميز · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'No need to eat for two',
    titleAr: 'لا تأكلي عن اثنين',
    bodyEn: 'Your baby takes what it needs from your body, so you need no extra calories until the last three months. Then it is about 200 a day, half a sandwich.',
    bodyAr: 'يأخذ طفلك ما يحتاجه من جسمك، فلن تحتاجي سعرات إضافية إلا في الأشهر الثلاثة الأخيرة. وحينها نحو 200 سعرة يومياً، أي نصف ساندويتش.',
    source: Source('Tommy\'s · Week 17', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/17-weeks-pregnant', labelAr: 'توميز · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ----------------------------------------------------------- when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Do not wait for the scan',
    titleAr: 'لا تنتظري موعد التصوير',
    bodyEn: 'If any symptom worries you, or you just feel something is wrong, do not wait for your next scan. Call your midwife or maternity unit.',
    bodyAr: 'إن أقلقك أي عرض، أو شعرت أن شيئاً غير طبيعي، فلا تنتظري التصوير التالي. اتصلي بقابلتك أو وحدة الولادة.',
    source: Source('Tommy\'s · Week 17', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/17-weeks-pregnant', labelAr: 'توميز · الأسبوع 17'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
