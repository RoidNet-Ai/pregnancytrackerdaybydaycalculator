// Week 41: the week the conversation turns from waiting to deciding.
//
// What is new this week: the small risks that start to move and the NHS's own
// "still very small" beside them, induction as an offer rather than an
// instruction, the choice that stays hers, what a sweep is and what induction
// actually involves, the honest sentence about pain, and NICE's figures with
// NICE's own caveat in the same card as the figure - never underneath it.
//
// The general advice and the movement flags are not repeated here.
//
// 20 cards of its own, plus the 15 standing cards. Groups: the baby 3, her
// body 3, appointments 8, what to ask 4, what to avoid 1, when to call 1.
//
// Sources read on 27 December 2026: the NHS week 41 page, the NHS induction
// page, the NHS overdue page, the NHS appointments page, NICE NG207 with its
// appendix A, and the ACOG patient page on labour induction.

import '../spec.dart';

const week41Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Extra time is not a failure',
    titleAr: 'الوقت الإضافي ليس فشلاً',
    bodyEn: 'At this week your midwife or doctor will check in and talk through the next steps to help the baby arrive safely.',
    bodyAr: 'في هذا الأسبوع يطمئن عليك طبيبك أو قابلتك ويتحدث معك في الخطوات التالية لمساعدة طفلك على القدوم بسلام.',
    source: Source('NHS · Week 41', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-41/', labelAr: 'الصحة البريطانية · الأسبوع 41'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Where the risks begin to move',
    titleAr: 'من أين تبدأ المخاطر بالتحرك',
    bodyEn: 'It is usually safe to go up to a week past the due date, from 40 to 41 weeks. Once you reach 41 weeks the risks, while still very small, do start to increase.',
    bodyAr: 'من المعتاد أن يكون الحمل آمناً حتى أسبوع بعد الموعد، أي من 40 إلى 41. وبعد وصولك إلى 41 تبدأ المخاطر بالارتفاع، مع أنها ما زالت صغيرة جداً.',
    source: Source('NHS · Week 41', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-41/', labelAr: 'الصحة البريطانية · الأسبوع 41'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The three the NHS names',
    titleAr: 'المخاطر الثلاث التي تسميها',
    bodyEn: 'The NHS names three: needing a caesarean birth, the baby needing care in a neonatal unit, and stillbirth and neonatal death. It calls them still very small.',
    bodyAr: 'تسمي الصحة البريطانية ثلاثاً: الحاجة إلى قيصرية، واحتياج الطفل إلى رعاية في وحدة حديثي الولادة، ووفاة الجنين أو وفاة المولود. وتصفها بأنها ما زالت صغيرة جداً.',
    source: Source('NHS · Week 41', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-41/', labelAr: 'الصحة البريطانية · الأسبوع 41'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The honest sentence about pain',
    titleAr: 'الجملة الصادقة عن الألم',
    bodyEn: 'Induced labour is usually more painful than labour that starts on its own. That is the NHS\'s own sentence, and it is one of the things to weigh.',
    bodyAr: 'المخاض المحرَّض أكثر إيلاماً عادة من المخاض الذي يبدأ وحده. وهذه جملة الصحة البريطانية نفسها، وهي مما تزنيه قبل القرار.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Your pain relief is not restricted',
    titleAr: 'تسكين الألم لا يُقيَّد',
    bodyEn: 'Being induced does not take away your options: an epidural, and a water birth, are still available to you.',
    bodyAr: 'التحريض لا يسلبك خياراتك: الإيبيدورال والولادة في الماء ما زالا متاحين لك.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'More help at the birth',
    titleAr: 'مساعدة أكثر عند الولادة',
    bodyEn: 'If you are induced you are more likely to have an assisted delivery with forceps or ventouse.',
    bodyAr: 'إن حُرّض مخاضك فاحتمال الولادة المساعدة بالملقط أو الشفط أعلى.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'What the 41-week appointment covers',
    titleAr: 'ما يغطيه موعد الأسبوع 41',
    bodyEn: 'Your choices are talked through, the bump is felt for position and measured, blood pressure and urine are checked, and movements and your mental health are asked about.',
    bodyAr: 'تُناقش خياراتك، ويُتحسس وضع الطفل ويُقاس البطن، ويُفحص ضغط الدم والبول، ويُسأل عن الحركة وعن صحتك النفسية.',
    source: Source('NHS · Antenatal appointments', 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-care-and-appointments/', labelAr: 'الصحة البريطانية · مواعيد الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The offer, and why it is made',
    titleAr: 'العرض وسببه',
    bodyEn: 'Induction is offered if labour has not started by 41 weeks, because there is a higher risk of stillbirth or problems for the baby.',
    bodyAr: 'يُعرض التحريض إن لم يبدأ المخاض بحلول الأسبوع 41، لأن خطر وفاة الجنين أو مشكلات للطفل أعلى.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'It is your choice',
    titleAr: 'القرار قرارك',
    bodyEn: 'The NHS puts it plainly: it is your choice whether to have your labour induced or not.',
    bodyAr: 'تقول الصحة البريطانية بوضوح: القرار قرارك في تحريض مخاضك أو عدمه.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'One in five births is induced',
    titleAr: 'واحدة من كل خمس ولادات تُحرَّض',
    bodyEn: 'Around 1 in 5 births are induced, which means drugs are used to get the labour going.',
    bodyAr: 'نحو 1 من كل 5 ولادات تُحرَّض، أي أن أدوية تُستخدم لبدء المخاض.',
    source: Source('NHS · Week 41', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-41/', labelAr: 'الصحة البريطانية · الأسبوع 41'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'What a membrane sweep is',
    titleAr: 'ما مسح الأغشية',
    bodyEn: 'A finger is swept around the cervix to separate the membranes of the sac from it. It is usually offered after 39 weeks, it can feel uncomfortable, and it does not harm you or the baby.',
    bodyAr: 'يُمرَّر إصبع حول عنق الرحم لفصل أغشية الكيس عنه. ويُعرض عادة بعد الأسبوع 39، وقد يكون مزعجاً، ولا يضرك ولا يضر طفلك.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The two ways it is done',
    titleAr: 'طريقتان للتحريض',
    bodyEn: 'Hormones, as a vaginal tablet or gel or tablets you swallow, or a device, as a balloon catheter or an osmotic dilator. Hormones are usually offered first unless there is a reason not to.',
    bodyAr: 'هرمونات، على شكل حبة أو جل في المهبل أو حبوب تُبلع، أو أداة، على شكل قسطرة بالون أو موسّع أسموزي. والهرمونات تُعرض عادة أولاً إن لم يكن هناك سبب يمنع.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'It is not an instant',
    titleAr: 'ليس فورياً',
    bodyEn: 'It usually takes many hours for the treatment to start working, and you will usually stay in hospital, though in some cases you may be able to go home.',
    bodyAr: 'يستغرق العلاج عادة ساعات كثيرة ليبدأ مفعوله، وستبقين في المستشفى عادة، وقد تعودين إلى البيت في بعض الحالات.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'If it does not work the first time',
    titleAr: 'إن لم ينجح من المرة الأولى',
    bodyEn: 'Induction is not always successful. If labour does not start, the obstetrician and midwife assess you and the baby and may offer another method, a caesarean, or a few hours and a reassessment.',
    bodyAr: 'التحريض لا ينجح دائماً. وإن لم يبدأ المخاض يقيم الطبيب والقابلة حالتك وحال طفلك، وقد يعرضان طريقة أخرى أو قيصرية أو بضع ساعات ثم إعادة تقييم.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'The numbers, and NICE\'s caveat in the same breath',
    titleAr: 'الأرقام، وتحفّظ NICE في البطاقة نفسها',
    bodyEn: 'The comparison is induction at 41 weeks against 42: about 4 babies in 10,000 would be expected to die at 41, about 35 at 42, and for about 9,969 in 10,000 the outcome is the same either way. NICE adds that the absolute risk remains low.',
    bodyAr: 'المقارنة بين التحريض في الأسبوع 41 وفي 42: نحو 4 أطفال من كل 10,000 يُتوقع أن يموتوا عند 41، ونحو 35 عند 42، ولنحو 9,969 من كل 10,000 تكون النتيجة واحدة في الحالتين. وتضيف NICE أن الخطر المطلق يبقى منخفضاً.',
    source: Source('NICE NG207 · Appendix A', 'https://www.nice.org.uk/guidance/ng207/resources/appendices-a-b-and-c-10883967373/chapter/Appendix-A-Risks-associated-with-different-induction-of-labour-timing-strategies', labelAr: 'NICE · الملحق أ'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Where you are in the queue',
    titleAr: 'أين أنت في الطابور',
    bodyEn: 'Of the labours that start on their own, NICE\'s table shows 99.0% had started by 41 weeks and 6 days, and 0.9% started at 42 weeks or later.',
    bodyAr: 'من الولادات التي تبدأ وحدها، يُظهر جدول NICE أن 99.0% منها بدأت بحلول 41 أسبوعاً و6 أيام، و0.9% بدأت في 42 أسبوعاً أو بعدها.',
    source: Source('NICE NG207 · Recommendations', 'https://www.nice.org.uk/guidance/ng207/chapter/Recommendations', labelAr: 'NICE · التوصيات'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'What does not change between 41 and 42',
    titleAr: 'ما لا يتغير بين 41 و42',
    bodyEn: 'NICE expects these to be the same whichever timing is chosen: maternal death, caesarean birth, instrumental birth, unassisted vaginal birth, meconium aspiration syndrome and hypoxic-ischaemic encephalopathy.',
    bodyAr: 'تتوقع NICE أن تبقى هذه كما هي أياً كان التوقيت المختار: وفاة الأم، والقيصرية، والولادة المساعدة، والولادة المهبلية غير المساعدة، واستنشاق العقي، واعتلال الدماغ بنقص الأكسجة.',
    source: Source('NICE NG207 · Appendix A', 'https://www.nice.org.uk/guidance/ng207/resources/appendices-a-b-and-c-10883967373/chapter/Appendix-A-Risks-associated-with-different-induction-of-labour-timing-strategies', labelAr: 'NICE · الملحق أ'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'The door stays open',
    titleAr: 'الباب يبقى مفتوحاً',
    bodyEn: 'NICE says a woman who chooses to wait should be offered the chance to discuss the decision again at every review, and should ring her midwife or unit if she changes her mind or worries about movements.',
    bodyAr: 'تقول NICE إن من تختار الانتظار يُعرض عليها بحث القرار من جديد في كل مراجعة، وأن تتصل بقابلتها أو وحدتها إن غيرت رأيها أو قلقت على حركة الطفل.',
    source: Source('NICE NG207 · Recommendations', 'https://www.nice.org.uk/guidance/ng207/chapter/Recommendations', labelAr: 'NICE · التوصيات'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to avoid
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Nothing at home is proven to start it',
    titleAr: 'لا شيء في البيت مثبت لبدء المخاض',
    bodyEn: 'The NHS is direct: there are no proven ways to safely bring on labour at home, and if you are keen to get things moving, check with your midwife first.',
    bodyAr: 'الصحة البريطانية صريحة: لا توجد طرق مثبتة لبدء المخاض بأمان في البيت، وإن كنت متلهفة لتحريك الأمور فاستشيري قابلتك أولاً.',
    source: Source('NHS · Overdue', 'https://www.nhs.uk/best-start-in-life/pregnancy/preparing-for-labour-and-birth/overdue-have-you-gone-past-your-due-date/', labelAr: 'الصحة البريطانية · تجاوز الموعد'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ------------------------------------------------------------ when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Waters broken for more than 24 hours',
    titleAr: 'ماء نزل قبل أكثر من 24 ساعة',
    bodyEn: 'If your waters break more than 24 hours before labour starts, there is an increased risk of infection for you and your baby.',
    bodyAr: 'إن نزل ماؤك قبل بدء المخاض بأكثر من 24 ساعة، فالخطر على الأم والطفل أعلى.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
