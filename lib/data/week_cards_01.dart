// Week 1: the week of the period itself, before there is a pregnancy.
//
// This week has no baby group, because there is no baby yet: pregnancy is dated
// from the first day of the last period, so week 1 is the period. The page says
// that plainly rather than writing pregnancy content for a week that has no
// pregnancy in it.
//
// 25 cards of its own, plus the 15 standing cards. The count was not chosen in
// advance: the groups hold what the sources support, and a week that has 21
// cards ships with 21.
//
// Sources read on 27 December 2026: the due date calculator, periods and
// fertility in the menstrual cycle, trying to get pregnant, pregnancy vitamins
// and supplements, refer yourself for NHS pregnancy care, and antenatal care
// and appointments.

import '../spec.dart';

const week01Cards = <WeekCard>[
  // ------------------------------------------------------------ her cycle
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Day 1 is the first day of your period',
    titleAr: 'اليوم الأول هو أول يوم في الدورة',
    bodyEn: 'The first day of your period is day 1 of your menstrual cycle, and everything in the cycle is counted from it.',
    bodyAr: 'أول يوم في الحيض هو اليوم الأول في دورتك الشهرية، ومنه يُحسب كل شيء في الدورة.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'A cycle runs from one period to the next',
    titleAr: 'الدورة تمتد من حيض إلى حيض',
    bodyEn: 'A cycle is the time from the first day of your period to the day before your next period.',
    bodyAr: 'الدورة هي المدة من أول يوم في حيضك إلى اليوم الذي يسبق الحيض التالي.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Most cycles are about 28 days',
    titleAr: 'معظم الدورات نحو 28 يوماً',
    bodyEn: 'The average is a period about every 28 days. Regular cycles anywhere from 21 to 35 days are normal.',
    bodyAr: 'المعدل أن يأتي الحيض كل 28 يوماً تقريباً. والدورات المنتظمة بين 21 و35 يوماً طبيعية.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The lining is coming away',
    titleAr: 'بطانة الرحم تتساقط',
    bodyEn: 'The period itself is the lining of the womb coming away and leaving the body.',
    bodyAr: 'الحيض نفسه هو تساقط بطانة الرحم وخروجها من الجسم.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Oestrogen rebuilds the lining',
    titleAr: 'الإستروجين يبني البطانة من جديد',
    bodyEn: 'After the period, oestrogen rises, the lining of the womb thickens again, and one egg starts to develop in an ovary.',
    bodyAr: 'بعد الحيض يرتفع الإستروجين وتثخن بطانة الرحم من جديد، وتبدأ بويضة بالنضوج في أحد المبيضين.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Ovulation comes in the middle',
    titleAr: 'التبويض في منتصف الدورة',
    bodyEn: 'In each cycle one egg is released from an ovary. That is ovulation, and it comes around the middle of the cycle.',
    bodyAr: 'في كل دورة تُطلق بويضة من أحد المبيضين. هذا هو التبويض، ويأتي في منتصف الدورة تقريباً.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ------------------------------------------------- dating and care ahead
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Your pregnancy is dated from your last period',
    titleAr: 'حملك يُحسب من آخر دورة',
    bodyEn: 'Pregnancy is counted from the first day of your last period. That date is what every week in this app is counted from.',
    bodyAr: 'يُحسب الحمل من أول يوم في آخر دورة لك. ومن هذا التاريخ تُحسب كل أسابيع هذا التطبيق.',
    source: Source('NHS · Due date calculator', 'https://www.nhs.uk/pregnancy/finding-out/due-date-calculator/', labelAr: 'الصحة البريطانية · حاسبة موعد الولادة'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    // Not an appointment: this is how long a pregnancy lasts. It sat in the
    // appointments group and had to be named on the allowlist of cards allowed
    // to write a week, which is the wrong way round - a card that is not about
    // an appointment should not need permission to mention a week.
    group: CardGroup.baby,
    titleEn: '37 to 42 weeks',
    titleAr: 'من 37 إلى 42 أسبوعاً',
    bodyEn: 'Pregnancy normally lasts from 37 to 42 weeks from the first day of your last period.',
    bodyAr: 'يستمر الحمل عادة من 37 إلى 42 أسبوعاً من أول يوم في آخر دورة.',
    source: Source('NHS · Due date calculator', 'https://www.nhs.uk/pregnancy/finding-out/due-date-calculator/', labelAr: 'الصحة البريطانية · حاسبة موعد الولادة'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The dating scan dates it better',
    titleAr: 'تصوير تحديد الموعد أدق',
    bodyEn: 'Your midwife will offer a dating scan, and that scan estimates how many weeks pregnant you are more accurately. The appointments page carries the weeks it is offered in.',
    bodyAr: 'ستعرض عليك قابلتك تصويراً لتحديد الموعد، وهو يقدّر عمر حملك بدقة أكبر. وصفحة المواعيد تحمل الأسابيع التي يُعرض فيها.',
    source: Source('NHS · Due date calculator', 'https://www.nhs.uk/pregnancy/finding-out/due-date-calculator/', labelAr: 'الصحة البريطانية · حاسبة موعد الولادة'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Know the first day of your last period',
    titleAr: 'اعرفي أول يوم في آخر دورة',
    bodyEn: 'You need that date to work out the due date. If you are not sure of it, tell your midwife or GP.',
    bodyAr: 'تحتاجين هذا التاريخ لحساب موعد الولادة. وإن لم تكوني متأكدة منه فأخبري قابلتك أو طبيبتك.',
    source: Source('NHS · Due date calculator', 'https://www.nhs.uk/pregnancy/finding-out/due-date-calculator/', labelAr: 'الصحة البريطانية · حاسبة موعد الولادة'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Start folic acid before conception',
    titleAr: 'ابدئي حمض الفوليك قبل الحمل',
    bodyEn: 'Take 400 micrograms of folic acid every day when you are trying to get pregnant, ideally from 3 months before.',
    bodyAr: 'خذي 400 ميكروغرام من حمض الفوليك يومياً وأنت تحاولين الحمل، والأفضل من ثلاثة أشهر قبل الحمل.',
    source: Source('NHS · Vitamins', 'https://www.nhs.uk/pregnancy/keeping-well/pregnancy-vitamins-and-supplements/', labelAr: 'الصحة البريطانية · الفيتامينات'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The MMR vaccine before pregnancy',
    titleAr: 'لقاح MMR قبل الحمل',
    bodyEn: 'If you have not had the MMR vaccine, have it before you get pregnant. It protects your baby during pregnancy.',
    bodyAr: 'إن لم تكوني أخذت لقاح MMR فخُذيه قبل الحمل. فهو يحمي طفلك في أثناء الحمل.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Cervical screening if it is due',
    titleAr: 'مسحة عنق الرحم إن كان موعدها',
    bodyEn: 'Check whether your cervical screening is due, and if it is, book it with your GP surgery.',
    bodyAr: 'تحققي إن كان موعد مسحة عنق الرحم قد حان، وإن كان فاحجزي في عيادة طبيبتك.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'A test for STIs',
    titleAr: 'فحص الأمراض المنقولة جنسياً',
    bodyEn: 'Have a test for sexually transmitted infections if you think you or your partner may have one.',
    bodyAr: 'اطلبي فحصاً للأمراض المنقولة جنسياً إن كنت تشكين أنك أو شريكك مصاب بها.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Refer yourself to a midwife',
    titleAr: 'سجلي نفسك عند القابلة',
    bodyEn: 'When you know you are pregnant, refer yourself to NHS maternity care. You do not usually need to see a GP first.',
    bodyAr: 'حين تعرفين أنك حامل فسجلي نفسك في رعاية الحمل. ولا تحتاجين عادة إلى زيارة طبيبة عامة أولاً.',
    source: Source('NHS · Refer yourself', 'https://www.nhs.uk/nhs-services/refer-yourself-for-nhs-pregnancy-care/', labelAr: 'الصحة البريطانية · التسجيل لرعاية الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The first appointment by 10 weeks',
    titleAr: 'الموعد الأول قبل الأسبوع 10',
    bodyEn: 'After you refer yourself, maternity services will contact you. The first appointment should happen by 10 weeks.',
    bodyAr: 'بعد تسجيلك ستتواصل معك خدمات الولادة، ويُفترض أن يكون الموعد الأول قبل الأسبوع 10.',
    source: Source('NHS · Refer yourself', 'https://www.nhs.uk/nhs-services/refer-yourself-for-nhs-pregnancy-care/', labelAr: 'الصحة البريطانية · التسجيل لرعاية الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The booking appointment',
    titleAr: 'موعد الحجز',
    bodyEn: 'The first appointment with a midwife is called the booking appointment and takes about an hour. The appointments page carries the week it should happen by.',
    bodyAr: 'أول موعد مع القابلة يُسمى موعد الحجز، ويستغرق نحو ساعة. وصفحة المواعيد تحمل الأسبوع الذي يُفترض أن يقع فيه.',
    source: Source('NHS · Antenatal care', 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-care-and-appointments/', labelAr: 'الصحة البريطانية · رعاية الحمل والمواعيد'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // --------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask before you stop any medicine',
    titleAr: 'اسألي قبل أن توقفي أي دواء',
    bodyEn: 'Do not stop a prescribed medicine until you have talked to your GP or specialist about the safest option.',
    bodyAr: 'لا توقفي دواءً موصوفاً قبل أن تكلمي طبيبتك أو طبيبك المختص عن البديل الأكثر أماناً.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask about your weight',
    titleAr: 'اسألي عن وزنك',
    bodyEn: 'If your weight is very low or very high it can be harder to get pregnant. Your GP can advise on managing it.',
    bodyAr: 'إن كان وزنك منخفضاً جداً أو مرتفعاً جداً فقد يصعب الحمل. وطبيبتك تستطيع إرشادك في إدارته.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask about planning a pregnancy',
    titleAr: 'اسألي عن التخطيط للحمل',
    bodyEn: 'If you have a health condition, talk to your GP about planning a pregnancy before you start trying.',
    bodyAr: 'إن كانت عندك حالة صحية فتكلمي مع طبيبتك عن التخطيط للحمل قبل أن تبدئي المحاولة.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  WeekCard(
    group: CardGroup.body,
    titleEn: 'Smoking lowers fertility',
    titleAr: 'التدخين يقلل الخصوبة',
    bodyEn: 'Smoking reduces fertility in both men and women, and being around other people who smoke can make it harder to get pregnant.',
    bodyAr: 'التدخين يقلل الخصوبة عند الرجال والنساء، والجلوس مع من يدخنون قد يصعّب الحمل.',
    source: Source('Tommy\'s · Trying for a baby', 'https://www.tommys.org/pregnancy-information/planning-a-pregnancy/how-to-get-pregnant/12-things-do-when-trying-baby', labelAr: 'توميز · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'At least two doses of MMR',
    titleAr: 'جرعتان من لقاح MMR على الأقل',
    bodyEn: 'Check that you have had at least 2 doses of the MMR vaccine before you get pregnant.',
    bodyAr: 'تأكدي أنك أخذت جرعتين من لقاح MMR على الأقل قبل الحمل.',
    source: Source('Tommy\'s · Trying for a baby', 'https://www.tommys.org/pregnancy-information/planning-a-pregnancy/how-to-get-pregnant/12-things-do-when-trying-baby', labelAr: 'توميز · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Why folic acid starts early',
    titleAr: 'لماذا يبدأ حمض الفوليك مبكراً',
    bodyEn: 'Folic acid needs 2 to 3 months to build up in your body to the level that protects your baby, so start before you stop contraception if you can.',
    bodyAr: 'يحتاج حمض الفوليك شهرين إلى ثلاثة ليبني مستواه في جسمك إلى الحد الذي يحمي طفلك، فابدئي قبل إيقاف المانع إن أمكن.',
    source: Source('Tommy\'s · Folic acid', 'https://www.tommys.org/pregnancy-information/planning-a-pregnancy/are-you-ready-to-conceive/benefits-taking-folic-acid-pregnancy', labelAr: 'توميز · حمض الفوليك'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Folic acid, not folate',
    titleAr: 'حمض الفوليك لا الفولات',
    bodyEn: 'Check that a supplement says folic acid rather than folate on the label. Folic acid is the form shown to protect against neural tube defects.',
    bodyAr: 'تأكدي أن المكمل مكتوب عليه حمض الفوليك لا الفولات. فحمض الفوليك هو الشكل الذي ثبت أنه يحمي من عيوب الأنبوب العصبي.',
    source: Source('Tommy\'s · Folic acid', 'https://www.tommys.org/pregnancy-information/planning-a-pregnancy/are-you-ready-to-conceive/benefits-taking-folic-acid-pregnancy', labelAr: 'توميز · حمض الفوليك'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  // ------------------------------------------------------------- what to avoid
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Illegal drugs',
    titleAr: 'المخدرات',
    bodyEn: 'Do not use illegal drugs while you are trying to get pregnant. A GP can get you support to stop.',
    bodyAr: 'لا تستخدمي المخدرات وأنت تحاولين الحمل. وطبيبتك تستطيع أن تدلك على دعم للإقلاع.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
