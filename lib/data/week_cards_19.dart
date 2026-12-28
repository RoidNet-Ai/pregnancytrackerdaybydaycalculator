// Week 19: the fat under the skin, the loosened ligaments, and the second scan.
//
// The symptoms are in the trimester's set, so the pointer card is here. What is
// new: the lanugo and the adult teeth, relaxin and what it does to her joints,
// sleep positions that help, and the scan that may fall this week or next.
//
// 11 cards of its own, plus the 15 standing cards. Groups: the baby 4, her body
// 4, appointments 2, what to ask 1.
//
// The "putting on weight" card was rewritten on 28 December 2026 rather than
// kept as it stood. The NHS week 19 page says "getting ready for the birth in
// about 21 weeks' time", which is 40 weeks from 19 and reads as a promise: the
// range is 37 to 42. The countdown is gone and the card now says what is true
// about the timing, sourced to the NHS overdue page, which carries the range.
//
// Sources read on 27 December 2026: the week 19 page and Tommy's week 19 page.

import '../spec.dart';

const week19Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Adult teeth line up behind the first set',
    titleAr: 'أسنان دائمة تصطف خلف الأولى',
    bodyEn: 'Your baby\'s adult teeth are starting to grow, lining up behind the first set.',
    bodyAr: 'تبدأ أسنان طفلك الدائمة بالنمو، وتصطف خلف أسنانه الأولى.',
    source: Source('NHS · Week 19', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-19/', labelAr: 'الصحة البريطانية · الأسبوع 19'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Plumper and less wrinkly',
    titleAr: 'أمتلأ وأقل تجعداً',
    bodyEn: 'Thin layers of fat are starting to form, so your baby looks plumper and less wrinkly.',
    bodyAr: 'تبدأ طبقات رقيقة من الدهن بالتشكل، فيبدو طفلك أمتلأ وأقل تجعداً.',
    source: Source('Tommy\'s · Week 19', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/19-weeks-pregnant', labelAr: 'توميز · الأسبوع 19'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A fine coat of hair keeps them warm',
    titleAr: 'شعر ناعم يدفئه',
    bodyEn: 'A fine layer of hair called lanugo covers your baby and helps keep them warm. Most of it is shed in the last weeks of pregnancy.',
    bodyAr: 'يغطي طفلك شعر ناعم يسمى الزغب ويساعده على الدفء. وأكثره يتساقط في الأسابيع الأخيرة من الحمل.',
    source: Source('Tommy\'s · Week 19', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/19-weeks-pregnant', labelAr: 'توميز · الأسبوع 19'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The birth comes when it comes',
    titleAr: 'لكل ولادة موعدها',
    bodyEn: 'Your baby is getting ready for the birth now. Pregnancy usually lasts between 37 and 42 weeks, so the due date is not a day you will give birth on: it is an estimate of when you reach 40 weeks, and many women give birth before or after it.',
    bodyAr: 'طفلك يستعد للولادة الآن. ويستمر الحمل عادة بين 37 و42 أسبوعاً، فالموعد ليس يوماً محدداً تلدين فيه، بل تقدير لوصولك إلى الأسبوع 40، وكثير من النساء يلدن قبله أو بعده.',
    source: Source('NHS · Overdue', 'https://www.nhs.uk/best-start-in-life/pregnancy/preparing-for-labour-and-birth/overdue-have-you-gone-past-your-due-date/', labelAr: 'الصحة البريطانية · تجاوز الموعد'),
    checkedEn: '28 Dec 2026',
    checkedAr: '28 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The second trimester symptoms, all together',
    titleAr: 'أعراض الثلث الثاني مجتمعة',
    bodyEn: 'The symptoms that last through the trimester are written once. Tap to open them.',
    bodyAr: 'الأعراض التي تستمر في الثلث مكتوبة مرة واحدة. اضغطي لفتحها.',
    source: Source('NHS · Week 19', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-19/', labelAr: 'الصحة البريطانية · الأسبوع 19'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensSet: 'second-trimester',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Ligaments loosened by relaxin',
    titleAr: 'أربطة ترتخي بهرمون الاسترخاء',
    bodyEn: 'The hormone relaxin loosens your ligaments, so your back, knees and ankles lose some of their usual support. Running may become uncomfortable.',
    bodyAr: 'هرمون الاسترخاء يرخي أربطتك، فيفقد ظهرك وركبتاك وكاحلاك بعض الدعم المعتاد. وقد يصبح الجري غير مريح.',
    source: Source('NHS · Week 19', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-19/', labelAr: 'الصحة البريطانية · الأسبوع 19'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Sleep on your side, with pillows',
    titleAr: 'نامي على جانبك وبوسائد',
    bodyEn: 'Sleep on your side, use pillows to support your bump, and try one between your knees.',
    bodyAr: 'نامي على جانبك، وضعي وسائد لدعم بطنك، ووسادة بين ركبتيك.',
    source: Source('NHS · Week 19', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/2nd-trimester/week-19/', labelAr: 'الصحة البريطانية · الأسبوع 19'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Feeling warmer than everyone else',
    titleAr: 'أدفأ ممن حولك',
    bodyEn: 'Hormone changes and more blood flowing to the skin make you feel warmer. Wear loose clothes and drink enough water.',
    bodyAr: 'تغيّر الهرمونات وزيادة الدم في الجلد يشعرانك بالدفء. فالبسي ملابس واسعة واشربي ماءً كافياً.',
    source: Source('Tommy\'s · Week 19', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/19-weeks-pregnant', labelAr: 'توميز · الأسبوع 19'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The second scan may fall now',
    titleAr: 'قد يحين التصوير الثاني الآن',
    bodyEn: 'If you have not had your second scan yet, it may be this week or next. It looks at how your baby is growing and developing, and at where your placenta is.',
    bodyAr: 'إن لم يكن قد جاء موعد تصويرك الثاني فقد يكون هذا الأسبوع أو القادم. وينظر إلى نمو طفلك وتطوره، وإلى موضع المشيمة.',
    source: Source('Tommy\'s · Week 19', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/19-weeks-pregnant', labelAr: 'توميز · الأسبوع 19'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'A low-lying placenta',
    titleAr: 'المشيمة المنخفضة',
    bodyEn: 'Some women find out at the scan that the placenta is low in the womb. It usually moves up as the womb grows, and if it stays low you may be offered a caesarean.',
    bodyAr: 'تعرف بعض النساء من التصوير أن المشيمة منخفضة في الرحم. وهي تصعد عادة مع نمو الرحم، وإن بقيت منخفضة فقد يُعرض عليك القيصرية.',
    source: Source('Tommy\'s · Week 19', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/19-weeks-pregnant', labelAr: 'توميز · الأسبوع 19'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'The size of the bump proves nothing on its own',
    titleAr: 'حجم البطن وحده لا يعني شيئاً',
    bodyEn: 'A big bump does not mean a big baby, and a small one does not mean a small baby. If you worry about how your baby is growing, tell your midwife.',
    bodyAr: 'البطن الكبير لا يعني طفلاً كبيراً، والصغير لا يعني طفلاً صغيراً. وإن قلقت من نمو طفلك فأخبري قابلتك.',
    source: Source('Tommy\'s · Week 19', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/19-weeks-pregnant', labelAr: 'توميز · الأسبوع 19'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
