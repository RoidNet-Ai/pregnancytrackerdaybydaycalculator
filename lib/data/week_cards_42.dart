// Week 42: no week page exists, and this is what is happening now.
//
// The NHS week-by-week guide stops at 41 and Tommy's at 40, so this week is
// built from the pages that own the subject: the NHS overdue page, the NHS
// induction page, NICE NG207 and its appendix, and the ACOG pages on labour
// induction and on monitoring the baby. Nothing here comes from anywhere else,
// and every figure is the one its own page prints.
//
// The order is deliberate: what the week is, then the choice, then what
// happens if she says yes, then what happens if she says no, and the figures
// last, each with its source's own caveat inside the same card. It reads as
// what is happening now, not as a deadline that has gone by.
//
// 18 cards of its own, plus the 15 standing cards. Groups: the baby 1, her
// body 1, appointments 9, what to ask 3, what to avoid 2, when to call 2.
//
// "Why the offer was made" sits in what to ask rather than in appointments:
// it names the 41-week point, and a card that names another week's appointment
// is exactly what the window guard exists to stop.

import '../spec.dart';

const week42Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The word on the form',
    titleAr: 'الكلمة على الورقة',
    bodyEn: 'A pregnancy that goes past 42 weeks is called post-term, and it is one of the situations in which the baby is watched with special tests.',
    bodyAr: 'الحمل الذي يتجاوز 42 أسبوعاً يُسمى "بعد المدة"، وهو من الحالات التي يُراقب فيها الطفل بفحوص خاصة.',
    source: Source('ACOG · Monitoring the baby', 'https://www.acog.org/womens-health/faqs/special-tests-for-monitoring-fetal-well-being', labelAr: 'ACOG · مراقبة الجنين'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'You are still inside the range',
    titleAr: 'أنت ما زلت داخل المدى',
    bodyEn: 'Pregnancy usually lasts between 37 and 42 weeks. The due date is an estimate of when you reach 40, and it is common to give birth before or after it.',
    bodyAr: 'يستمر الحمل عادة بين 37 و42 أسبوعاً. والموعد تقدير لوصولك إلى الأسبوع 40، ومن الشائع أن تلد المرأة قبله أو بعده.',
    source: Source('NHS · Overdue', 'https://www.nhs.uk/best-start-in-life/pregnancy/preparing-for-labour-and-birth/overdue-have-you-gone-past-your-due-date/', labelAr: 'الصحة البريطانية · تجاوز الموعد'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The choice is still yours',
    titleAr: 'القرار ما زال قرارك',
    bodyEn: 'It is your choice whether to have your labour induced or not. That does not change because the week number has.',
    bodyAr: 'القرار قرارك في تحريض مخاضك أو عدمه. وهذا لا يتغير لأن رقم الأسبوع كبر.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Why the offer was made',
    titleAr: 'لماذا قُدّم العرض',
    bodyEn: 'Induction is offered if labour has not started by 41 weeks, because there is a higher risk of stillbirth or problems for the baby.',
    bodyAr: 'يُعرض التحريض إن لم يبدأ المخاض بحلول الأسبوع 41، لأن خطر وفاة الجنين أو مشكلات للطفل أعلى.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'If you say no, this is what you get',
    titleAr: 'إن قلت لا، فهذا ما تحصلين عليه',
    bodyEn: 'If the pregnancy lasts longer than 42 weeks and you decide not to be induced, you should be offered increased monitoring to check the baby\'s wellbeing.',
    bodyAr: 'إن تجاوز الحمل 42 أسبوعاً وقررت عدم التحريض، فينبغي أن يُعرض عليك تخطيط إضافي للاطمئنان على طفلك.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'It can take more than one go',
    titleAr: 'قد يحتاج أكثر من محاولة',
    bodyEn: 'Induction is not always successful. If labour does not start, the team assess you and the baby and may offer another method, a caesarean, or a few hours and a reassessment.',
    bodyAr: 'التحريض لا ينجح دائماً. وإن لم يبدأ المخاض يقيم الفريق حالتك وحال طفلك، وقد يعرض طريقة أخرى أو قيصرية أو بضع ساعات ثم إعادة تقييم.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Why you are being seen more',
    titleAr: 'لماذا تُزارين أكثر',
    bodyEn: 'Special testing is done when there is a higher risk of complications, and a pregnancy past 42 weeks is one of the reasons on the list.',
    bodyAr: 'تُجرى الفحوص الخاصة عند ارتفاع خطر المضاعفات، والحمل بعد 42 أسبوعاً أحد أسباب تلك القائمة.',
    source: Source('ACOG · Monitoring the baby', 'https://www.acog.org/womens-health/faqs/special-tests-for-monitoring-fetal-well-being', labelAr: 'ACOG · مراقبة الجنين'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Twice a week is the English answer',
    titleAr: 'مرتان أسبوعياً، الجواب الإنكليزي',
    bodyEn: 'In England the extra monitoring from 42 weeks is twice-weekly cardiotocography and an ultrasound estimate of the deepest pocket of amniotic fluid.',
    bodyAr: 'في إنكلترا يكون التخطيط الإضافي من الأسبوع 42 مرتين أسبوعياً، مع تقدير بالسونار لأعمق جيب من سائل الأمنيوس.',
    source: Source('NICE NG207 · Recommendations', 'https://www.nice.org.uk/guidance/ng207/chapter/Recommendations', labelAr: 'NICE · التوصيات'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'What monitoring cannot do',
    titleAr: 'ما لا تستطيعه المراقبة',
    bodyEn: 'NICE says monitoring gives a snapshot of how the baby is at that moment, and cannot predict or prevent problems, including stillbirth. It is not a substitute for the decision.',
    bodyAr: 'تقول NICE إن المراقبة تعطي صورة عن حال الطفل في تلك اللحظة، ولا تستطيع التنبؤ بالمشكلات أو منعها، ومنها وفاة الجنين. فهي ليست بديلاً عن القرار.',
    source: Source('NICE NG207 · Recommendations', 'https://www.nice.org.uk/guidance/ng207/chapter/Recommendations', labelAr: 'NICE · التوصيات'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The belt and the twenty minutes',
    titleAr: 'الحزام والعشرون دقيقة',
    bodyEn: 'The nonstress test measures how the baby\'s heart rate responds when they move. You recline or lie down, it usually takes at least 20 minutes, and a belt with a sensor goes round your belly.',
    bodyAr: 'يقيس فحص عدم الإجهاد استجابة نبض الطفل لحركته. تستلقين أو تميلين إلى الخلف، ويستغرق 20 دقيقة على الأقل عادة، ويُلف حزام بمستشعر حول بطنك.',
    source: Source('ACOG · Monitoring the baby', 'https://www.acog.org/womens-health/faqs/special-tests-for-monitoring-fetal-well-being', labelAr: 'ACOG · مراقبة الجنين'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'Reactive, and what it means',
    titleAr: 'مطمئنة، ومعناها',
    bodyEn: 'Two or more accelerations in 20 minutes makes the result reactive, which means no problem shows for now. A nonreactive result may only mean the baby was asleep; the test may go on longer or the baby be woken with sound.',
    bodyAr: 'تسارعان أو أكثر في 20 دقيقة يجعل النتيجة مطمئنة، أي لا مشكلة ظاهرة الآن. والنتيجة غير المطمئنة قد تعني فقط أن الطفل كان نائماً، وقد يُطوَّل الفحص أو يُنبَّه الطفل بصوت.',
    source: Source('ACOG · Monitoring the baby', 'https://www.acog.org/womens-health/faqs/special-tests-for-monitoring-fetal-well-being', labelAr: 'ACOG · مراقبة الجنين'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'The score out of ten',
    titleAr: 'الدرجة من عشرة',
    bodyEn: 'A biophysical profile adds an ultrasound to the heart trace and scores five things 0 or 2: heart rate, breathing, movement, muscle tone and the amount of fluid. A score of 8 to 10 is reassuring.',
    bodyAr: 'يضيف الملف الأحيائي سوناراً إلى تخطيط القلب ويقيّم خمسة أمور بـ0 أو 2: النبض، والتنفس، والحركة، وتوتر العضلات، وكمية السائل. والدرجة من 8 إلى 10 مطمئنة.',
    source: Source('ACOG · Monitoring the baby', 'https://www.acog.org/womens-health/faqs/special-tests-for-monitoring-fetal-well-being', labelAr: 'ACOG · مراقبة الجنين'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to ask
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Special care, in numbers',
    titleAr: 'الرعاية الخاصة، بالأرقام',
    bodyEn: 'NICE expects about 300 babies in 10,000 to be admitted to a neonatal unit with induction at 41 weeks, and about 440 at 42. NICE\'s own comment on its figures: the absolute risk remains low.',
    bodyAr: 'تتوقع NICE أن يُدخل نحو 300 طفل من كل 10,000 إلى وحدة حديثي الولادة عند التحريض في 41، ونحو 440 عند 42. وتعليق NICE نفسه على أرقامه: الخطر المطلق يبقى منخفضاً.',
    source: Source('NICE NG207 · Appendix A', 'https://www.nice.org.uk/guidance/ng207/resources/appendices-a-b-and-c-10883967373/chapter/Appendix-A-Risks-associated-with-different-induction-of-labour-timing-strategies', labelAr: 'NICE · الملحق أ'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.ask,
    titleEn: 'Why closer watching may be offered',
    titleAr: 'لماذا قد تُعرض عليك مراقبة أقرب',
    bodyEn: 'NICE notes that women from some minority ethnic backgrounds, and women in the most deprived areas, have a higher rate of stillbirth and may benefit from closer monitoring and extra support. It is offered as more care, not as a label.',
    bodyAr: 'تشير NICE إلى أن نساء من بعض الخلفيات العرقية، ونساء في أكثر المناطق حرماناً، ترتفع عندهن نسبة وفيات الأجنة، وقد يستفدن من مراقبة أقرب ودعم إضافي. وهو عرض لمزيد من الرعاية، لا وسم.',
    source: Source('NICE NG207 · Recommendations', 'https://www.nice.org.uk/guidance/ng207/chapter/Recommendations', labelAr: 'NICE · التوصيات'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // -------------------------------------------------------------- what to avoid
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Nothing at home is proven',
    titleAr: 'لا شيء في البيت مثبت',
    bodyEn: 'The NHS says there are no proven ways to safely bring on labour at home. There is no evidence that hot baths, certain food or drinks, sex or herbal supplements start labour, and the safety of herbal supplements is not known.',
    bodyAr: 'تقول الصحة البريطانية إنه لا توجد طرق مثبتة لبدء المخاض بأمان في البيت. ولا دليل على أن الحمام الساخن أو طعام أو شراب معين أو الجماع أو المكملات العشبية تبدأ المخاض، وسلامة المكملات العشبية غير معروفة.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.avoid,
    titleEn: 'Sex, and the one exception',
    titleAr: 'الجماع، والاستثناء الوحيد',
    bodyEn: 'Sex will not cause harm, but it should be avoided if your waters have broken, because of the increased risk of infection.',
    bodyAr: 'الجماع لا يضر، لكن يُتجنب إن نزل الماء، بسبب ارتفاع خطر العدوى.',
    source: Source('NHS · Inducing labour', 'https://www.nhs.uk/pregnancy/labour-and-birth/inducing-labour/', labelAr: 'الصحة البريطانية · تحريض المخاض'),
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
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'The risks induction adds, named',
    titleAr: 'المخاطر التي يضيفها التحريض، مسمّاة',
    bodyEn: 'The ACOG names: the uterus overstimulated by oxytocin and contracting too often, which can change the baby\'s heartbeat; an infection of the waters that can affect the baby; and rupture of the uterus, which is rare.',
    bodyAr: 'تسمي ACOG: فرط تحفيز الرحم بالأوكسيتوسين وكثرة انقباضه، وقد يغيّر نبض الطفل؛ وعدوى في السائل قد تصيب الطفل؛ وتمزق الرحم، وهو نادر.',
    source: Source('ACOG · Labor induction', 'https://www.acog.org/womens-health/faqs/labor-induction', labelAr: 'ACOG · تحريض المخاض'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
