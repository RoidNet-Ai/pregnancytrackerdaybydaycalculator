// Week 28: the first week of the third trimester.
//
// What is new this week: the numbers behind the heartbeat, the heartburn and
// the back that come from the baby's weight, the swelling that is checked
// because of pre-eclampsia, the nosebleed that is a procedure rather than a
// worry, the RSV vaccine that arrives now, and the three infections she can
// keep away from the baby herself.
//
// The third trimester's symptom set is not written yet, so there is no pointer
// card to it in this week; it is added to every week from 28 to 42 when the set
// exists, the way the second trimester's pointer card was.
//
// The top of the week page is left alone: the graphics lane draws the week head.
//
// 14 cards of its own, plus the 15 standing cards. Groups: the baby 3, her body
// 4, when to call 1, appointments 2, what to avoid 3, what to ask 1.
//
// Sources read on 27 December 2026: the week 28 page, and the whooping cough
// page for the vaccine card.

import '../spec.dart';

const week28Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: '37.6cm from head to heel',
    titleAr: 'نحو 37.6 سنتيمتراً من الرأس إلى الكعب',
    bodyEn: 'Your baby is about 37.6cm from head to heel this week, roughly the length of an aubergine. From now on the length matters less than the weight going on.',
    bodyAr: 'طول طفلك الآن نحو 37.6 سنتيمتراً من الرأس إلى الكعب، أي بطول حبة باذنجان تقريباً. ومن الآن يهم الوزن الذي يكتسبه أكثر من الطول.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'His heart beats about 140 times a minute',
    titleAr: 'قلبه يدق نحو 140 مرة في الدقيقة',
    bodyEn: 'It was around 170 early on and it slows as the weeks pass: about 140 now, about 130 at birth. Yours is around 80 to 85. A heart that small has to beat faster to move the blood it needs.',
    bodyAr: 'كان قلبه يدق نحو 170 مرة في الدقيقة في الأسابيع الأولى، ثم يتباطأ مع الوقت: نحو 140 الآن، ونحو 130 عند الولادة. وقلبك أنت يدق نحو 80 إلى 85 مرة. والقلب الصغير يحتاج إلى سرعة أكبر ليدفع الدم الذي يحتاجه.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'You may hear it with an ear on the bump',
    titleAr: 'قد تسمعينه بأذنك على البطن',
    bodyEn: 'Your baby\'s heartbeat can be heard with a stethoscope, and sometimes with an ear pressed to your belly. Finding the right spot takes a few tries, so do not give up on the first one.',
    bodyAr: 'يمكن سماع دقات قلب طفلك بالسماعة الطبية، وأحياناً بوضع الأذن على بطنك. والعثور على الموضع المناسب يحتاج أكثر من محاولة، فلا تتوقفي عند الأولى.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Heartburn comes back, and it has a reason',
    titleAr: 'حرقة المعدة تعود، ولها سبب',
    bodyEn: 'Your growing baby pushes your stomach upward and a hormone relaxes the valve at the top of it, so acid travels back up. It is common from this week and it is not a sign that anything is wrong.',
    bodyAr: 'يرفع طفلك المتزايد معدتك إلى أعلى، ويرخي هرمون الصمام الذي في أعلاها، فيرتد الحمض إلى المريء. وهي شائعة من هذا الأسبوع، وليست علامة على مشكلة.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Your back carries the extra weight',
    titleAr: 'ظهرك يحمل الوزن الزائد',
    bodyEn: 'Your back is under strain from the weight you are carrying, and your joints and ligaments are looser than usual, so it is easier to hurt yourself doing something you did before without thinking.',
    bodyAr: 'ظهرك تحت ضغط الوزن الذي تحملينه، وأربطتك ومفاصلك أرخى من المعتاد، فيسهل أن تؤذي نفسك بما كنت تفعلينه قبل الحمل بلا تفكير.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Ankles, feet and face can puff out',
    titleAr: 'قد تتورم القدمان والكاحلان والوجه',
    bodyEn: 'Water retention makes them swell, and it is worse in hot weather. That is usually normal, and it is also the reason swelling is looked at in every appointment from now on.',
    bodyAr: 'احتباس الماء يجعلها تتورم، ويزيد في الجو الحار. وهذا طبيعي في الغالب، وهو أيضاً سبب فحص التورم في كل موعد من الآن.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'A nosebleed: what to do with it',
    titleAr: 'الرعاف: ماذا تفعلين',
    bodyEn: 'Sit or stand up rather than lying down, pinch your nose just above the nostrils for 10 to 15 minutes, lean forward and breathe through your mouth, and put something cold at the top of your nose.',
    bodyAr: 'اجلسي أو قفي ولا تستلقي، واضغطي أنفك فوق فتحتي الأنف مباشرة مدة 10 إلى 15 دقيقة، وميلي إلى الأمام وتنفسي من فمك، وضعي شيئاً بارداً في أعلى الأنف.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ------------------------------------------------------------ when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Swelling is checked because of pre-eclampsia',
    titleAr: 'التورم يُفحص من أجل تسمم الحمل',
    bodyEn: 'Pre-eclampsia can raise your blood pressure quickly while you feel perfectly well. Sudden swelling of your hands, feet or face, a bad headache, or changes in your vision are reasons to call your midwife, your doctor, or 111.',
    bodyAr: 'قد يرفع تسمم الحمل ضغط دمك بسرعة وأنت تشعرين أنك بخير. فتورم مفاجئ في اليدين أو القدمين أو الوجه، أو صداع شديد، أو تغير في الرؤية، أسباب للاتصال بقابلتك أو طبيبتك أو بالرقم 111.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Protection before the first winter',
    titleAr: 'حماية قبل أول شتاء',
    bodyEn: 'The respiratory virus RSV is a common cause of bronchiolitis, a lung infection that makes feeding and breathing hard for a small baby. The vaccine makes your body produce antibodies that cross the placenta, so your baby has them from birth.',
    bodyAr: 'الفيروس المخلوي التنفسي سبب شائع لالتهاب القصيبات، وهو عدوى رئوية تصعّب على الطفل الرضيع التنفس والتغذية. واللقاح يجعل جسمك ينتج أجساماً مضادة تعبر المشيمة، فيكون لطفلك منها عند الولادة.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSection: 'appointments',
    opensCheck: 'rsv',
  ),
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

  // -------------------------------------------------------------- what to avoid
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Hands for 20 seconds',
    titleAr: 'اغسلي يديك 20 ثانية',
    bodyEn: 'Wash your hands with soap and water for at least 20 seconds, especially after nappies or contact with young children. A common virus called CMV passes to your baby this way.',
    bodyAr: 'اغسلي يديك بالماء والصابون 20 ثانية على الأقل، خصوصاً بعد تغيير الحفاض أو ملامسة أطفال صغار. ففيروس شائع اسمه المضخم للخلايا يصل إلى طفلك بهذه الطريق.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Let someone else empty the cat litter',
    titleAr: 'دعي غيرك يفرغ صندوق القطط',
    bodyEn: 'Cat poo can carry the parasite that causes toxoplasmosis. If you have to do it, wear gloves, and wear them for gardening too, in case the soil holds animal poo.',
    bodyAr: 'براز القطط قد يحمل الطفيل الذي يسبب داء المقوسات. وإن لزمك تنظيفه فالبسي قفازين، والبسي القفازين أيضاً في البستنة احتياطاً من براز الحيوانات في التراب.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Chickenpox: say if you have been near it',
    titleAr: 'الجديري: قولي إن كنت قريبة منه',
    bodyEn: 'If you have never had chickenpox, tell your midwife or doctor if you have been in contact with someone who has it. It is infectious from two days before the spots appear until they have all scabbed.',
    bodyAr: 'إن لم تكوني أصبت بالجديري فقولي لقابلتك أو طبيبتك إن خالطت من لديه. والعدوى تبدأ قبل ظهور الحبوب بيومين وتستمر حتى تتقشر كلها.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Where will the baby sleep?',
    titleAr: 'أين سينام طفلك؟',
    bodyEn: 'Settle it now rather than at 38 weeks, when you will have less energy for it. If you are buying a cot, look for the British Standard mark on it.',
    bodyAr: 'ارتاحي في ترتيب ذلك الآن لا في الأسبوع 38 حين تقل طاقتك. وإن كنت تشترين سريراً فابحثي عن علامة المعيار البريطاني عليه.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Rest is a treatment, not a treat',
    titleAr: 'الراحة علاج لا رفاهية',
    bodyEn: 'From this week you will probably feel more uncomfortable and more tired. Rest helps a lot of the symptoms that come with that, so take it rather than earning it.',
    bodyAr: 'من هذا الأسبوع غالباً ستشعرين بعدم الراحة وبتعب أكبر. والراحة تخفف كثيراً من أعراض ذلك، فخذيها بدل أن تستحقيها.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'When you cannot reach your midwife',
    titleAr: 'حين لا تصلين إلى قابلتك',
    bodyEn: 'If something worries you and your midwife or doctor is not reachable, call 111. You are not being a nuisance, and nobody will think the question was too small.',
    bodyAr: 'إن أقلقك شيء ولم تصلي إلى قابلتك أو طبيبتك فاتصلي بالرقم 111. لست مزعجة، ولن يرى أحد أن سؤالك صغير.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'How you feel belongs in the appointment',
    titleAr: 'ما تشعرين به ينتمي إلى الموعد',
    bodyEn: 'If you are anxious or low, say so at your next appointment. Your midwife can point you to the right support, and you do not have to explain why you feel that way to be taken seriously.',
    bodyAr: 'إن كنت قلقة أو متضايقة فقولي ذلك في موعدك القادم. فقابلتك تستطيع أن تدلك على الدعم المناسب، ولا يلزمك أن تشرحي لماذا تشعرين بذلك لكي يُؤخذ كلامك بجدية.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Contraception, decided before you need it',
    titleAr: 'وسائل المنع، تُقرر قبل أن تحتاجيها',
    bodyEn: 'Getting pregnant again is probably the last thing on your mind, but this is the time to decide what you will use after the birth. A short gap between babies carries its own risks, and it can happen sooner than you expect.',
    bodyAr: 'الحمل من جديد غالباً آخر ما يشغل بالك الآن، لكن هذا وقت تقرير ما ستستخدمينه بعد الولادة. فالفاصل القصير بين الحملين له مخاطره، وقد يحدث أبكر مما تتوقعين.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The everyday advice, and the calories that start now',
    titleAr: 'نصيحة كل يوم، والسعرات التي تبدأ الآن',
    bodyEn: 'Vitamin D, iron, movement, the pelvic floor and your mood are written once and true every week. This week the one that changes is food: the third trimester is when the extra calories start, and they are about two slices of wholemeal toast, not a second dinner.',
    bodyAr: 'فيتامين د والحديد والحركة وقاع الحوض ومزاجك مكتوبة مرة واحدة وتنطبق في كل أسبوع. والذي يتغير هذا الأسبوع هو الطعام: الثلث الأخير هو وقت بدء السعرات الإضافية، وهي نحو شريحتي خبز أسمر، لا عشاء ثان.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'general-advice',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The third trimester symptoms, in one place',
    titleAr: 'أعراض الثلث الأخير، في مكان واحد',
    bodyEn: 'The symptoms that start now and last to the birth are written once: the breath that runs short, the bladder, the nights, the balance. This week the breath is the first one you will notice.',
    bodyAr: 'الأعراض التي تبدأ الآن وتستمر إلى الولادة مكتوبة مرة واحدة: ضيق النفس، والمثانة، والليالي، والتوازن. وهذا الأسبوع ضيق النفس هو أول ما تلاحظينه.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'third-trimester',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'The movements are the thing you learn from now',
    titleAr: 'الحركة هي ما تتعلمينه من الآن',
    bodyEn: 'From this trimester the movements are strong and regular, and what matters is the pattern rather than any number. The signs that need a call are written once, in one place.',
    bodyAr: 'من هذا الثلث تصبح الحركة قوية ومنتظمة، والمهم هو النمط لا العدد. والعلامات التي تستدعي اتصالاً مكتوبة مرة واحدة في مكان واحد.',
    source: Source('NHS · Week 28', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-28/', labelAr: 'الصحة البريطانية · الأسبوع 28'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'late-flags',
  ),
];