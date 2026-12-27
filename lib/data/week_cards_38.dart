// Week 38: the last measurements, the caesarean that waits, and the first
// conversation about going over.
//
// What is new this week: the baby at nearly 50cm and the end of "there is no
// room left to kick", the impatience everyone feels and the comments that make
// it worse, the leaking that is colostrum, what the appointment measures, why a
// planned caesarean is booked for 39 weeks rather than now, the first
// conversation about going past 41 weeks, induction as one in five, and home
// birth with the practical list the NHS gives it.
//
// No red-flag cards: the late-pregnancy red-flag set is being added to
// shared_sets by the wiring lane, and seven copies of the same list is the
// repetition the brief forbids. This week takes a pointer card to it when it
// exists, carrying the flag that is only true at 38.
//
// 14 cards of its own, plus the 15 standing cards. Groups: the baby 2, her
// body 2, appointments 4, what to ask 6, what to avoid 0, when to call 0.
//
// Sources read on 27 December 2026: the NHS week 38 page, the NHS appointments
// page, and the Tommy's week 38 page.

import '../spec.dart';

const week38Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Nearly half a metre',
    titleAr: 'نحو نصف متر',
    bodyEn: 'The baby measures nearly 50cm from head to heel, about the length of a leek or a stick of rhubarb.',
    bodyAr: 'طول طفلك الآن نحو 50 سنتيمتراً من الرأس إلى الكعب، بطول عود كرّاث أو عود سلق.',
    source: Source('Tommy\'s · Week 38', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/38-weeks-pregnant', labelAr: 'توميز · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'There is no "no room to kick"',
    titleAr: 'لا وجود لـ"ما بقي متسع للرفس"',
    bodyEn: 'The baby has all the space they need and should not be moving less. You should feel movements right up to and during labour.',
    bodyAr: 'لطفلك ما يحتاجه من متسع، ولا يصح أن تقل حركته. وستشعرين به يتحرك حتى المخاض وأثناءه.',
    source: Source('Tommy\'s · Week 38', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/38-weeks-pregnant', labelAr: 'توميز · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The impatience is not a failing',
    titleAr: 'عدم الصبر ليس عيباً',
    bodyEn: 'Being impatient, tired and frustrated now is common, and well-meant comments like "not long now" can make it worse.',
    bodyAr: 'عدم الصبر والتعب والضيق الآن شائع، وعبارة مثل "ما بقي إلا القليل" تُقال بنية طيبة وتزيد الأمر سوءاً.',
    source: Source('Tommy\'s · Week 38', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/38-weeks-pregnant', labelAr: 'توميز · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Leaking from the nipples',
    titleAr: 'سائل من الحلمتين',
    bodyEn: 'It is usually colostrum, the first milk, and it is normal in pregnancy. Tissue or breast pads deal with it.',
    bodyAr: 'ما يخرج من حلمتيك هو غالباً اللبأ، الحليب الأول، وهو طبيعي في الحمل. ويكفي منديل أو فوط صدر.',
    source: Source('Tommy\'s · Week 38', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/38-weeks-pregnant', labelAr: 'توميز · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'What this appointment measures',
    titleAr: 'ما يقيسه هذا الموعد',
    bodyEn: 'The bump is measured with a tape, your blood pressure is checked, and your urine is tested for protein, which can be a sign of pre-eclampsia.',
    bodyAr: 'يُقاس البطن بشريط، ويُفحص ضغط دمك، ويُختبر بولك بحثاً عن البروتين، وهو علامة محتملة على تسمم الحمل.',
    source: Source('NHS · Week 38', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-38/', labelAr: 'الصحة البريطانية · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Pre-eclampsia does not stop at the birth',
    titleAr: 'تسمم الحمل لا يتوقف عند الولادة',
    bodyEn: 'It can happen in the second half of pregnancy, and it can happen after the baby is delivered.',
    bodyAr: 'قد يحدث في النصف الثاني من الحمل، وقد يحدث بعد ولادة الطفل.',
    source: Source('NHS · Week 38', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-38/', labelAr: 'الصحة البريطانية · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Why the caesarean is not booked for tomorrow',
    titleAr: 'لماذا لا تُحجز القيصرية للغد',
    bodyEn: 'A planned caesarean is usually booked for at least 39 weeks, to give the baby\'s lungs the best chance of being fully developed.',
    bodyAr: 'تُجدول القيصرية المخططة عادة في الأسبوع 39 على الأقل، ليكتمل نمو رئتي الطفل قدر الإمكان.',
    source: Source('NHS · Week 38', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-38/', labelAr: 'الصحة البريطانية · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'One in five labours is started for her',
    titleAr: 'واحدة من كل خمس ولادات تبدأ بالتحريض',
    bodyEn: 'Induction brings labour on with a tablet or gel in the vagina, and around 1 in 5 labours start this way.',
    bodyAr: 'التحريض يبدأ المخاض بحبة أو جل في المهبل، ونحو 1 من كل 5 ولادات تبدأ بهذه الطريقة.',
    source: Source('NHS · Week 38', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-38/', labelAr: 'الصحة البريطانية · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Going over: the first conversation',
    titleAr: 'تجاوز الموعد: أول حديث',
    bodyEn: 'Your team will raise it at this appointment. If the pregnancy goes on past 41 weeks there can be risks for you or the baby, and an induction may be offered.',
    bodyAr: 'سيثير فريقك هذا في موعدك. فإن تجاوز الحمل 41 أسبوعاً فقد تكون هناك مخاطر عليك أو على طفلك، وقد يُعرض عليك تحريض المخاض.',
    source: Source('NHS · Week 38', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-38/', labelAr: 'الصحة البريطانية · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Home birth is one in fifty',
    titleAr: 'الولادة في البيت واحدة من خمسين',
    bodyEn: 'Around 1 in 50 women in England have their baby at home, with a midwife.',
    bodyAr: 'نحو 1 من كل 50 امرأة في إنكلترا تلد في بيتها، ومعها قابلة.',
    source: Source('NHS · Week 38', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-38/', labelAr: 'الصحة البريطانية · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'What to have ready at home',
    titleAr: 'ما تجهزينه في البيت',
    bodyEn: 'Something to wear in labour, a nursing bra, breast pads, maternity pads and the new-baby essentials, plus towels and waterproof sheets for the fluids.',
    bodyAr: 'ما تلبسينه في المخاض، وحمالة إرضاع، وفوط صدر، وفوط أمومة، وأساسيات المولود، مع مناشف وشراشف مقاومة للماء للسوائل.',
    source: Source('NHS · Week 38', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-38/', labelAr: 'الصحة البريطانية · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Gas and air comes with the midwife',
    titleAr: 'الغاز والهواء تجلبه القابلة',
    bodyEn: 'A TENS machine, a birthing ball and a pool are yours to arrange. Your midwife can bring Entonox and pethidine on the day.',
    bodyAr: 'جهاز TENS وكرة الولادة وحوض الماء ترتبينها بنفسك. أما الغاز والهواء والبيثيدين فتجلبهما قابلتك يوم الولادة.',
    source: Source('NHS · Week 38', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-38/', labelAr: 'الصحة البريطانية · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Pack the bag even for a home birth',
    titleAr: 'جهزي الحقيبة حتى للولادة في البيت',
    bodyEn: 'A transfer to hospital can happen quickly if something changes, so have a hospital bag packed anyway.',
    bodyAr: 'قد يحدث النقل إلى المستشفى بسرعة إن تغير شيء، فجهزي حقيبة المستشفى على أي حال.',
    source: Source('NHS · Week 38', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-38/', labelAr: 'الصحة البريطانية · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'The baby is the boss',
    titleAr: 'الطفل هو من يقرر',
    bodyEn: 'Flexibility is what makes any birth plan work, in the NHS\'s own words: whatever type of birth you choose, ultimately your baby is the boss.',
    bodyAr: 'المرونة هي ما ينجح أي خطة ولادة، وبكلمات الصحة البريطانية: أياً كان نوع الولادة الذي تختارينه، فالطفل في النهاية هو من يقرر.',
    source: Source('NHS · Week 38', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/3rd-trimester/week-38/', labelAr: 'الصحة البريطانية · الأسبوع 38'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
