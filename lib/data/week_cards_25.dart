// Week 25: the swelling that is usually nothing, and the employer deadline.
//
// The symptoms belong to the trimester's set, so the pointer card is here. What
// is new: puffy face and hands and when to mention them, the indigestion that
// arrives as the stomach is squeezed, and the week the employer has to be told.
//
// The top of the week page is left alone: the graphics lane is drawing the week
// head.
//
// 11 cards of its own, plus the 15 standing cards. Groups: the baby 3, her body
// 4, appointments 2, what to ask 2.
//
// Sources read on 27 December 2026: the week 25 page.

import '../spec.dart';

const week25Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A jump at a loud noise',
    titleAr: 'قفزة عند صوت عالٍ',
    bodyEn: 'This is an active time. A loud noise could make your baby jump and kick, which should not hurt but might take you by surprise.',
    bodyAr: 'هذه فترة نشاط. وقد يجعل صوت عالٍ طفلك يقفز ويرفس، وهذا لا يؤلم لكنه قد يفاجئك.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The occasional hiccup',
    titleAr: 'حازوقة من حين لآخر',
    bodyEn: 'You might feel the occasional hiccup: small, regular jumps rather than a kick.',
    bodyAr: 'قد تشعرين بحازوقة من حين لآخر: حركات صغيرة منتظمة لا رفسة.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Most of the fluid is now urine',
    titleAr: 'معظم السائل الآن بول',
    bodyEn: 'Your baby is peeing into the amniotic fluid, and by now most of the liquid around them is urine. It cushions them and keeps the temperature steady.',
    bodyAr: 'يتبول طفلك في السائل الأمنيوسي، ومعظم السائل حوله الآن بول. وهو يخفف عنه الضغط ويحفظ الحرارة ثابتة.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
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
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'A puffy face and swollen hands',
    titleAr: 'وجه منتفخ ويدان متورمتان',
    bodyEn: 'Swelling in your face, hands and feet is usually harmless water retention. Mention it anyway, because your blood pressure should be checked.',
    bodyAr: 'تورّم الوجه واليدين والقدمين غالباً احتباس ماء لا يضر. لكن اذكريه لطبيبتك أو قابلتك، لأن ضغط دمك يجب أن يُقاس.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Indigestion as the stomach is squeezed',
    titleAr: 'حموضة مع ضغط المعدة',
    bodyEn: 'Burning in the chest, bloating and nausea after eating are usually indigestion. Smaller meals, sitting up straight and less caffeine all help.',
    bodyAr: 'حرقة في الصدر وانتفاخ وغثيان بعد الأكل هي حموضة عادة. والوجبات الصغيرة والجلوس مستوية وتقليل الكافيين تساعد.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Rich food makes it worse',
    titleAr: 'الطعام الدسم يزيدها',
    bodyEn: 'Rich, spicy and fatty food, and drinks with caffeine, make indigestion worse. Eat healthily and go easy on tea, coffee and energy drinks.',
    bodyAr: 'الطعام الدسم والحار والغني بالدهون، والمشروبات التي فيها كافيين، تزيد الحموضة. فكلي صحياً وقللي الشاي والقهوة ومشروبات الطاقة.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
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
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Your employer has to know by now',
    titleAr: 'على جهة عملك أن تعرف الآن',
    bodyEn: 'You need to tell your employer now if you have not already, so that you can get maternity pay and benefits. A partner who plans to take leave must tell theirs too.',
    bodyAr: 'عليك إخبار جهة عملك الآن إن لم تكوني فعلت، لتحصلي على أجر الأمومة والإعانات. وعلى شريكك إخبار جهة عمله إن كان يخطط لأخذ إجازة.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask about local support if you are on your own',
    titleAr: 'اسألي عن الدعم إن كنت وحدك',
    bodyEn: 'About 1 in 4 families is a single-parent family. If money or coping worries you, talk to your midwife about local support groups.',
    bodyAr: 'نحو أسرة من كل أربع أسرة يرعاها أب أو أم وحدها. وإن قلقت من المال أو من القدرة على التدبير فتكلمي مع قابلتك عن مجموعات الدعم المحلية.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask what counts as swelling to report',
    titleAr: 'اسألي أي تورم يستدعي اتصالاً',
    bodyEn: 'Ask your midwife which swelling is ordinary and which needs a call, so you are not guessing at 2am.',
    bodyAr: 'اسألي قابلتك أي تورم طبيعي وأي تورم يحتاج اتصالاً، حتى لا تخمني في منتصف الليل.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Your partner tells their employer too',
    titleAr: 'شريكك يخبر جهة عمله أيضاً',
    bodyEn: 'If your partner is taking paternity leave, they have to tell their employer as well. A female partner is entitled to it too, so it is not only for fathers.',
    bodyAr: 'إن كان شريكك سيأخذ إجازة أبوة فعليه أن يخبر جهة عمله أيضاً. والشريكة تستحقها أيضاً، فهي ليست للآباء وحدهم.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Swelling with a headache or blurred vision',
    titleAr: 'تورم مع صداع أو تشوش في الرؤية',
    bodyEn: 'Puffiness in the face, hands and feet is usually water retention and harmless. With a splitting headache, changes in your vision, or pain just below the ribs, call your maternity unit now, and call 111 if you cannot reach them.',
    bodyAr: 'انتفاخ الوجه واليدين والقدمين غالباً احتباس ماء وغير ضار. لكن مع صداع شديد، أو تغير في الرؤية، أو ألم تحت الأضلاع مباشرة، اتصلي بوحدة الولادة الآن، وبالرقم 111 إن لم تصلي إليهم.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Burping, and feeling full sooner',
    titleAr: 'تجشؤين وتشعرين بالامتلاء أسرع',
    bodyEn: 'Burping more and feeling full sooner is common now. Your growing baby has taken some of the room your stomach used to have, so it fills faster and pushes back.',
    bodyAr: 'كثرة التجشؤ والشعور بالامتلاء أسرع شائعة الآن. فطفلك المتزايد أخذ بعض المساحة التي كانت لمعدتك، فتمتلئ أسرع وتدفع الطعام إلى أعلى.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Smaller meals',
    titleAr: 'وجبات أصغر',
    bodyEn: 'Eating smaller meals means you do not end up overfull, which is what brings on the burning and the bloating. Five small meals beat three large ones now.',
    bodyAr: 'الوجبات الأصغر تمنعك من الامتلاء الزائد، وهو ما يجلب الحرقة والانتفاخ. خمس وجبات صغيرة أفضل من ثلاث كبيرة الآن.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Rich, spicy and fatty food',
    titleAr: 'الطعام الدسم والحار والمدهن',
    bodyEn: 'Rich, spicy and fatty food makes indigestion worse. Notice which meal it was rather than cutting out everything you like, and ask for it milder instead.',
    bodyAr: 'الطعام الدسم والحار والمدهن يزيد عسر الهضم. لاحظي أي وجبة كانت السبب بدل أن تحرمي نفسك من كل ما تحبينه، واطلبيه أخف حرارة.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The everyday advice, and the swelling worth mentioning',
    titleAr: 'نصيحة كل يوم، والتورم الذي يستحق الذكر',
    bodyEn: 'Vitamin D, iron, movement, the pelvic floor and your mood are written once and true every week. This week the one to act on is the swelling: mention it at the next appointment even though it is probably nothing.',
    bodyAr: 'فيتامين د والحديد والحركة وقاع الحوض ومزاجك مكتوبة مرة واحدة وتنطبق في كل أسبوع. والذي يستحق العمل هذا الأسبوع هو التورم: اذكريه في الموعد القادم حتى لو كان غالباً لا شيء.',
    source: Source('NHS · Week 25', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-25/', labelAr: 'الصحة البريطانية · الأسبوع 25'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'general-advice',
  ),
];
