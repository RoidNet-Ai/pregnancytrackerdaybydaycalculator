// Week 2: the fertile window, and the test that comes after it.
//
// Still no baby group: in week 2 the egg has not been released. What the week
// can honestly say is how ovulation is timed, how often to have sex, and when a
// pregnancy test will actually work.
//
// 19 cards of its own, plus the 15 standing cards. The count fell out of the
// sources rather than being set in advance.
//
// Sources read on 27 December 2026: periods and fertility in the menstrual
// cycle, trying to get pregnant, and doing a pregnancy test.

import '../spec.dart';

const week02Cards = <WeekCard>[
  // ------------------------------------------------------------ her cycle
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Ovulation is the release of an egg',
    titleAr: 'التبويض هو إطلاق البويضة',
    bodyEn: 'In each cycle one egg is released from an ovary. That is ovulation, and you cannot get pregnant in a cycle where it does not happen.',
    bodyAr: 'في كل دورة تُطلق بويضة من أحد المبيضين. هذا هو التبويض، ولا يحدث الحمل في دورة لا تبويض فيها.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'About 14 days before your next period',
    titleAr: 'نحو 14 يوماً قبل الدورة القادمة',
    bodyEn: 'Ovulation is when you are most likely to get pregnant.',
    bodyAr: 'التبويض هو أكثر وقت يُرجَّى فيه الحمل.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Sperm can wait up to 7 days',
    titleAr: 'المني يبقى حتى 7 أيام',
    bodyEn: 'Sperm can survive in the fallopian tubes for up to 7 days after sex.',
    bodyAr: 'يستطيع المني أن يبقى حياً في قناتي فالوب حتى 7 أيام بعد الجماع.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Discharge like raw egg white',
    titleAr: 'إفرازات كبياض البيض',
    bodyEn: 'Around ovulation your discharge becomes thinner and stretchy, a bit like raw egg white.',
    bodyAr: 'حول التبويض تصبح الإفرازات أرق وأكثر مطاوعة، وتشبه بياض البيض النيء.',
    source: Source('NHS · The menstrual cycle', 'https://www.nhs.uk/conditions/periods/fertility-in-the-menstrual-cycle/', labelAr: 'الصحة البريطانية · الدورة الشهرية'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Sex every 2 to 3 days',
    titleAr: 'جماع كل يومين أو ثلاثة',
    bodyEn: 'If you are 39 or under and have sex without contraception every 2 to 3 days, you are likely to get pregnant within a year.',
    bodyAr: 'إن كان عمرك 39 أو أقل وجامعت شريكك دون مانع كل يومين إلى ثلاثة أيام، فالأرجح أن يحدث الحمل خلال سنة.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'It can take a year',
    titleAr: 'قد يستغرق سنة',
    bodyEn: 'The time it takes to get pregnant is different for everyone. If you have been trying for a year or more, speak to a GP.',
    bodyAr: 'المدة التي يستغرقها الحمل تختلف من امرأة لأخرى. وإن كنت تحاولين منذ سنة أو أكثر فتكلمي مع طبيبة عامة.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  WeekCard(
    group: CardGroup.body,
    titleEn: 'You will not know for a few weeks',
    titleAr: 'لن تعرفي قبل أسابيع',
    bodyEn: 'Once you stop contraception you will not know you are pregnant for the first few weeks, which is why the changes you make now are the ones that count.',
    bodyAr: 'بعد إيقاف المانع لن تعرفي أنك حامل في الأسابيع الأولى، ولهذا فإن ما تغيّرينه الآن هو ما يهم.',
    source: Source('Tommy\'s · Trying for a baby', 'https://www.tommys.org/pregnancy-information/planning-a-pregnancy/how-to-get-pregnant/12-things-do-when-trying-baby', labelAr: 'توميز · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Exercise helps fertility',
    titleAr: 'الحركة تساعد على الحمل',
    bodyEn: 'Exercise has been shown to improve fertility, as well as making your pregnancy and baby healthier.',
    bodyAr: 'ثبت أن الحركة تحسّن الخصوبة، إضافة إلى أنها تجعل حملك وطفلك أصح.',
    source: Source('Tommy\'s · Trying for a baby', 'https://www.tommys.org/pregnancy-information/planning-a-pregnancy/how-to-get-pregnant/12-things-do-when-trying-baby', labelAr: 'توميز · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  // ----------------------------------------------------------- the test
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'When to take a test',
    titleAr: 'متى تعملين الاختبار',
    bodyEn: 'Most pregnancy tests are most reliable from the first day of a missed period.',
    bodyAr: 'معظم اختبارات الحمل تكون أدق من أول يوم يتأخر فيه الحيض.',
    source: Source('NHS · Doing a pregnancy test', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/doing-a-pregnancy-test/', labelAr: 'الصحة البريطانية · اختبار الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'If you do not know when your period is due',
    titleAr: 'إن لم تعرفي موعد دورتك',
    bodyEn: 'Test at least 21 days after the last time you had sex without contraception.',
    bodyAr: 'اعملي الاختبار بعد 21 يوماً على الأقل من آخر جماع دون مانع.',
    source: Source('NHS · Doing a pregnancy test', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/doing-a-pregnancy-test/', labelAr: 'الصحة البريطانية · اختبار الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'What the test looks for',
    titleAr: 'ما يكشفه الاختبار',
    bodyEn: 'Pregnancy tests detect hCG, a hormone that starts to be produced around 6 days after fertilisation.',
    bodyAr: 'تكشف اختبارات الحمل هرمون hCG، ويبدأ إنتاجه بعد نحو 6 أيام من الإخصاب.',
    source: Source('NHS · Doing a pregnancy test', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/doing-a-pregnancy-test/', labelAr: 'الصحة البريطانية · اختبار الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'A positive is almost certainly right',
    titleAr: 'النتيجة الإيجابية تكاد تكون مؤكدة',
    bodyEn: 'A positive result on a home pregnancy test is almost certainly correct.',
    bodyAr: 'النتيجة الإيجابية في اختبار حمل منزلي تكاد تكون صحيحة تماماً.',
    source: Source('NHS · Doing a pregnancy test', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/doing-a-pregnancy-test/', labelAr: 'الصحة البريطانية · اختبار الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'A negative is less reliable',
    titleAr: 'النتيجة السلبية أقل موثوقية',
    bodyEn: 'A negative result is less reliable than a positive one, especially if you took the test too early.',
    bodyAr: 'النتيجة السلبية أقل موثوقية من الإيجابية، خاصة إن عملت الاختبار مبكراً.',
    source: Source('NHS · Doing a pregnancy test', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/doing-a-pregnancy-test/', labelAr: 'الصحة البريطانية · اختبار الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Test again in a few days',
    titleAr: 'أعيدي الاختبار بعد أيام',
    bodyEn: 'If the result is negative and you still think you are pregnant, wait a few days and test again.',
    bodyAr: 'إن كانت النتيجة سلبية وما زلت تظنين أنك حامل، فانتظري أياماً قليلة وأعيدي الاختبار.',
    source: Source('NHS · Doing a pregnancy test', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/doing-a-pregnancy-test/', labelAr: 'الصحة البريطانية · اختبار الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Negative twice and no period',
    titleAr: 'سلبيتان ولا حيض',
    bodyEn: 'If a second test is negative and your period has still not come, speak to your GP.',
    bodyAr: 'إن كانت النتيجة الثانية سلبية ولم يأتِ الحيض، فتكلمي مع طبيبة عامة.',
    source: Source('NHS · Doing a pregnancy test', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/doing-a-pregnancy-test/', labelAr: 'الصحة البريطانية · اختبار الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // --------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask after a year of trying',
    titleAr: 'اسألي بعد سنة من المحاولة',
    bodyEn: 'If you have been trying to get pregnant for a year or more, talk to your GP.',
    bodyAr: 'إن كنت تحاولين الحمل منذ سنة أو أكثر فتكلمي مع طبيبة عامة.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Ask about fertility tests',
    titleAr: 'اسألي عن فحوص الخصوبة',
    bodyEn: 'Your GP may refer you and your partner for tests, and there are treatments if a cause is found.',
    bodyAr: 'قد تحيلك طبيبتك أنت وشريكك إلى فحوص، وهناك علاجات إن وُجد سبب.',
    source: Source('NHS · Trying to get pregnant', 'https://www.nhs.uk/pregnancy/trying-for-a-baby/trying-to-get-pregnant/', labelAr: 'الصحة البريطانية · محاولة الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
