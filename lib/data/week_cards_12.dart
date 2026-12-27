// Week 12: the plum, the end of the first trimester, and the weight question.
//
// The symptom list is still the week 4 one, so the pointer card is here. What
// is new: the placenta has taken over, the hormones calm down, the bump is
// thickening whether or not it shows, and the numbers on weight gain.
//
// 16 cards of its own, plus the 15 standing cards. Groups: the baby 5, her body
// 7, appointments 2.
//
// Sources read on 27 December 2026: the week 12 page and antenatal care.

import '../spec.dart';

const week12Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About the size of a plum',
    titleAr: 'بحجم حبة برقوق',
    bodyEn: 'Your baby is now 5.4cm long from head to bottom, about the size of a plum.',
    bodyAr: 'طول طفلك الآن 5.4 سنتيمترات من الرأس إلى المقعدة، أي بحجم حبة برقوق.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The heartbeat can be picked up',
    titleAr: 'يمكن التقاط نبض القلب',
    bodyEn: 'The organs and muscles have grown, and the heartbeat can be picked up on an ultrasound scan.',
    bodyAr: 'نمت الأعضاء والعضلات، ويمكن التقاط نبض القلب في التصوير بالموجات فوق الصوتية.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The skeleton hardens',
    titleAr: 'الهيكل يتصلب',
    bodyEn: 'The skeleton is made up of tissue that is hardening into bone.',
    bodyAr: 'الهيكل العظمي مكوّن من نسيج يتصلب الآن ليتحول إلى عظم.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Boy or girl is formed but not visible',
    titleAr: 'النوع تكوّن لكنه لا يُرى',
    bodyEn: 'The sex organs have formed, although most scans will not be able to tell the sex until later.',
    bodyAr: 'تكوّنت الأعضاء التناسلية، لكن معظم صور التصوير لا تستطيع تحديد النوع قبل وقت لاحق.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'It looks like a baby now',
    titleAr: 'أصبح يشبه الطفل',
    bodyEn: 'The foetus is now recognisable as a baby, with a head that is still large for the body.',
    bodyAr: 'أصبح الجنين يشبه الطفل، ورأسه ما زال كبيراً بالنسبة إلى جسمه.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The symptoms are the same as week 4',
    titleAr: 'الأعراض هي نفسها كما في الأسبوع 4',
    bodyEn: 'They have not changed much. Tap to open the full set.',
    bodyAr: 'لم تتغير كثيراً. اضغطي لفتح القائمة الكاملة.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensWeek: 4,
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The placenta is feeding the baby',
    titleAr: 'المشيمة تغذي الطفل',
    bodyEn: 'There is a good chance the placenta has taken over from the yolk sac now, and once it does your hormones calm down a little.',
    bodyAr: 'الأرجح أن المشيمة تولت المهمة من كيس المح الآن، وحين يحدث ذلك تهدأ الهرمونات قليلاً.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Hungrier as the sickness goes',
    titleAr: 'جوع أكثر مع خفّة الغثيان',
    bodyEn: 'As the sickness subsides you may start to feel hungrier, and to worry whether you are eating enough. You are: the extra calories start later.',
    bodyAr: 'مع خفّة الغثيان قد تزداد شهيتك، وتقلقين إن كنت تأكلين ما يكفي. وأنت تأكلين ما يكفي: السعرات الإضافية تبدأ لاحقاً.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: '10 to 12.5 kilos over the pregnancy',
    titleAr: 'من 10 إلى 12.5 كيلوغرامات في الحمل',
    bodyEn: 'Most of it goes on after week 20, and some put on no weight at all.',
    bodyAr: 'وغالباً يزيد معظمه بعد الأسبوع 20، وبعضهن لا يزدن شيئاً.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: '200 extra calories from week 28',
    titleAr: '200 سعرة إضافية من الأسبوع 28',
    bodyEn: 'In the third trimester you can add about 200 calories a day, which is roughly two slices of wholemeal toast.',
    bodyAr: 'في الثلث الثالث يمكنك إضافة نحو 200 سعرة يومياً، أي ما يقارب شريحتين من الخبز الأسمر.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Why bumps differ',
    titleAr: 'لماذا تختلف البطون',
    bodyEn: 'How big your stomach gets depends on your hormones, your weight before pregnancy, how many babies you have had, and the strength of your muscles.',
    bodyAr: 'حجم بطنك يعتمد على هرموناتك، ووزنك قبل الحمل، وعدد الأطفال الذين أنجبتهم، وقوة عضلاتك.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Fully formed, and only growing',
    titleAr: 'اكتمل تكوّنه وسيكبر فقط',
    bodyEn: 'Your baby is tiny but fully formed. From now on the work is growing bigger and stronger.',
    bodyAr: 'طفلك صغير لكن تكوّنه اكتمل. ومن الآن فالعمل هو أن يكبر ويقوى.',
    source: Source('Tommy\'s · Week 12', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/12-weeks-pregnant', labelAr: 'توميز · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'What crosses the placenta',
    titleAr: 'ما يعبر المشيمة',
    bodyEn: 'The placenta is fully formed now and keeps growing. It passes oxygen, nutrients and antibodies from your blood to your baby.',
    bodyAr: 'المشيمة اكتمل تكوّنها الآن وتستمر بالنمو. وهي تنقل الأكسجين والغذاء والأجسام المضادة من دمك إلى طفلك.',
    source: Source('Tommy\'s · Week 12', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/12-weeks-pregnant', labelAr: 'توميز · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Most people stop feeling sick',
    titleAr: 'معظمهن يتوقفن عن الغثيان',
    bodyEn: 'Tiredness usually lifts after the first 12 weeks. Not everybody stops, and that is normal too.',
    bodyAr: 'ويخف التعب بعد الأسابيع الاثني عشر. وبعضهن لا يتوقف غثيانهن، وهذا طبيعي أيضاً.',
    source: Source('Tommy\'s · Week 12', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/12-weeks-pregnant', labelAr: 'توميز · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'You can visit maternity units',
    titleAr: 'يمكنك زيارة وحدات الولادة',
    bodyEn: 'As your energy comes back you could visit local maternity units and think about where you would like to give birth. You can change your mind later.',
    bodyAr: 'مع عودة طاقتك يمكنك زيارة وحدات الولادة القريبة والتفكير في مكان الولادة الذي تريدينه. ويمكنك تغيير رأيك لاحقاً.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Tell your specialist you are pregnant',
    titleAr: 'أخبري طبيبك المختص أنك حامل',
    bodyEn: 'If you have a long-term health condition, tell your specialist or GP as soon as possible, and do not stop any regular medicine without discussing it first.',
    bodyAr: 'إن كانت عندك حالة صحية طويلة الأمد فأخبري طبيبك المختص أو طبيبتك بأسرع وقت، ولا توقفي أي دواء منتظم دون مناقشته أولاً.',
    source: Source('NHS · Week 12', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-12/', labelAr: 'الصحة البريطانية · الأسبوع 12'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
