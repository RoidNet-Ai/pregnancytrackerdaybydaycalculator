// Week 39: the show, the due date as a range, and the nine signs.
//
// What is new this week: the antibodies the baby already has from you, what a
// birth actually sounds and looks like, the sentence that makes a due date a
// range rather than a deadline, the show and what it does and does not mean,
// the back at the end, and the NHS's own nine do-not-ignore signs, which it
// prints in one list at this week and nowhere else in the third trimester.
//
// The nine signs are written here as cards of their own because at 39 they are
// the week's spine rather than a footnote. When the late-pregnancy red-flag set
// lands in shared_sets, these are the cards it should absorb, and this week
// keeps the opener and points at the set.
//
// 21 cards of its own, plus the 15 standing cards. Groups: the baby 4, her
// body 6, appointments 1, what to ask 0, what to avoid 0, when to call 10 -
// the nine signs, one to a card, and the opener that says to treat any of them
// as an emergency.
//
// Sources read on 27 December 2026: the NHS week 39 page, the NHS 40-week and
// appointments pages, and the Tommy's week 39 page.

import '../spec.dart';

const week39Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'What you have already given them',
    titleAr: 'ما منحته له بالفعل',
    bodyEn: 'Your antibodies have crossed the placenta, so the baby can now fight off a range of infections on their own.',
    bodyAr: 'عبرت أجسامك المضادة المشيمة، فصار طفلك قادراً على مقاومة أنواع من العدوى بنفسه.',
    source: Source('Tommy\'s · Week 39', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/39-weeks-pregnant', labelAr: 'توميز · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'And through milk, if you feed that way',
    titleAr: 'وعبر الحليب، إن اخترت ذلك',
    bodyEn: 'Antibodies keep arriving through breast or chest milk after the birth, if that is how you feed.',
    bodyAr: 'تستمر الأجسام المضادة في الوصول عبر حليب الثدي بعد الولادة، إن كان هذا طريقك في التغذية.',
    source: Source('Tommy\'s · Week 39', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/39-weeks-pregnant', labelAr: 'توميز · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Births in films are not births',
    titleAr: 'الولادة في الأفلام ليست الولادة',
    bodyEn: 'Babies do not usually come out wailing the way they do on screen. It can take a few seconds before they cry or splutter to clear their airways.',
    bodyAr: 'لا يخرج الطفل عادة صارخاً كما في الأفلام. وقد تمرّ ثوانٍ قبل أن يبكي أو يكحّ ليصفّي مجرى تنفسه.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The check in the first minute',
    titleAr: 'الفحص في الدقيقة الأولى',
    bodyEn: 'The baby is checked within a minute of birth and rated on the Apgar scale for heart rate, breathing and other signs. You may not notice it happening, because you are meeting each other at the same time.',
    bodyAr: 'يُفحص الطفل في الدقيقة الأولى من ولادته ويُقيَّم بمقياس أبغار لنبضه وتنفسه وعلامات أخرى. وقد لا تلاحظين ذلك، لأنك تتعرفين إليه في اللحظة نفسها.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'A due date is the middle of a range',
    titleAr: 'الموعد هو وسط مدى',
    bodyEn: 'Pregnancy normally lasts around 40 weeks, and most women go into labour a week either side of the date they were given.',
    bodyAr: 'يستمر الحمل عادة نحو 40 أسبوعاً، ومعظم النساء يدخلن المخاض في الأسبوع الذي يسبق موعدهن أو الذي يليه.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'More discharge, and what normal looks like',
    titleAr: 'إفراز أكثر، وشكله الطبيعي',
    bodyEn: 'There may be a lot more of it now. It should be thin, white and not smell of much.',
    bodyAr: 'قد يزداد الإفراز كثيراً الآن. ويكون رقيقاً وأبيض، وبلا رائحة تذكر.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'What a show actually is',
    titleAr: 'ما هي السدادة المخاطية',
    bodyEn: 'A slimy blob of mucus, yellow or pink because it holds a little blood, is the plug that sealed the cervix coming away. It means the cervix is opening; labour can follow quickly or take a few days.',
    bodyAr: 'كتلة مخاط لزجة صفراء أو وردية، لأن فيها قليلاً من الدم، هي السدادة التي كانت تسد عنق الرحم وقد نزلت. ومعناها أن عنق الرحم بدأ ينفتح، وقد يبدأ المخاض بعدها بسرعة أو بعد أيام.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The show is not a reason to grab the bag',
    titleAr: 'السدادة ليست سبباً لحمل الحقيبة',
    bodyEn: 'There can still be days to wait after it, and on its own it is not a reason to go to the hospital.',
    bodyAr: 'قد يبقى أمامك أيام بعدها، وهي وحدها ليست سبباً للذهاب إلى المستشفى.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The back, at the very end',
    titleAr: 'الظهر في آخر الطريق',
    bodyEn: 'As the baby moves down it presses against your spine, and the pressure gathers at the bottom of the bump.',
    bodyAr: 'مع نزول الطفل يضغط على عمودك الفقري، ويتجمع الضغط في أسفل البطن.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The waiting is the hard part',
    titleAr: 'الانتظار هو الأصعب',
    bodyEn: 'Tommy\'s quotes a woman at this stage saying that getting off the sofa felt like a marathon, and that not knowing when it would end was the hardest part for her head.',
    bodyAr: 'تنقل توميز عن امرأة في هذه المرحلة قولها إن النهوض عن الأريكة كان كالماراثون، وإن أصعب ما في الأمر على نفسها هو ألا تعرف متى ينتهي.',
    source: Source('Tommy\'s · Week 39', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/39-weeks-pregnant', labelAr: 'توميز · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'One more appointment, for a first baby',
    titleAr: 'موعد آخر، إن كان طفلك الأول',
    bodyEn: 'For a first baby there is another appointment: blood pressure, the bump, and a urine sample checked for signs of pre-eclampsia.',
    bodyAr: 'إن كان هذا طفلك الأول فهناك موعد آخر: ضغط الدم، والبطن، وعينة بول تُفحص بحثاً عن علامات تسمم الحمل.',
    source: Source('NHS · Antenatal appointments', 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-care-and-appointments/', labelAr: 'الصحة البريطانية · مواعيد الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ------------------------------------------------------------ when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Nine signs, and any one is an emergency',
    titleAr: 'تسع علامات، وأي واحدة منها حالة طارئة',
    bodyEn: 'The NHS prints nine signs at this week and says to treat any of them as an emergency: call your midwife, your doctor or NHS 111. The nine cards that follow are that list, one sign each.',
    bodyAr: 'تنشر الصحة البريطانية في هذا الأسبوع تسع علامات، وتقول إن أي واحدة منها حالة طارئة: اتصلي بقابلتك أو طبيبتك أو بالرقم 111. والبطاقات التسع التالية هي تلك القائمة، علامة في كل بطاقة.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Bleeding from the vagina',
    titleAr: 'نزيف من المهبل',
    bodyEn: 'Bleeding at any point in pregnancy is the first sign on the list. Ring your midwife, your doctor or 111 and treat it as an emergency rather than watching it.',
    bodyAr: 'النزيف في أي وقت من الحمل هو أول علامة على القائمة. اتصلي بقابلتك أو طبيبتك أو بالرقم 111، واعتبريه حالة طارئة لا شيئاً تراقبينه.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Brown or pink discharge',
    titleAr: 'إفراز بني أو وردي',
    bodyEn: 'Discharge that is brown or pink is the second sign on the list, and it is listed apart from the show, which the NHS calls yellow or bloody mucus and normal. Ring about this one.',
    bodyAr: 'الإفراز البني أو الوردي هو العلامة الثانية على القائمة، وهو مذكور هنا منفصلاً عن السدادة التي تسميها الصحة البريطانية مخاطاً أصفر أو دموياً وطبيعياً. اتصلي بشأن هذا الإفراز.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Itching that is worse at night',
    titleAr: 'حكة تشتد في الليل',
    bodyEn: 'Severe itching, particularly at night, is on the list. The NHS advice for itching without a rash, worse on the hands and feet and worse at night, is to contact the maternity unit urgently.',
    bodyAr: 'الحكة الشديدة، خصوصاً في الليل، على القائمة. ونصيحة الصحة البريطانية للحكة بلا طفح، التي تشتد في اليدين والقدمين وفي الليل، هي الاتصال بوحدة الولادة فوراً.',
    source: Source('NHS · Itching in pregnancy', 'https://www.nhs.uk/pregnancy/complications/itching-and-intrahepatic-cholestasis/', labelAr: 'الصحة البريطانية · الحكة في الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'A headache that will not go',
    titleAr: 'صداع لا يزول',
    bodyEn: 'A terrible headache that will not go away is on the list. With any of the signs that follow it, the NHS treats the group as pre-eclampsia until it is checked, so do not wait for it to pass.',
    bodyAr: 'الصداع الشديد الذي لا يزول على القائمة. ومع أي من العلامات التي تليه تعامل الصحة البريطانية المجموعة كتسمم حمل حتى يُفحص، فلا تنتظري أن يمر.',
    source: Source('NHS · Pre-eclampsia', 'https://www.nhs.uk/conditions/pre-eclampsia/', labelAr: 'الصحة البريطانية · تسمم الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Vision that changes',
    titleAr: 'تغيّر في الرؤية',
    bodyEn: 'Blurring, sensitivity to light, or seeing spots and flashing lights are on the list, and they belong with the headache and the rib pain in the same pre-eclampsia group.',
    bodyAr: 'تشوش الرؤية، أو حساسية الضوء، أو رؤية نقاط وأضواء وامضة على القائمة، وهي مع الصداع وألم الأضلاع في مجموعة تسمم الحمل نفسها.',
    source: Source('NHS · Pre-eclampsia', 'https://www.nhs.uk/conditions/pre-eclampsia/', labelAr: 'الصحة البريطانية · تسمم الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Pain just below the ribs',
    titleAr: 'ألم تحت الأضلاع مباشرة',
    bodyEn: 'Pain just below the ribs is on the list, and the NHS counts it with the headache and the vision changes rather than as indigestion.',
    bodyAr: 'ألم تحت الأضلاع مباشرة على القائمة، وتحصيه الصحة البريطانية مع الصداع وتغيّر الرؤية، لا مع عسر الهضم.',
    source: Source('NHS · Pre-eclampsia', 'https://www.nhs.uk/conditions/pre-eclampsia/', labelAr: 'الصحة البريطانية · تسمم الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Swelling that is extreme',
    titleAr: 'تورم شديد',
    bodyEn: 'Extreme swelling of the feet, ankles, hands and face is on the list. Swelling is ordinary in late pregnancy; what makes this the sign is how much of it there is, and how suddenly.',
    bodyAr: 'التورم الشديد في القدمين والكاحلين واليدين والوجه على القائمة. والتورم عادي في آخر الحمل، والذي يجعل هذا علامة هو مقداره ومفاجأته.',
    source: Source('NHS · Pre-eclampsia', 'https://www.nhs.uk/conditions/pre-eclampsia/', labelAr: 'الصحة البريطانية · تسمم الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Stomach pain that does not go',
    titleAr: 'ألم بطن لا يزول',
    bodyEn: 'Persistent stomach pains are on the list. Ring about pain that stays rather than pain that comes and goes.',
    bodyAr: 'ألم البطن المستمر على القائمة. اتصلي بشأن الألم الذي يبقى، لا الذي يجيء ويذهب.',
    source: Source('NHS · Week 39', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-39/', labelAr: 'الصحة البريطانية · الأسبوع 39'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'A temperature above 37.5',
    titleAr: 'حرارة أعلى من 37.5',
    bodyEn: 'A temperature above 37.5 degrees C, with none of the other flu or cold symptoms, is the last sign on the list. Tommy\'s describes a temperature like this as a possible hidden infection that needs checking.',
    bodyAr: 'حرارة أعلى من 37.5 درجة مئوية، بلا أي من أعراض الإنفلونزا أو الزكام الأخرى، هي آخر علامة على القائمة. وتصف توميز حرارة كهذه بأنها قد تكون عدوى خفية تحتاج إلى فحص.',
    source: Source('Tommy\'s · Week 37', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/37-weeks-pregnant', labelAr: 'توميز · الأسبوع 37'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
