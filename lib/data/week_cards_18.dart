// Week 18: the reflexes, the dark line, and the scan that looks closely.
//
// The symptoms are in the trimester's set, so the pointer card is here. What is
// new: the reflexes starting, the movement she may notice for the first time,
// the linea nigra nobody warns her about, and the anomaly scan arriving.
//
// The NHS page asks "is it a boy or a girl?" at this scan, and that card is
// written - with hiddenIn: ['hi'], because India's PCPNDT Act restricts
// prenatal sex determination. The Hindi build drops the card by name; the
// English and Arabic builds keep it rather than the whole file being written
// down to the strictest market.
//
// 16 cards of its own, plus the 15 standing cards. Groups: the baby 4, her body
// 6, appointments 2, what to ask 2, what to avoid 1.
//
// Sources read on 27 December 2026: the week 18 page and Tommy's week 18 page.

import '../spec.dart';

const week18Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Hearing, feeling, swallowing and sucking',
    titleAr: 'السمع واللمس والبلع والمص',
    bodyEn: 'The reflexes for hearing, feeling, swallowing and sucking are developing this week.',
    bodyAr: 'تتطور عند طفلك حاسة السمع وحاسة اللمس، ومنعكسات البلع والمص.',
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A face that frowns and squints',
    titleAr: 'وجه يقطّب ويضيّق عينيه',
    bodyEn: 'You might see your baby frown or squint, but the muscles of the face are not under control yet.',
    bodyAr: 'قد يقطّب طفلك وجهه أو يضيّق عينيه، لكن عضلات وجهه ليست تحت سيطرته بعد.',
    source: Source('Tommy\'s · Week 18', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/18-weeks-pregnant', labelAr: 'توميز · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A jump at a loud noise',
    titleAr: 'اهتزاز عند صوت عالٍ',
    bodyEn: 'Your baby hears more sounds from outside your body now, and may jump around at a loud noise such as music.',
    bodyAr: 'يسمع طفلك الآن أصواتاً أكثر من خارج جسمك، وقد يتحرك بقوة عند صوت عالٍ مثل الموسيقى.',
    source: Source('Tommy\'s · Week 18', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/18-weeks-pregnant', labelAr: 'توميز · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A lot of wriggling',
    titleAr: 'كثير من التحرك',
    bodyEn: 'Your baby is wriggling a lot and moving their arms and legs. You may not feel any of it yet.',
    bodyAr: 'يتحرك طفلك كثيراً ويلوّح بذراعيه وساقيه. وقد لا تشعرين بشيء من ذلك بعد.',
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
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
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Clumsier as the bump grows',
    titleAr: 'أقل رشاقة مع كبر البطن',
    bodyEn: 'You might be starting to feel a bit clumsier as your belly gets bigger.',
    bodyAr: 'قد تبدأين بالشعور بأنك أقل رشاقة مع كبر بطنك.',
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Breasts can go up a size',
    titleAr: 'قد يكبر مقاس الثديين',
    bodyEn: 'Your breasts may have gone up a size, particularly in a first pregnancy.',
    bodyAr: 'قد يكبر مقاس ثدييك، خاصة في حملك الأول.',
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Stand up slowly',
    titleAr: 'انهضي ببطء',
    bodyEn: 'Your blood pressure is probably a little lower than it was, so getting up quickly can make you dizzy.',
    bodyAr: 'ضغط دمك الآن أقل قليلاً مما كان، فالن نهوض سريعاً قد يشعرك بالدوار.',
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'A dark line down your stomach',
    titleAr: 'خط داكن أسفل البطن',
    bodyEn: 'A line down your stomach is normal skin colouring, not a problem. It usually fades a few months after the birth.',
    bodyAr: 'الخط الذي يظهر أسفل بطنك تصبغ طبيعي في الجلد ولا يستدعي القلق. ويختفي عادة بعد الولادة بأشهر.',
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Back pain as your posture shifts',
    titleAr: 'ألم الظهر مع تغير الوقفة',
    bodyEn: 'The growing weight of your bump strains your joints and changes your posture, which can cause back pain. Gentle exercise such as swimming may help.',
    bodyAr: 'وزن البطن المتزايد يرهق مفاصلك ويغيّر وقفتك، وقد يسبب ألماً في الظهر. والتمارين الخفيفة مثل السباحة قد تساعد.',
    source: Source('Tommy\'s · Week 18', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/18-weeks-pregnant', labelAr: 'توميز · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The anomaly scan looks in detail',
    titleAr: 'التصوير التفصيلي ينظر عن قرب',
    bodyEn: 'Your next scan looks at your baby in detail, to see whether there is anything unusual about their development or appearance. Your midwife will tell you when it is booked.',
    bodyAr: 'تصويرك القادم ينظر إلى طفلك عن قرب ليرى إن كان في نموه أو شكله شيء غير معتاد. وقابلتك تخبرك بموعده.',
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'It cannot find everything',
    titleAr: 'لا يكشف كل شيء',
    bodyEn: 'The scan can pick up a range of conditions, but not all of them. A clear scan is good news, not a guarantee.',
    bodyAr: 'قد يكشف التصوير عدداً من الحالات، لكنه لا يكشفها كلها. فالتصوير السليم بشرى وليس ضماناً.',
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Finding out the sex, if you want to',
    titleAr: 'معرفة الجنس إن أردتِ',
    bodyEn: 'The sonographer may be able to tell you the sex at this scan. Not everyone wants to know, and not every hospital will say. Tell them before the scan starts.',
    bodyAr: 'قد يستطيع أخصائي التصوير أن يخبرك بجنس الطفل في هذا التصوير. وليس كل الناس يريدون معرفته، وليس كل مستشفى يفصح به. فأخبريهم قبل أن يبدأ التصوير.',
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    hiddenIn: ['hi'],
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask for the maternity exemption card',
    titleAr: 'اطلبي بطاقة الإعفاء للحوامل',
    bodyEn: 'Prescriptions and NHS dental care are free in pregnancy and for a year after the birth. Ask your midwife or GP for the application form.',
    bodyAr: 'الوصفات الطبية وعلاج الأسنان مجانيان في الحمل وسنة بعد الولادة. اطلبي من قابلتك أو طبيبتك استمارة الطلب.',
    source: Source('NHS · Week 18', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-18/', labelAr: 'الصحة البريطانية · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'You are not wasting anyone\u2019s time',
    titleAr: 'لستِ تضيعين وقت أحد',
    bodyEn: 'If anything worries you, tell your midwife or doctor. Do not hold back because you have raised it before. Trust your own instincts.',
    bodyAr: 'إن أقلقك شيء فأخبري قابلتك أو طبيبتك، ولا تترددي لأنك سألت من قبل. ثقي بحدسك.',
    source: Source('Tommy\'s · Week 18', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/18-weeks-pregnant', labelAr: 'توميز · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ------------------------------------------------------------ what to avoid
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Secondhand smoke is not safe',
    titleAr: 'دخان غيرك ليس آمناً',
    bodyEn: 'If someone you live with smokes, you breathe in the poisons too. Opening a window or smoking in another room does not make it safe.',
    bodyAr: 'إن كان أحد من تعيشين معه يدخن فأنت تتنفسين السموم أيضاً. وفتح نافذة أو التدخين في غرفة أخرى لا يجعله آمناً.',
    source: Source('Tommy\'s · Week 18', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/18-weeks-pregnant', labelAr: 'توميز · الأسبوع 18'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
