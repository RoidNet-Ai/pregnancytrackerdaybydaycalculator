// Week 15: the hearing starts, the skin itches, and the feet get unsteady.
//
// The symptom set for this trimester lives in one place and week 15 points at
// it. What is new here: the baby starting to hear, the hiccups that are not
// movements, the round ligament jabs, and the two things nobody warns you
// about - the discharge and the thrush.
//
// 15 cards of its own, plus the 15 standing cards. Groups: the baby 4, her body
// 9, appointments 1, when to call 1.
//
// Sources read on 27 December 2026: the week 15 page and Tommy's week 15 page.

import '../spec.dart';

const week15Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Your baby can hear you',
    titleAr: 'طفلك يسمعك',
    bodyEn: 'Your baby\'s hearing is developing. From around now they may hear your voice, your heartbeat and muffled sounds from outside.',
    bodyAr: 'تتطور حاسة السمع عند طفلك. ومن الآن قد يسمع صوتك ونبض قلبك وأصواتاً مكتومة من الخارج.',
    source: Source('Tommy\'s · Week 15', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/15-weeks-pregnant', labelAr: 'توميز · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Bright light through the bump',
    titleAr: 'ضوء ساطع عبر البطن',
    bodyEn: 'Your baby may start to sense bright light outside your bump.',
    bodyAr: 'قد يبدأ طفلك بالإحساس بالضوء الساطع خارج بطنك.',
    source: Source('Tommy\'s · Week 15', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/15-weeks-pregnant', labelAr: 'توميز · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Hiccups, which are not movements',
    titleAr: 'الحازوقة ليست حركة',
    bodyEn: 'Your baby may start getting hiccups now. Later you may feel little rhythmic flutters, but hiccups do not count as movements.',
    bodyAr: 'قد تبدأ الحازوقة عند طفلك الآن. وقد تشعرين لاحقاً برفّات صغيرة منتظمة، لكن الحازوقة لا تُحسب من الحركة.',
    source: Source('Tommy\'s · Week 15', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/15-weeks-pregnant', labelAr: 'توميز · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'You may feel movement soon',
    titleAr: 'قد تشعرين بالحركة قريباً',
    bodyEn: 'If this is not your first baby you may feel movements from 16 to 18 weeks. In a first pregnancy it can be later, up to 24 weeks.',
    bodyAr: 'إن لم يكن هذا طفلك الأول فقد تشعرين بالحركة بين الأسبوع 16 و18. وفي الحمل الأول قد تتأخر إلى الأسبوع 24.',
    source: Source('Tommy\'s · Week 15', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/15-weeks-pregnant', labelAr: 'توميز · الأسبوع 15'),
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
    source: Source('NHS · Week 15', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-15/', labelAr: 'الصحة البريطانية · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Unsteady on your feet',
    titleAr: 'عدم ثبات على قدميك',
    bodyEn: 'As the bump grows you become more unstable on your feet. On public transport, do not be shy about asking for a seat.',
    bodyAr: 'مع نمو البطن يقل توازنك. وفي المواصلات العامة لا تترددي في طلب مقعد.',
    source: Source('NHS · Week 15', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-15/', labelAr: 'الصحة البريطانية · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Jabbing pains at the sides',
    titleAr: 'آلام وخز في الجانبين',
    bodyEn: 'You could start getting the odd jabbing pain on the sides of your bump. That is round ligament pain, and resting with your feet up helps.',
    bodyAr: 'قد تبدأ آلام وخز متقطعة في جانبي البطن. هذا ألم الرباط المدوّر، ورفع قدميك والراحة يساعدان.',
    source: Source('NHS · Week 15', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-15/', labelAr: 'الصحة البريطانية · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Itchy skin',
    titleAr: 'حكة في الجلد',
    bodyEn: 'Use an unperfumed moisturiser, wear loose cotton and take a cool bath. If the itch gets worse, especially at night, tell your doctor or midwife.',
    bodyAr: 'استخدمي مرطباً بلا عطر، والبسي قطنياً واسعاً، واستحمي بماء بارد. وإن اشتدت الحكة، خاصة ليلاً، فأخبري طبيبتك أو قابلتك.',
    source: Source('NHS · Week 15', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-15/', labelAr: 'الصحة البريطانية · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'More discharge is normal',
    titleAr: 'إفرازات أكثر أمر طبيعي',
    bodyEn: 'More blood around the pelvis makes the body produce more of the milky fluid that keeps the vagina clean. It should be clear, white or creamy, and smell only faintly.',
    bodyAr: 'زيادة الدم في الحوض تجعل الجسم يفرز سائلاً حليبياً ينظف المهبل. ويُفترض أن يكون صافياً أو أبيض أو كريمياً، ورائحته خفيفة فقط.',
    source: Source('NHS · Week 15', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-15/', labelAr: 'الصحة البريطانية · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'When discharge needs a call',
    titleAr: 'متى تحتاج الإفرازات اتصالاً',
    bodyEn: 'See your doctor or midwife if the discharge changes colour, smells strongly, goes frothy or like cottage cheese, or comes with pain or itching.',
    bodyAr: 'راجعي طبيبتك أو قابلتك إن تغيّر لون الإفرازات، أو صارت رائحتها قوية، أو أصبحت رغوية أو كالجبن، أو صاحبها ألم أو حكة.',
    source: Source('NHS · Week 15', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-15/', labelAr: 'الصحة البريطانية · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Thrush is the common one',
    titleAr: 'الالتهاب الفطري هو الأكثر شيوعاً',
    bodyEn: 'If you have a vaginal infection it is likely to be thrush: a lumpy white discharge, itching, and stinging when you pee or have sex.',
    bodyAr: 'إن كان عندك التهاب مهبلي فالأرجح أنه فطري: إفرازات بيضاء متكتلة، وحكة، ولسعة عند التبول أو الجماع.',
    source: Source('NHS · Week 15', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-15/', labelAr: 'الصحة البريطانية · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Keeping thrush away',
    titleAr: 'إبعاد الالتهاب الفطري',
    bodyEn: 'Wear loose cotton underwear and use unperfumed soap or body wash. Avoid sex until it has cleared up.',
    bodyAr: 'البسي ملابس داخلية قطنية واسعة، واستخدمي صابوناً أو غسولاً بلا عطر. وتجنبي الجماع حتى يزول.',
    source: Source('NHS · Week 15', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-15/', labelAr: 'الصحة البريطانية · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Baby brain',
    titleAr: 'دماغ الحمل',
    bodyEn: 'Many women get forgetful and cannot concentrate in pregnancy. Not sleeping well and having a lot on your mind both play a part. Write things down, and try to rest.',
    bodyAr: 'كثير من الحوامل ينسين ويجدن صعوبة في التركيز. وقلة النوم وتراكم الأفكار لهما دور. اكتبي ما يجب تذكره، وجربي أن تستريحي.',
    source: Source('Tommy\'s · Week 15', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/15-weeks-pregnant', labelAr: 'توميز · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Time off for appointments is your right',
    titleAr: 'إجازة المواعيد من حقك',
    bodyEn: 'Once you tell your employer you are pregnant you have maternity rights, and you can go to antenatal appointments in paid work time.',
    bodyAr: 'حين تخبرين جهة عملك بالحمل تصبح لك حقوق الأمومة، ويمكنك حضور مواعيد الحمل في وقت العمل المدفوع.',
    source: Source('NHS · Week 15', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-15/', labelAr: 'الصحة البريطانية · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ----------------------------------------------------------- when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Any bleeding: call straight away',
    titleAr: 'أي نزيف: اتصلي فوراً',
    bodyEn: 'Any bleeding from the vagina in pregnancy, with or without pain, needs a call straight away to your early pregnancy unit, A&E or maternity unit.',
    bodyAr: 'أي نزيف من المهبل في الحمل، مع ألم أو بلا ألم، يحتاج اتصالاً فورياً بوحدة تقييم الحمل المبكر أو الطوارئ أو وحدة الولادة.',
    source: Source('Tommy\'s · Week 15', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/15-weeks-pregnant', labelAr: 'توميز · الأسبوع 15'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
