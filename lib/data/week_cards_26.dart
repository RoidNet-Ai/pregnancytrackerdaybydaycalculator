// Week 26: heavier, clumsier, and the last stretch of the second trimester.
//
// The symptoms belong to the trimester's set, so the pointer card is here. What
// is new: the balance that changes with the bump, the leg cramps that come back
// at night, and the movements that are the sign she is asked to watch.
//
// The top of the week page is left alone: the graphics lane is drawing the week
// head.
//
// 7 cards of its own, plus the 15 standing cards. Groups: the baby 1, her body
// 4, appointments 1, when to call 1.
//
// Sources read on 27 December 2026: the week 26 page.

import '../spec.dart';

const week26Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A lot of activity in there',
    titleAr: 'نشاط كثير في الداخل',
    bodyEn: 'There is a lot going on inside your bump now. Movements are the sign that your baby is well.',
    bodyAr: 'هناك الكثير مما يجري داخل بطنك الآن. والحركة هي العلامة على أن طفلك بخير.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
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
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Tired, clumsy and slower',
    titleAr: 'تعب وترنح وبطء',
    bodyEn: 'Carrying extra weight and a changed centre of gravity affect your balance, so you may be slower and clumsier. Allow yourself more time for the usual things.',
    bodyAr: 'الوزن الإضافي وتغيّر مركز الثقل يؤثران في توازنك، فقد تصيرين أبطأ وأقل رشاقة. امنحي نفسك وقتاً أطول للأمور المعتادة.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Leg cramps at night come back',
    titleAr: 'تشنج الساق ليلاً يعود',
    bodyEn: 'Leg cramps often get worse around now, especially at night. Pulling your toes up or rubbing the muscle hard can ease one.',
    bodyAr: 'تشنج الساق يشتد غالباً في هذه الفترة، خاصة ليلاً. وسحب أصابع قدمك نحو الأعلى أو فرك العضلة بقوة يخفف التشنج.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Foot and ankle exercises help',
    titleAr: 'تمارين القدم والكاحل تساعد',
    bodyEn: 'A few foot and ankle exercises through the day make night cramps less likely.',
    bodyAr: 'بعض تمارين القدم والكاحل خلال النهار تجعل تشنج الليل أقل احتمالاً.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Protection that crosses the placenta',
    titleAr: 'حماية تصل إلى طفلك قبل ولادته',
    bodyEn: 'The vaccine makes your body produce antibodies that cross the placenta, so your baby is protected from whooping cough in the first weeks of life, before any jab of their own.',
    bodyAr: 'يجعل اللقاح جسمك ينتج أجساماً مضادة تعبر المشيمة، فيحمي طفلك من السعال الديكي في أسابيعه الأولى، قبل أن يأخذ أي لقاح بنفسه.',
    source: Source('NHS · Whooping cough', 'https://www.nhs.uk/pregnancy/keeping-well/whooping-cough-vaccination/', labelAr: 'الصحة البريطانية · السعال الديكي'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSection: 'appointments',
    opensCheck: 'tdap',
  ),

  // ----------------------------------------------------------- when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Movements that slow or stop',
    titleAr: 'حركة تقل أو تتوقف',
    bodyEn: 'If you are worried that the movements have slowed down or stopped, contact your midwife or maternity unit straight away, day or night.',
    bodyAr: 'إن قلقت أن الحركة قلت أو توقفت فاتصلي بقابلتك أو وحدة الولادة فوراً، ليلاً أو نهاراً.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About 35.6cm from head to heel',
    titleAr: 'نحو 35.6 سنتيمتراً من الرأس إلى الكعب',
    bodyEn: 'Your baby is around 35.6cm this week, about the length of a cucumber. From here the weight goes on faster than the length does.',
    bodyAr: 'طول طفلك هذا الأسبوع نحو 35.6 سنتيمتراً، أي بطول خيارة تقريباً. ومن الآن يزيد الوزن أسرع من الطول.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'His eyes open for the first time',
    titleAr: 'عيناه تنفتحان أول مرة',
    bodyEn: 'Around now your baby\'s eyes open for the first time, and the next thing to learn is blinking. There is nothing to see in there yet, but the reflex is being practised.',
    bodyAr: 'في هذه الأيام تنفتح عينا طفلك أول مرة، والشيء التالي الذي يتعلمه هو الرمش. ولا شيء يراه هناك بعد، لكنه يتدرب على الحركة.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Not every baby is born with blue eyes',
    titleAr: 'ليست كل عين مولود زرقاء',
    bodyEn: 'Eye colour comes from the parents\' genes, and brown is very common. The permanent colour can keep changing for years and usually settles by about the age of three.',
    bodyAr: 'لون العين يأتي من جينات الأبوين، والبني شائع جداً. واللون الدائم قد يظل يتغير سنوات، وغالباً يستقر في الثالثة من العمر.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Your centre of gravity has moved',
    titleAr: 'مركز توازنك تغير',
    bodyEn: 'The bump pulls your centre of gravity forward, so your balance is not what it was. That is why stairs feel different and why you catch your foot on things you never did before.',
    bodyAr: 'يسحب البطن مركز توازنك إلى الأمام، فليس توازنك كما كان. ولهذا تشعرين بالدرج مختلفاً، وتتعثر قدمك بأشياء لم تتعثر بها قبل.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Allow yourself the extra time',
    titleAr: 'امنحي نفسك وقتاً أطول',
    bodyEn: 'The walk to the bus stop takes longer than it did, and that is allowed. Give yourself the time instead of rushing it, because rushing is when the clumsy moments happen.',
    bodyAr: 'المشي إلى موقف الباص يأخذ وقتاً أطول من قبل، وهذا مسموح. أعطي نفسك الوقت بدل الاستعجال، فالاستعجال هو حين تحدث التعثرات.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Stay active, and be patient with yourself',
    titleAr: 'ابقي متحركة، واصبري على نفسك',
    bodyEn: 'Staying active still matters, but your body changes from week to week. Keep doing what you did before, at the pace it now takes, rather than giving it up.',
    bodyAr: 'الحركة ما زالت مهمة، لكن جسمك يتغير من أسبوع لآخر. فابقي على ما كنت تفعلينه، بالوتيرة التي تأخذها الآن، لا أن تتوقفي عنه.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Pull your toes up',
    titleAr: 'اسحبي أصابع قدمك إلى أعلى',
    bodyEn: 'When a cramp starts, pull your toes up towards you and rub the muscle where it hurts. It usually eases in seconds, and a cramp is not a sign that anything is wrong.',
    bodyAr: 'حين يبدأ التشنج، اسحبي أصابع قدمك نحوك وادعكي العضلة حيث يوجعك. غالباً يزول في ثوان، والتشنج ليس علامة على مشكلة.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Foot and ankle exercises',
    titleAr: 'تمارين القدم والكاحل',
    bodyEn: 'Turn each ankle a few times in both directions, then point the foot and flex it. Doing it before bed is the easiest way to remember, and it is when the cramps come.',
    bodyAr: 'دوري كل كاحل بضع مرات في الاتجاهين، ثم مدي القدم واثنيها. وفعلها قبل النوم أسهل ما يذكرك بها، وهو وقت مجيء التشنج.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Baby brain is tiredness, not a condition',
    titleAr: 'نسيان الحمل تعب، لا مرض',
    bodyEn: 'Losing your keys and forgetting what you walked into a room for is common now. It is not a medical condition and it has not been proven as one; it is usually tiredness and having a lot on your mind.',
    bodyAr: 'فقدان المفاتيح ونسيان لماذا دخلت الغرفة شائع الآن. وهو ليس مرضاً ولم يثبت كذلك؛ غالباً سببه التعب وكثرة ما في الرأس.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Put it in one place instead',
    titleAr: 'ضعيها في مكان واحد',
    bodyEn: 'If your memory is unreliable this month, give the things that matter one place: a note by the door, a list on your phone. Do not rely on remembering them.',
    bodyAr: 'إن كانت ذاكرتك غير موثوقة هذا الشهر، فاجعلي للأمور المهمة مكاناً واحداً: ورقة عند الباب، أو قائمة في هاتفك. ولا تعتمدي على حفظها.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Maternity Allowance may start now',
    titleAr: 'قد يبدأ بدل الأمومة الآن',
    bodyEn: 'If you do not qualify for Statutory Maternity Pay, you may be able to claim Maternity Allowance from around now. Check what you are entitled to before the birth, not after it.',
    bodyAr: 'إن لم تستحقي أجر الأمومة القانوني، فقد يمكنك المطالبة ببدل الأمومة من الآن تقريباً. تحققي مما تستحقينه قبل الولادة لا بعدها.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask what you can claim',
    titleAr: 'اسألي عما يمكنك المطالبة به',
    bodyEn: 'Your midwife, the Jobcentre or the benefits pages on gov.uk can tell you what you are entitled to. Ask now, while there is time to fill in the forms without a newborn in the room.',
    bodyAr: 'تستطيع قابلتك أو مكتب العمل أو صفحات الإعانات الرسمية أن تخبرك بما تستحقينه. واسألي الآن، فما زال أمامك وقت لملء الأوراق دون مولود في الغرفة.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The everyday advice, and the movement that changes pace',
    titleAr: 'نصيحة كل يوم، والحركة التي تبطأ',
    bodyEn: 'Vitamin D, iron, the pelvic floor, the workplace and your mood are written once and true every week. This week the one that changes is movement: you keep doing it, at the pace your body now sets.',
    bodyAr: 'فيتامين د والحديد وقاع الحوض ومكان العمل ومزاجك مكتوبة مرة واحدة وتنطبق في كل أسبوع. والذي يتغير هذا الأسبوع هو الحركة: تبقين فاعلة لها، بالوتيرة التي يفرضها جسمك الآن.',
    source: Source('NHS · Week 26', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-26/', labelAr: 'الصحة البريطانية · الأسبوع 26'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'general-advice',
  ),
];
