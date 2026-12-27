// Week 5: the week most people find out, and the week the heart starts.
//
// The symptom set was written in week 4 and is not repeated here. What is new
// this week is the embryo's own development, the things that look like a period
// but are not, and the sickness that has a name and a cause.
//
// 19 cards of its own, plus the 15 standing cards. Groups: the baby 6, her body
// 8, appointments 2, when to call 2.
//
// Sources read on 27 December 2026: the week 5 page, Tommy's early signs and
// symptoms, and Tommy's morning sickness.

import '../spec.dart';

const week05Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About the size of a sesame seed',
    titleAr: 'بحجم حبة سمسم',
    bodyEn: 'Your baby is around 2mm long this week, about the size of a sesame seed.',
    bodyAr: 'طول طفلك هذا الأسبوع نحو 2 مليمتر، أي بحجم حبة سمسم.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The brain and spinal cord take shape',
    titleAr: 'الدماغ والحبل الشوكي يتشكلان',
    bodyEn: 'Your baby\'s nervous system is developing, and the brain and spinal cord are forming rapidly.',
    bodyAr: 'يتطور الجهاز العصبي عند طفلك، ويتشكل الدماغ والحبل الشوكي بسرعة.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The heart starts to beat',
    titleAr: 'القلب يبدأ بالنبض',
    bodyEn: 'The tiny heart is starting to form, and it will beat for the first time around now.',
    bodyAr: 'يبدأ القلب الصغير بالتكون، وسينبض أول نبضة في هذه الفترة.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A nose and eyes begin',
    titleAr: 'أنف وعينان تبدأ',
    bodyEn: 'The face is starting to take shape, with a tiny nose and little eyes. The eyes stay closed until around 28 weeks.',
    bodyAr: 'يبدأ الوجه بالتشكل، مع أنف صغير وعينين صغيرتين. وتبقى العينان مغلقتين حتى الأسبوع 28 تقريباً.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The umbilical cord is forming',
    titleAr: 'الحبل السري يتكون',
    bodyEn: 'Your baby has some of its own blood vessels already, and a string of them will make up the umbilical cord.',
    bodyAr: 'لطفلك أوعيته الدموية الخاصة، ومجموعة منها ستشكل الحبل السري.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'What the placenta does',
    titleAr: 'ما تفعله المشيمة',
    bodyEn: 'The placenta is being created now. It gives your baby nutrients and oxygen, and removes waste.',
    bodyAr: 'المشيمة تتكون الآن. وهي توصل الغذاء والأكسجين إلى طفلك وتزيل الفضلات.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The symptoms are the same as week 4',
    titleAr: 'الأعراض هي نفسها كما في الأسبوع 4',
    bodyEn: 'Early pregnancy symptoms are the same for the next few weeks. Tap to open the full set from week 4.',
    bodyAr: 'أعراض الحمل المبكر هي نفسها في الأسابيع القادمة. اضغطي لتفتحي القائمة الكاملة من الأسبوع 4.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensWeek: 4,
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Most people find out now',
    titleAr: 'أكثر الناس يعرفون الآن',
    bodyEn: 'Many women realise they are pregnant around week 5, when the period is late and they feel a bit under the weather.',
    bodyAr: 'كثير من النساء يعرفن أنهن حوامل في الأسبوع 5، حين يتأخر الحيض ويشعرن بتعب خفيف.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Spotting that looks like a period',
    titleAr: 'نزيف خفيف يشبه الحيض',
    bodyEn: 'Implantation bleeding happens when the embryo plants itself in the wall of the womb, often around when your period was due. It should not soak a pad.',
    bodyAr: 'نزيف الانغراس يحدث حين تغرس البويضة نفسها في جدار الرحم، وغالباً في وقت موعد الحيض. ولا يُفترض أن يبلل الفوطة.',
    source: Source('Tommy\'s · Early signs', 'https://www.tommys.org/pregnancy-information/im-pregnant/early-pregnancy/early-signs-and-symptoms-pregnancy', labelAr: 'توميز · علامات الحمل المبكرة'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Feeling sick has a cause',
    titleAr: 'الغثيان له سبب',
    bodyEn: 'Pregnancy sickness is probably caused by a hormone called GDF-15, and some people are more sensitive to it than others.',
    bodyAr: 'غثيان الحمل سببه على الأرجح هرمون يُسمى GDF-15، وبعض النساء أكثر حساسية له من غيرهن.',
    source: Source('Tommy\'s · Morning sickness', 'https://www.tommys.org/pregnancy-information/im-pregnant/early-pregnancy/morning-sickness', labelAr: 'توميز · غثيان الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'It eases by weeks 16 to 20',
    titleAr: 'يخف بين الأسبوع 16 و20',
    bodyEn: 'Feeling sick is usually worse in the first 12 weeks, and usually clears up by weeks 16 to 20.',
    bodyAr: 'الغثيان يكون عادة أشد في الأسابيع الاثني عشر الأولى، ويخف غالباً بين الأسبوع 16 والأسبوع 20.',
    source: Source('Tommy\'s · Morning sickness', 'https://www.tommys.org/pregnancy-information/im-pregnant/early-pregnancy/morning-sickness', labelAr: 'توميز · غثيان الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'No sickness is not a bad sign',
    titleAr: 'لا غثيان لا يعني خطراً',
    bodyEn: 'Morning sickness does not put your baby at risk, and not feeling sick does not mean the pregnancy is weaker. Symptoms differ for everyone.',
    bodyAr: 'غثيان الحمل لا يعرّض طفلك للخطر، وعدم الشعور به لا يعني أن الحمل أضعف. فالأعراض تختلف من امرأة لأخرى.',
    source: Source('Tommy\'s · Morning sickness', 'https://www.tommys.org/pregnancy-information/im-pregnant/early-pregnancy/morning-sickness', labelAr: 'توميز · غثيان الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Cravings come from hormones',
    titleAr: 'الاشتهاء سببه الهرمونات',
    bodyEn: 'Pregnancy cravings are caused by hormonal changes affecting your senses of taste and smell. Some people get them and some do not.',
    bodyAr: 'اشتهاء الطعام في الحمل سببه تغيّرات هرمونية تؤثر على حاستي الذوق والشم. وبعض النساء يشتهين وبعضهن لا.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Craving things that are not food',
    titleAr: 'اشتهاء أشياء ليست طعاماً',
    bodyEn: 'If you crave something unusual like dirt or chalk, tell your midwife or doctor. It can be a condition called pica, caused by a lack of iron.',
    bodyAr: 'إن اشتهيت شيئاً غريباً مثل التراب أو الطباشير فأخبري قابلتك أو طبيبتك. فقد تكون حالة تُسمى الوحم، سببها نقص الحديد.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Mood swings',
    titleAr: 'تقلبات المزاج',
    bodyEn: 'Mood swings are common in early pregnancy, and they come from the hormones rather than from anything you are doing wrong.',
    bodyAr: 'تقلبات المزاج شائعة في بداية الحمل، وسببها الهرمونات لا خطأ منك.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Now is a good time to test',
    titleAr: 'الآن وقت مناسب للاختبار',
    bodyEn: 'Home tests are sensitive to changes in your urine from week 3 or 4 onwards, so week 5 is a good time to take one.',
    bodyAr: 'اختبارات الحمل المنزلية تتأثر بتغيّرات البول من الأسبوع 3 أو 4، فالأسبوع 5 وقت مناسب لعمل الاختبار.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'One in five feel anxious',
    titleAr: 'واحدة من كل خمس تشعر بالقلق',
    bodyEn: 'Around 1 in 5 mums feel anxious or stressed during pregnancy. Talk to your midwife or doctor rather than keeping it to yourself.',
    bodyAr: 'نحو واحدة من كل خمس أمهات تشعر بالقلق أو التوتر في الحمل. فتكلمي مع قابلتك أو طبيبتك ولا تحتفظي به لنفسك.',
    source: Source('NHS · Week 5', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-5/', labelAr: 'الصحة البريطانية · الأسبوع 5'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ----------------------------------------------------------- when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Bleeding that soaks a pad',
    titleAr: 'نزيف يبلل الفوطة',
    bodyEn: 'Implantation bleeding should not be enough to soak through a pad or your underwear. Bleeding that does needs advice the same day.',
    bodyAr: 'نزيف الانغراس لا يُفترض أن يبلل الفوطة أو الملابس. والنزيف الذي يفعل ذلك يحتاج مشورة في اليوم نفسه.',
    source: Source('Tommy\'s · Early signs', 'https://www.tommys.org/pregnancy-information/im-pregnant/early-pregnancy/early-signs-and-symptoms-pregnancy', labelAr: 'توميز · علامات الحمل المبكرة'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Sickness you cannot keep up with',
    titleAr: 'قيء لا تستطيعين مجاراته',
    bodyEn: 'Very severe pregnancy sickness is called hyperemesis gravidarum and needs treatment. If you cannot keep food or drink down, get help.',
    bodyAr: 'الغثيان والقيء الشديد جداً يُسمى القيء الحملي المفرط ويحتاج علاجاً. فإن لم تستطيعي إبقاء الطعام أو الشراب في معدتك فاطلبي المساعدة.',
    source: Source('Tommy\'s · Morning sickness', 'https://www.tommys.org/pregnancy-information/im-pregnant/early-pregnancy/morning-sickness', labelAr: 'توميز · غثيان الحمل'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
