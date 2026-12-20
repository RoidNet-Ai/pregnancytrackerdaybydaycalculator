import 'package:material_ui/material_ui.dart';

import '../spec.dart';
import 'foods.dart';

/// Not const: the food list carries the day it was reviewed, and a date is
/// not a compile-time constant.
final AppSpec spec = AppSpec(
  id: 'pregnancytrackerdaybydaycalculator',
  packageId: 'com.roidnet.pregnancytrackerdaybydaycalculator',
  nameEn: 'Pregnancy Day by Day',
  nameAr: 'الحمل يوماً بيوم',
  taglineEn: 'Your pregnancy week by week, and the twelve weeks after',
  taglineAr: 'حملك أسبوعاً بأسبوع، والاثنا عشر أسبوعاً التي تليه',
  seedColor: Color(0xFF8A4F6D),
  foodTitleEn: 'Foods in pregnancy',
  foodTitleAr: 'الأطعمة في الحمل',
  foods: foodLibrary,
  foodsReviewedOn: foodsReviewedOn,
  introEn: 'Set your due date once and the app shows what this week means: what is happening, what to book, what to avoid, and the signs that mean call today. The twelve weeks after the birth follow in the same plan.',
  introAr: 'حددي موعد الولادة مرة واحدة، ويعرض التطبيق معنى هذا الأسبوع: ما يحدث، وما تحجزينه، وما تتجنبينه، والعلامات التي تعني اتصلي اليوم. وتأتي الاثنا عشر أسبوعاً بعد الولادة في الخطة نفسها.',
  hasSignature: true,
  hasSound: false,
  hasMedicines: false,
  feminine: true,
  proHeadlineEn: 'No ads, and one page for the midwife.',
  proHeadlineAr: 'بلا إعلانات، وصفحة واحدة للقابلة.',
  sheetIntroEn: 'Your weeks, the numbers you logged, and the questions worth raising at the next appointment.',
  sheetIntroAr: 'أسابيعك والأرقام التي سجلتها والأسئلة التي تستحق طرحها في الموعد القادم.',
  proBenefitsEn: [
    'Every week and every log on one sheet, ready to read out',
    'The full record, not only the last few days',
  ],
  proBenefitsAr: [
    'كل أسبوع وكل تسجيل في ورقة واحدة جاهزة للقراءة',
    'السجل كاملاً، لا آخر أيام فقط',
  ],
  signatureTitleEn: 'Where you are this week',
  signatureTitleAr: 'أين أنت هذا الأسبوع',
  reportTitleEn: 'Pregnancy summary',
  reportTitleAr: 'ملخص الحمل',

  weeks: [
    Week(
      titleEn: 'Week 4: the first missed period',
      titleAr: 'الأسبوع الرابع: أول دورة فائتة',
      steps: [
        PlanStep('Take a pregnancy test, and start folic acid 400 micrograms daily if you have not already', 'أجري اختبار الحمل، وابدئي حمض الفوليك 400 ميكروغرام يومياً إن لم تكوني قد بدأتِ'),
        PlanStep('Book with your GP or midwife: the first appointment is usually at 8 to 10 weeks', 'احجزي مع الطبيبة أو القابلة: الموعد الأول عادة بين الأسبوع الثامن والعاشر'),
        PlanStep('Stop alcohol and smoking now, not at twelve weeks', 'توقفي عن الكحول والتدخين الآن، لا في الأسبوع الثاني عشر'),
      ],
    ),
    Week(
      titleEn: 'Week 6: the heart is beating',
      titleAr: 'الأسبوع السادس: القلب ينبض',
      steps: [
        PlanStep('The heart starts to beat around day 22 and is usually visible on a scan by week 6', 'يبدأ القلب بالنبض حول اليوم الثاني والعشرين ويُرى عادة في التصوير بحلول الأسبوع السادس'),
        PlanStep('Nausea is common and does not mean something is wrong; small frequent meals help', 'الغثيان شائع ولا يعني مشكلة؛ الوجبات الصغيرة المتكررة تساعد'),
        PlanStep('Note any bleeding or one-sided pain and call your midwife the same day', 'سجلي أي نزيف أو ألم في جهة واحدة واتصلي بالقابلة في اليوم نفسه'),
      ],
    ),
    Week(
      titleEn: 'Week 8: the first appointment',
      titleAr: 'الأسبوع الثامن: الموعد الأول',
      steps: [
        PlanStep('The booking appointment takes about an hour: history, blood tests, blood pressure', 'موعد الحجز يستغرق نحو ساعة: التاريخ الصحي وتحاليل الدم وضغط الدم'),
        PlanStep('You will be offered screening for sickle cell and thalassaemia', 'سيُعرض عليك فحص الأنيميا المنجلية والثلاسيميا'),
        PlanStep('Ask which number to call out of hours, and save it in your phone', 'اسألي عن رقم الاتصال خارج أوقات العمل واحفظيه في هاتفك'),
      ],
    ),
    Week(
      titleEn: 'Week 10: the dating scan is booked',
      titleAr: 'الأسبوع العاشر: موعد تصوير تحديد العمر',
      steps: [
        PlanStep('The dating scan is usually between 11 and 14 weeks and gives your due date', 'تصوير تحديد العمر عادة بين الأسبوع الحادي عشر والرابع عشر ويحدد موعد الولادة'),
        PlanStep('Ask at the scan whether the nuchal measurement is being done for you', 'اسألي في التصوير هل سيُقاس سمك الرقبة لحالتك'),
        PlanStep('Write the due date here and let the app count the weeks for you', 'اكتبي موعد الولادة هنا ودعي التطبيق يعد الأسابيع عنك'),
      ],
    ),
    Week(
      titleEn: 'Week 12: the risk of miscarriage drops',
      titleAr: 'الأسبوع الثاني عشر: خطر الإجهاض ينخفض',
      steps: [
        PlanStep('Most miscarriages happen before 12 weeks; this is the point many people tell family', 'معظم حالات الإجهاض تحدث قبل الأسبوع الثاني عشر؛ وهنا يخبر كثيرون العائلة'),
        PlanStep('Nausea usually eases between 12 and 16 weeks, though not for everyone', 'الغثيان عادة يخف بين الأسبوع الثاني عشر والسادس عشر، وليس عند الجميع'),
        PlanStep('Keep taking folic acid until 12 weeks, then switch to vitamin D', 'واصلي حمض الفوليك حتى الأسبوع الثاني عشر ثم انتقلي إلى فيتامين د'),
      ],
    ),
    Week(
      titleEn: 'Week 14: the second trimester',
      titleAr: 'الأسبوع الرابع عشر: الثلث الثاني',
      steps: [
        PlanStep('Energy often returns; this is a good fortnight to start gentle daily walking', 'غالباً تعود الطاقة؛ وهذا أسبوعان جيدان لبدء المشي اليومي اللطيف'),
        PlanStep('Book your dental check: pregnancy changes gums and treatment is safe', 'احجزي فحص الأسنان: الحمل يغيّر اللثة والعلاج آمن'),
        PlanStep('Ask about the anomaly scan date, usually 18 to 21 weeks', 'اسألي عن موعد تصوير التشوهات، عادة بين الأسبوع الثامن عشر والحادي والعشرين'),
      ],
    ),
    Week(
      titleEn: 'Week 16: you may feel the first movements',
      titleAr: 'الأسبوع السادس عشر: قد تشعرين بأول حركة',
      steps: [
        PlanStep('First movements feel like fluttering and are easy to mistake for wind', 'أول الحركات تشبه الرفرفة ويسهل الخلط بينها وبين الغازات'),
        PlanStep('From now on, note the pattern of movements rather than counting to a number', 'من الآن، لاحظي نمط الحركة بدل العد إلى رقم محدد'),
        PlanStep('A midwife appointment usually happens between 16 and 18 weeks', 'موعد القابلة عادة بين الأسبوع السادس عشر والثامن عشر'),
      ],
    ),
    Week(
      titleEn: 'Week 20: the anomaly scan',
      titleAr: 'الأسبوع العشرون: تصوير التشوهات',
      steps: [
        PlanStep('The anomaly scan checks the baby\'s organs and usually confirms the sex if you want to know', 'تصوير التشوهات يفحص أعضاء الجنين ويؤكد الجنس عادة إن أردتِ معرفته'),
        PlanStep('It is a screening test, not a guarantee, and the sonographer will explain what it can miss', 'هو فحص تحرٍ لا ضمان، وسيشرح لكِ المصوّر ما قد يفوته'),
        PlanStep('Ask whether the placenta is low, and what that would mean for later scans', 'اسألي هل المشيمة منخفضة، وماذا يعني ذلك للتصوير اللاحق'),
      ],
    ),
    Week(
      titleEn: 'Week 24: the earliest a baby might survive',
      titleAr: 'الأسبوع الرابع والعشرون: أبكر وقت قد يعيش فيه الطفل',
      steps: [
        PlanStep('Babies born this early can sometimes survive with intensive care; ask what your hospital offers', 'الأطفال المولودون في هذا الوقت قد يبقون أحياناً مع رعاية مركزة؛ اسألي ماذا يوفر مستشفاك'),
        PlanStep('Your midwife will start measuring your bump and checking blood pressure and urine', 'ستبدأ القابلة بقياس البطن وفحص الضغط والبول'),
        PlanStep('Watch for swelling of hands and face, and say it out loud at the next visit', 'راقبي تورم اليدين والوجه وقوليه في الزيارة القادمة'),
      ],
    ),
    Week(
      titleEn: 'Week 28: the third trimester',
      titleAr: 'الأسبوع الثامن والعشرون: الثلث الثالث',
      steps: [
        PlanStep('Anti-D injections are offered from 28 weeks if you are RhD negative', 'تُعرض إبرة Anti-D من الأسبوع الثامن والعشرين إن كنت سالبة العامل الريصي'),
        PlanStep('Growth and blood pressure checks become more frequent from here', 'فحوصات النمو وضغط الدم تصبح أكثر تكراراً من هنا'),
        PlanStep('Sleep on your side, not your back, for the rest of the pregnancy', 'نامي على جنبك لا على ظهرك لبقية الحمل'),
      ],
    ),
    Week(
      titleEn: 'Week 32: count the pattern, not the number',
      titleAr: 'الأسبوع الثاني والثلاثون: النمط لا العدد',
      steps: [
        PlanStep('Know your baby\'s usual pattern of movements, and call the same day if it changes', 'اعرفي نمط حركة جنينك المعتاد واتصلي في اليوم نفسه إن تغيّر'),
        PlanStep('Never wait until the next day to report reduced movements, and never use a home doppler instead', 'لا تنتظري للغد للإبلاغ عن قلة الحركة، ولا تستخدمي جهاز دوبلر منزلي بدلاً من ذلك'),
        PlanStep('Heartburn and breathlessness are common now; small meals and propping the bed help', 'حرقة المعدة وضيق النفس شائعان الآن؛ الوجبات الصغيرة ورفع رأس السرير يساعدان'),
      ],
    ),
    Week(
      titleEn: 'Week 34: the birth plan conversation',
      titleAr: 'الأسبوع الرابع والثلاثون: حديث خطة الولادة',
      steps: [
        PlanStep('Write down what matters to you: pain relief, who is with you, feeding, skin to skin', 'اكتبي ما يهمك: تسكين الألم ومن يكون معك والرضاعة والتلامس الجلدي'),
        PlanStep('Ask where you would give birth if you went into labour tonight', 'اسألي أين ستلدين لو بدأ المخاض الليلة'),
        PlanStep('Pack the bag this week, not at 39 weeks', 'احزمي الحقيبة هذا الأسبوع لا في الأسبوع التاسع والثلاثين'),
      ],
    ),
    Week(
      titleEn: 'Week 36: the baby turns head down',
      titleAr: 'الأسبوع السادس والثلاثون: الجنين يتجه للأسفل',
      steps: [
        PlanStep('Most babies settle head down by 36 weeks; if not, ask about the options', 'معظم الأجنة يستقر رأسها للأسفل بحلول الأسبوع السادس والثلاثين؛ وإن لم يحدث اسألي عن الخيارات'),
        PlanStep('Your midwife will discuss position, and what happens if it stays breech', 'ستناقش القابلة الوضع وماذا يحدث إن بقي الجنين مقعدياً'),
        PlanStep('Antenatal appointments become weekly from around now', 'مواعيد ما قبل الولادة تصبح أسبوعية من الآن تقريباً'),
      ],
    ),
    Week(
      titleEn: 'Week 38: early signs of labour',
      titleAr: 'الأسبوع الثامن والثلاثون: علامات المخاض المبكرة',
      steps: [
        PlanStep('A show, backache and irregular tightenings can go on for days before labour', 'نزول الإفراز الدموي وألم الظهر والانقباضات غير المنتظمة قد تستمر أياماً قبل المخاض'),
        PlanStep('Waters breaking means call the hospital, and note the time and colour', 'نزول الماء يعني الاتصال بالمستشفى، وسجلي الوقت واللون'),
        PlanStep('Contractions that get longer, stronger and closer together are the real thing', 'الانقباضات التي تطول وتشتد وتتقارب هي المخاض الحقيقي'),
      ],
    ),
    Week(
      titleEn: 'Week 39: when to go in',
      titleAr: 'الأسبوع التاسع والثلاثون: متى تذهبين',
      steps: [
        PlanStep('Call your midwife or hospital if you think labour has started, and they will guide you', 'اتصلي بالقابلة أو المستشفى إن ظننت أن المخاض بدأ وسيرشدونك'),
        PlanStep('Go in sooner for bleeding, reduced movements, a bad headache or blurred vision', 'اذهبي أسرع عند النزيف أو قلة الحركة أو صداع شديد أو تشوش الرؤية'),
        PlanStep('Eat and rest while you can: early labour is often long', 'كلي واستريحي ما استطعت: المخاض المبكر غالباً طويل'),
      ],
    ),
    Week(
      titleEn: 'Week 40: the due date is a guess',
      titleAr: 'الأسبوع الأربعون: موعد الولادة تقدير',
      steps: [
        PlanStep('Only about one in twenty babies arrives on the due date; most come within two weeks of it', 'واحد من كل عشرين طفلاً فقط يولد في الموعد؛ ومعظمهم خلال أسبوعين منه'),
        PlanStep('You will be offered a membrane sweep, and a discussion about induction', 'سيُعرض عليك مسح الأغشية ومناقشة التحفيز'),
        PlanStep('Keep noting movements every day until the baby is here', 'واصلي ملاحظة الحركة يومياً حتى يصل الطفل'),
      ],
    ),
    // Phase two, in the same app: the twelve weeks after the birth.
    // Same plan, same log, so the record does not start again on the day the
    // baby arrives.

Week(
      titleEn: 'After the birth, week 1: rest and watch',
      titleAr: 'بعد الولادة، الأسبوع الأول: راحة ومراقبة',
      steps: [
        PlanStep('Lie down whenever the baby sleeps', 'استلقي كلما نام الطفل'),
        PlanStep('Five gentle pelvic floor squeezes, three times a day', 'خمس انقباضات لطيفة لقاع الحوض ثلاث مرات يومياً'),
        PlanStep('Log bleeding and pain once a day', 'سجلي النزيف والألم مرة يومياً'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 2: feeding rhythm',
      titleAr: 'بعد الولادة، الأسبوع الثاني: إيقاع الرضاعة',
      steps: [
        PlanStep('Count wet nappies, not minutes', 'احسبي الحفاضات المبللة لا الدقائق'),
        PlanStep('Ask one person for a specific favor', 'اطلبي من شخص واحد خدمة محددة'),
        PlanStep('Keep the wound clean and dry', 'أبقي الجرح نظيفاً وجافاً'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 3: first steps outside',
      titleAr: 'بعد الولادة، الأسبوع الثالث: أول خطوات في الخارج',
      steps: [
        PlanStep('Ten-minute walk, twice', 'مشي عشر دقائق مرتين'),
        PlanStep('Pelvic floor holds to five seconds', 'إمساك قاع الحوض إلى خمس ثوان'),
        PlanStep('Note your mood every evening', 'سجلي مزاجك كل مساء'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 4: build the base',
      titleAr: 'بعد الولادة، الأسبوع الرابع: ابني الأساس',
      steps: [
        PlanStep('Walk fifteen minutes daily', 'امشي خمس عشرة دقيقة يومياً'),
        PlanStep('Check the abdominal gap', 'افحصي فرجة عضلات البطن'),
        PlanStep('Book the six-week check', 'احجزي فحص الستة أسابيع'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 5: prepare the review',
      titleAr: 'بعد الولادة، الأسبوع الخامس: جهزي المراجعة',
      steps: [
        PlanStep('Write three questions for the doctor', 'اكتبي ثلاثة أسئلة للطبيب'),
        PlanStep('Pelvic floor holds to eight seconds', 'إمساك قاع الحوض إلى ثماني ثوان'),
        PlanStep('Read the recovery summary', 'اقرئي ملخص التعافي'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 6: the check',
      titleAr: 'بعد الولادة، الأسبوع السادس: الفحص',
      steps: [
        PlanStep('Attend the six-week review', 'احضري فحص الستة أسابيع'),
        PlanStep('Ask about a physiotherapy referral', 'اسألي عن إحالة لعلاج طبيعي'),
        PlanStep('Discuss contraception', 'ناقشي منع الحمل'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 7: add strength',
      titleAr: 'بعد الولادة، الأسبوع السابع: أضيفي قوة',
      steps: [
        PlanStep('Two short strength sessions, no crunching', 'جلستان قصيرتان للقوة بلا تمارين بطن'),
        PlanStep('Walk twenty minutes', 'امشي عشرين دقيقة'),
        PlanStep('Ten-second holds, five times', 'إمساك عشر ثوان خمس مرات'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 8: test the pelvic floor',
      titleAr: 'بعد الولادة، الأسبوع الثامن: اختبري قاع الحوض',
      steps: [
        PlanStep('Notice leaking when you cough or jump', 'لاحظي التسريب عند السعال أو القفز'),
        PlanStep('If leaking, stop running and get assessed', 'إن حدث تسريب فأوقفي الجري واطلبي تقييماً'),
        PlanStep('Keep the mood log going', 'تابعي سجل المزاج'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 9: routine, not rush',
      titleAr: 'بعد الولادة، الأسبوع التاسع: روتين لا عجلة',
      steps: [
        PlanStep('One thing for yourself this week', 'شيء واحد لنفسك هذا الأسبوع'),
        PlanStep('Plan the nights with your partner', 'خططي الليالي مع شريكك'),
        PlanStep('Sleep one four-hour block', 'نامي أربع ساعات متصلة'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 10: return to movement',
      titleAr: 'بعد الولادة، الأسبوع العاشر: عودة للحركة',
      steps: [
        PlanStep('Try a gentle run-walk if dry and steady', 'جربي جرياً ومشياً لطيفاً إن لم يكن هناك نزيف وكان قاع الحوض ثابتاً'),
        PlanStep('Stretch hips and upper back daily', 'مددي الوركين وأعلى الظهر يومياً'),
        PlanStep('Check the bleeding has stopped', 'تأكدي من توقف النزيف'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 11: the new normal',
      titleAr: 'بعد الولادة، الأسبوع الحادي عشر: الطبيعي الجديد',
      steps: [
        PlanStep('Two strength sessions a week', 'جلستان قوة في الأسبوع'),
        PlanStep('Review the whole log for patterns', 'راجعي السجل كله بحثاً عن نمط'),
        PlanStep('Plan one social contact', 'خططي لقاء اجتماعي واحد'),
      ],
    ),
    Week(
      titleEn: 'After the birth, week 12: close the program',
      titleAr: 'بعد الولادة، الأسبوع الثاني عشر: أنهِ البرنامج',
      steps: [
        PlanStep('Read the twelve-week summary', 'اقرئي ملخص الاثني عشر أسبوعاً'),
        PlanStep('Set a pelvic floor habit you keep', 'حددي عادة لقاع الحوض تستمرين عليها'),
        PlanStep('Book anything still unresolved', 'احجزي أي شيء لم يُحل بعد'),
      ],
    ),
  ],
  sections: [
    Section(
      id: 'what_to_eat',
      titleEn: 'What to eat and what to avoid',
      titleAr: 'ما تأكلينه وما تتجنبينه',
      subtitleEn: '',
      subtitleAr: '',
      items: [
        Item(
          titleEn: 'Folic acid 400 micrograms until 12 weeks',
          titleAr: 'حمض الفوليك 400 ميكروغرام حتى الأسبوع الثاني عشر',
          bodyEn: 'It lowers the risk of problems with the baby\'s spine and brain. If you did not start before pregnancy, start now; it still matters early on.',
          bodyAr: 'يقلل خطر مشاكل في عمود الطفل الفقري ودماغه. إن لم تبدئي قبل الحمل فابدئي الآن؛ فالأمر يهم في البداية.',
          source: Source('NHS: vitamins, supplements and nutrition in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/vitamins-supplements-and-nutrition/'),
        ),
        Item(
          titleEn: 'Vitamin D every day, all year',
          titleAr: 'فيتامين د كل يوم طوال السنة',
          bodyEn: 'The NHS advises 10 micrograms daily in pregnancy, for the mother\'s bones and the baby\'s.',
          bodyAr: 'تنصح هيئة الصحة البريطانية بعشرة ميكروغرامات يومياً في الحمل، لعظام الأم والطفل.',
          source: Source('NHS: vitamins, supplements and nutrition in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/vitamins-supplements-and-nutrition/'),
        ),
        Item(
          titleEn: 'The foods that are off the list',
          titleAr: 'الأطعمة الخارجة عن القائمة',
          bodyEn: 'Unpasteurised dairy, mould-ripened soft cheese, pate, raw or undercooked meat and eggs, liver, and high-mercury fish such as shark and swordfish. The full NHS list is worth reading once.',
          bodyAr: 'الألبان غير المبسترة والأجبان الطرية المعتقة والباتيه واللحم والبيض النيئ أو غير المطبوخ جيداً والكبد والأسماك عالية الزئبق مثل القرش وأبو سيف. قائمة هيئة الصحة البريطانية تستحق قراءة واحدة.',
          source: Source('NHS: foods to avoid in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/foods-to-avoid/'),
        ),
        Item(
          titleEn: 'Caffeine has a number',
          titleAr: 'الكافيين له رقم',
          bodyEn: 'The advice is no more than 200 mg a day in pregnancy, which is roughly two mugs of instant coffee. Tea, cola and chocolate count too.',
          bodyAr: 'النصيحة ألا يزيد الكافيين على 200 ملغ يومياً في الحمل، أي نحو كوبين من القهوة السريعة. والشاي والكولا والشوكولاتة تُحسب أيضاً.',
          source: Source('NHS: foods to avoid in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/foods-to-avoid/'),
        ),
      ],
    ),
    Section(
      id: 'movements',
      titleEn: 'Your baby\'s movements',
      titleAr: 'حركة جنينك',
      subtitleEn: '',
      subtitleAr: '',
      items: [
        Item(
          titleEn: 'Know the pattern, not the number',
          titleAr: 'اعرفي النمط لا العدد',
          bodyEn: 'There is no normal number of kicks. What matters is your baby\'s usual pattern, and a change in it.',
          bodyAr: 'لا يوجد عدد طبيعي للرفسات. المهم هو نمط جنينك المعتاد وتغيّره.',
          source: Source('NHS: your baby\'s movements', 'https://www.nhs.uk/pregnancy/your-baby-s-movements/'),
        ),
        Item(
          titleEn: 'Reduced movements mean call the same day',
          titleAr: 'إذا قلّت الحركة، اتصلي في اليوم نفسه',
          bodyEn: 'Never wait until the next day, and never use a home doppler to check: it can give false reassurance.',
          bodyAr: 'لا تنتظري للغد أبداً، ولا تستخدمي دوبلر منزلياً للاطمئنان: قد يعطي طمأنة كاذبة.',
          source: Source('NHS: your baby\'s movements', 'https://www.nhs.uk/pregnancy/your-baby-s-movements/'),
        ),
        Item(
          titleEn: 'Movements do not slow down at the end',
          titleAr: 'الحركة لا تقل في النهاية',
          bodyEn: 'A baby does not run out of room in a way that reduces movements. Fewer movements late in pregnancy is a reason to call, not a reason to relax.',
          bodyAr: 'الجنين لا يضيق عليه المكان بحيث تقل حركته. قلة الحركة في نهاية الحمل سبب للاتصال لا للاطمئنان.',
          source: Source('NHS: your baby\'s movements', 'https://www.nhs.uk/pregnancy/your-baby-s-movements/'),
        ),
        Item(
          titleEn: 'Note the time you felt it change',
          titleAr: 'سجلي وقت تغيّر الحركة',
          bodyEn: 'When you call, the first question is when the pattern changed. A time and a description gets you seen faster than a feeling.',
          bodyAr: 'حين تتصلين، أول سؤال هو متى تغيّر النمط. الوقت والوصف يوصلك إلى الفحص أسرع من الإحساس.',
          source: Source('NHS: your baby\'s movements', 'https://www.nhs.uk/pregnancy/your-baby-s-movements/'),
        ),
      ],
    ),
    Section(
      id: 'appointments',
      titleEn: 'Appointments and tests',
      titleAr: 'المواعيد والفحوصات',
      subtitleEn: '',
      subtitleAr: '',
      items: [
        Item(
          titleEn: 'The booking appointment, 8 to 10 weeks',
          titleAr: 'موعد الحجز، الأسبوع الثامن إلى العاشر',
          bodyEn: 'Blood tests, blood pressure, and the questions that decide your care for the next eight months. Bring your own questions written down.',
          bodyAr: 'تحاليل دم وضغط دم وأسئلة تحدد رعايتك للأشهر الثمانية القادمة. أحضري أسئلتك مكتوبة.',
          source: Source('NHS: antenatal appointments and tests', 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-appointments/'),
        ),
        Item(
          titleEn: 'The dating scan, 11 to 14 weeks',
          titleAr: 'تصوير تحديد العمر، الأسبوع الحادي عشر إلى الرابع عشر',
          bodyEn: 'It gives the due date and can include the nuchal measurement for Down\'s, Edwards\' and Patau\'s syndromes.',
          bodyAr: 'يحدد موعد الولادة وقد يشمل قياس سمك الرقبة لمتلازمات داون وإدواردز وباتاو.',
          source: Source('NHS: antenatal appointments and tests', 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-appointments/'),
        ),
        Item(
          titleEn: 'The anomaly scan, 18 to 21 weeks',
          titleAr: 'تصوير التشوهات، الأسبوع الثامن عشر إلى الحادي والعشرين',
          bodyEn: 'A detailed check of the baby\'s organs. It finds most, not all, problems, and the sonographer should say what it cannot see.',
          bodyAr: 'فحص مفصل لأعضاء الجنين. يكتشف معظم المشاكل لا كلها، وعلى المصوّر أن يوضح ما لا يمكن رؤيته.',
          source: Source('NHS: antenatal appointments and tests', 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-appointments/'),
        ),
        Item(
          titleEn: 'Growth checks from 24 weeks',
          titleAr: 'فحوصات النمو من الأسبوع الرابع والعشرين',
          bodyEn: 'Fundal height, blood pressure and urine at each visit. A measurement that drops is a reason for a scan, not a diagnosis.',
          bodyAr: 'قياس ارتفاع الرحم والضغط والبول في كل زيارة. القياس المتراجع سبب لتصوير لا تشخيص.',
          source: Source('NHS: antenatal appointments and tests', 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-appointments/'),
        ),
      ],
    ),
    Section(
      id: 'warning_signs',
      titleEn: 'Signs that mean call today',
      titleAr: 'علامات تعني اتصلي اليوم',
      subtitleEn: '',
      subtitleAr: '',
      items: [
        Item(
          titleEn: 'Bleeding from the vagina',
          titleAr: 'نزيف من المهبل',
          bodyEn: 'Any bleeding in pregnancy is worth a call the same day, whatever the amount and whatever the week.',
          bodyAr: 'أي نزيف في الحمل يستحق اتصالاً في اليوم نفسه، أياً كانت الكمية وأياً كان الأسبوع.',
          source: Source('NHS: pregnancy', 'https://www.nhs.uk/pregnancy/'),
        ),
        Item(
          titleEn: 'A severe headache, flashing lights or swelling',
          titleAr: 'صداع شديد أو أضواء وامضة أو تورم',
          bodyEn: 'These can be signs of pre-eclampsia, which needs blood pressure and urine checked the same day.',
          bodyAr: 'قد تكون علامات تسمم الحمل، ويحتاج فحص ضغط الدم والبول في اليوم نفسه.',
          source: Source('NHS: pre-eclampsia', 'https://www.nhs.uk/conditions/pre-eclampsia/'),
        ),
        Item(
          titleEn: 'Pain under the ribs, vomiting, or sudden swelling of hands and face',
          titleAr: 'ألم تحت الأضلاع أو قيء أو تورم مفاجئ في اليدين والوجه',
          bodyEn: 'NICE lists these among the symptoms that need urgent assessment for pre-eclampsia, not a wait-and-see.',
          bodyAr: 'يذكر دليل NICE هذه الأعراض ضمن ما يحتاج تقييماً عاجلاً لتسمم الحمل، لا الانتظار.',
          source: Source('NICE NG133: hypertension in pregnancy', 'https://www.nice.org.uk/guidance/ng133'),
        ),
        Item(
          titleEn: 'A fever, or fluid that keeps leaking',
          titleAr: 'حرارة مرتفعة أو سائل يتسرب باستمرار',
          bodyEn: 'Fever and suspected leaking waters both need a call to the maternity unit, day or night.',
          bodyAr: 'الحرارة والاشتباه بنزول الماء يحتاجان اتصالاً بوحدة الولادة ليلاً أو نهاراً.',
          source: Source('NHS: signs that labour has begun', 'https://www.nhs.uk/pregnancy/labour-and-birth/signs-of-labour/signs-that-labour-has-begun/'),
        ),
      ],
    ),
    Section(
      id: 'labour',
      titleEn: 'Labour, and what happens',
      titleAr: 'المخاض وما يحدث',
      subtitleEn: '',
      subtitleAr: '',
      items: [
        Item(
          titleEn: 'The three signs labour has begun',
          titleAr: 'ثلاث علامات على بدء المخاض',
          bodyEn: 'Contractions that get longer, stronger and closer together; waters breaking; or a show. Any one of them is a reason to call.',
          bodyAr: 'انقباضات تطول وتشتد وتتقارب، أو نزول الماء، أو نزول الإفراز الدموي. أي واحد منها سبب للاتصال.',
          source: Source('NHS: signs that labour has begun', 'https://www.nhs.uk/pregnancy/labour-and-birth/signs-of-labour/signs-that-labour-has-begun/'),
        ),
        Item(
          titleEn: 'The first stage is usually the longest',
          titleAr: 'المرحلة الأولى عادة الأطول',
          bodyEn: 'For a first baby, established labour averages around eight hours, and early labour can take much longer. Eat and rest early.',
          bodyAr: 'في الطفل الأول، يستغرق المخاض المستقر نحو ثماني ساعات في المتوسط، وقد يستغرق المخاض المبكر أطول بكثير. كلي واستريحي مبكراً.',
          source: Source('NHS: the stages of labour and birth', 'https://www.nhs.uk/pregnancy/labour-and-birth/what-happens/the-stages-of-labour-and-birth/'),
        ),
        Item(
          titleEn: 'Ask for pain relief before you need it badly',
          titleAr: 'اطلبي تسكين الألم قبل أن تحتاجيه بشدة',
          bodyEn: 'Options range from breathing and movement to gas and air, opioids and an epidural. Knowing them in advance makes the choice possible in the moment.',
          bodyAr: 'الخيارات تتراوح من التنفس والحركة إلى الغاز والمسكنات الأفيونية والإيبيدورال. معرفتها مسبقاً تجعل الاختيار ممكناً في اللحظة.',
          source: Source('NHS: the stages of labour and birth', 'https://www.nhs.uk/pregnancy/labour-and-birth/what-happens/the-stages-of-labour-and-birth/'),
        ),
        Item(
          titleEn: 'The third stage: the placenta',
          titleAr: 'المرحلة الثالثة: المشيمة',
          bodyEn: 'You will be offered an injection to speed the delivery of the placenta, or expectant management. Both are reasonable; ask which is offered to you and why.',
          bodyAr: 'سيُعرض عليك حقن لتسريع نزول المشيمة أو انتظار طبيعي. كلاهما معقول؛ اسألي أيهما يُعرض عليك ولماذا.',
          source: Source('NHS: the stages of labour and birth', 'https://www.nhs.uk/pregnancy/labour-and-birth/what-happens/the-stages-of-labour-and-birth/'),
        ),
      ],
    ),
    Section(
      id: 'after',
      titleEn: 'The twelve weeks after the birth',
      titleAr: 'الاثنا عشر أسبوعاً بعد الولادة',
      subtitleEn: '',
      subtitleAr: '',
      items: [
        Item(
          titleEn: 'Bleeding after birth is expected, and it changes',
          titleAr: 'النزيف بعد الولادة متوقع ويتغير',
          bodyEn: 'It is heavy and red at first, then browns and lightens over weeks. Soaking a pad an hour, or clots the size of a plum, means call.',
          bodyAr: 'يكون غزيراً وأحمر في البداية ثم يميل للبني ويخف عبر أسابيع. تشبيع فوطة كل ساعة أو خثرات بحجم البرقوق تعني اتصلي.',
          source: Source('NHS: your body after the birth', 'https://www.nhs.uk/pregnancy/labour-and-birth/after-the-birth/your-body/'),
        ),
        Item(
          titleEn: 'The pelvic floor work starts early',
          titleAr: 'تمارين قاع الحوض تبدأ مبكراً',
          bodyEn: 'NICE recommends supervised pelvic floor muscle training as the first-line treatment for urinary incontinence after birth.',
          bodyAr: 'يوصي دليل NICE بتمارين قاع الحوض بإشراف كعلاج أول لسلس البول بعد الولادة.',
          source: Source('NICE NG123: pelvic floor muscle training', 'https://www.nice.org.uk/guidance/ng123'),
        ),
        Item(
          titleEn: 'Mood: the two week line',
          titleAr: 'المزاج: خط الأسبوعين',
          bodyEn: 'Baby blues settle within about two weeks. Low mood that lasts longer, or that stops you coping, is postnatal depression and is treatable.',
          bodyAr: 'اكتئاب النفاس الخفيف يهدأ خلال نحو أسبوعين. المزاج المنخفض الذي يستمر أطول أو يمنعك من التدبير هو اكتئاب ما بعد الولادة وقابل للعلاج.',
          source: Source('NHS: postnatal depression', 'https://www.nhs.uk/mental-health/conditions/post-natal-depression/'),
        ),
        Item(
          titleEn: 'Feeding: fed is the goal',
          titleAr: 'الرضاعة: الهدف أن يُغذّى الطفل',
          bodyEn: 'Breast and bottle are both supported by the NHS, and mixed feeding is common. Ask for help with either without justifying it.',
          bodyAr: 'الثدي والزجاجة مدعومان من هيئة الصحة البريطانية، والرضاعة المختلطة شائعة. اطلبي المساعدة في أي منهما دون تبرير.',
          source: Source('NHS: breastfeeding and bottle feeding', 'https://www.nhs.uk/conditions/baby/breastfeeding-and-bottle-feeding/'),
        ),
      ],
    ),
    Section(
      id: 'everyday',
      titleEn: 'Sleep, travel, work and movement',
      titleAr: 'النوم والسفر والعمل والحركة',
      subtitleEn: '',
      subtitleAr: '',
      items: [
        Item(
          titleEn: 'Go to sleep on your side from 28 weeks',
          titleAr: 'نامي على جنبك من الأسبوع الثامن والعشرين',
          bodyEn: 'The NHS advises going to sleep on your side from 28 weeks of pregnancy. If you wake on your back, simply turn onto your side; it is going to sleep on your back that the advice is about, not every turn in the night.',
          bodyAr: 'تنصح هيئة الصحة البريطانية بالنوم على الجنب من الأسبوع الثامن والعشرين من الحمل. وإن استيقظت على ظهرك فاستديري إلى جنبك ببساطة؛ النصيحة عن النوم على الظهر لا عن كل استدارة في الليل.',
          source: Source('NHS: keeping well in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/'),
        ),
        Item(
          titleEn: 'Ask the airline and your midwife before you book',
          titleAr: 'اسألي شركة الطيران والقابلة قبل الحجز',
          bodyEn: 'Airlines set their own limit on how many weeks pregnant you can fly, and it differs by airline and by whether the pregnancy is single or multiple. Check both, in writing, before you pay for a ticket.',
          bodyAr: 'تضع شركات الطيران حدودها الخاصة لأسبوع الحمل المسموح به للسفر، وتختلف بحسب الشركة وبحسب كون الحمل فردياً أو متعدداً. تحققي من الاثنين كتابةً قبل دفع ثمن التذكرة.',
          source: Source('NHS: keeping well in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/'),
        ),
        Item(
          titleEn: 'Tell your employer early enough for a risk assessment',
          titleAr: 'أبلغي جهة عملك مبكراً بما يكفي لتقييم المخاطر',
          bodyEn: 'Employers have to assess workplace risks for a pregnant employee once they know. Telling them at the point where the job becomes hard, rather than at the point you leave, is what makes the adjustment possible.',
          bodyAr: 'على جهة العمل تقييم مخاطر مكان العمل للموظفة الحامل بعد أن تعلم بحملها. والإبلاغ عند صيرورة العمل صعباً، لا عند موعد الإجازة، هو ما يجعل التعديل ممكناً.',
          source: Source('NHS: keeping well in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/'),
        ),
        Item(
          titleEn: 'Keep moving at the level you can talk through',
          titleAr: 'واصلي الحركة بمستوى تستطيعين الكلام أثناءه',
          bodyEn: 'The NHS advice is to keep up the exercise you already did, not to start a new hard programme. The practical test is being able to hold a conversation while you move; if you cannot, ease off.',
          bodyAr: 'نصيحة هيئة الصحة البريطانية أن تواصلي التمرين الذي كنت تفعلينه، لا أن تبدئي برنامجاً شاقاً جديداً. الاختبار العملي هو قدرتك على الكلام أثناء الحركة؛ فإن لم تقدري فخففي.',
          source: Source('NHS: exercise in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/exercise/'),
        ),
      ],
    ),
  ],
  logFields: [
    LogField(
      key: 'weight',
      labelEn: 'Weight (kg)',
      labelAr: 'الوزن (كغم)',
      kind: FieldKind.number,
      min: 30,
      max: 200,
    ),
    LogField(
      key: 'bp',
      labelEn: 'Blood pressure, systolic',
      labelAr: 'ضغط الدم، الانقباضي',
      kind: FieldKind.number,
      min: 70,
      max: 200,
    ),
    // A blood pressure is two numbers. Systolic alone is half a reading, and
    // diastolic is the half pre-eclampsia is watched through. The systolic keeps
    // the key 'bp' so entries saved before this change still read: they show a
    // dash where the diastolic would be, which is the truth about them.
    LogField(
      key: 'bp_dia',
      labelEn: 'Blood pressure, diastolic',
      labelAr: 'ضغط الدم، الانبساطي',
      kind: FieldKind.number,
      min: 40,
      max: 140,
    ),
    LogField(
      key: 'symptoms',
      labelEn: 'How you felt today',
      labelAr: 'كيف شعرت اليوم',
      kind: FieldKind.scale,
      min: 0,
      max: 10,
    ),
    LogField(
      key: 'movements',
      labelEn: 'Movements compared with usual',
      labelAr: 'الحركة مقارنة بالمعتاد',
      kind: FieldKind.choice,
      choices: [
        Choice('usual', 'Usual', 'كالمعتاد'),
        Choice('less', 'Less than usual', 'أقل من المعتاد'),
        Choice('more', 'More than usual', 'أكثر من المعتاد'),
      ],
    ),
    LogField(
      key: 'sleep',
      labelEn: 'Sleep',
      labelAr: 'النوم',
      kind: FieldKind.scale,
      min: 0,
      max: 10,
    ),
    LogField(
      key: 'mood',
      labelEn: 'Mood',
      labelAr: 'المزاج',
      kind: FieldKind.scale,
      min: 0,
      max: 10,
    ),
    LogField(
      key: 'note',
      labelEn: 'Anything you want to remember',
      labelAr: 'أي شيء تريدين تذكره',
      kind: FieldKind.text,
    ),
  ],
  redFlags: [
    Item(
      titleEn: 'Bleeding from the vagina',
      titleAr: 'نزيف من المهبل',
      bodyEn: 'Call your midwife or maternity unit today, whatever the amount.',
      bodyAr: 'اتصلي بالقابلة أو وحدة الولادة اليوم، أياً كانت الكمية.',
    ),
    Item(
      titleEn: 'Your baby is moving less than usual',
      titleAr: 'حركة الجنين أقل من المعتاد',
      bodyEn: 'Call the maternity unit the same day. Do not wait for the next appointment and do not use a home doppler.',
      bodyAr: 'اتصلي بوحدة الولادة في اليوم نفسه. لا تنتظري الموعد القادم ولا تستخدمي دوبلر منزلياً.',
    ),
    Item(
      titleEn: 'A severe headache, flashing lights or sudden swelling',
      titleAr: 'صداع شديد أو أضواء وامضة أو تورم مفاجئ',
      bodyEn: 'These can be pre-eclampsia. Blood pressure and urine need checking the same day.',
      bodyAr: 'قد تكون تسمم حمل. يحتاج ضغط الدم والبول فحصاً في اليوم نفسه.',
    ),
    Item(
      titleEn: 'Waters breaking, or a fever',
      titleAr: 'نزول الماء أو حرارة مرتفعة',
      bodyEn: 'Call the maternity unit straight away, day or night, and note the time.',
      bodyAr: 'اتصلي بوحدة الولادة فوراً ليلاً أو نهاراً وسجلي الوقت.',
    ),
    Item(
      titleEn: 'Severe abdominal pain',
      titleAr: 'ألم شديد في البطن',
      bodyEn: 'Severe or one-sided pain needs urgent assessment, not a wait-and-see.',
      bodyAr: 'الألم الشديد أو في جهة واحدة يحتاج تقييماً عاجلاً لا انتظاراً.',
    ),
  ],
  sources: [
    Source('NHS: pregnancy', 'https://www.nhs.uk/pregnancy/'),
    Source('NHS: pregnancy week by week', 'https://www.nhs.uk/pregnancy/week-by-week/'),
    Source('NHS: your baby\'s movements', 'https://www.nhs.uk/pregnancy/your-baby-s-movements/'),
    Source('NHS: antenatal appointments and tests', 'https://www.nhs.uk/pregnancy/your-pregnancy-care/your-antenatal-appointments/'),
    Source('NHS: foods to avoid in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/foods-to-avoid/'),
    Source('NHS: vitamins, supplements and nutrition in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/vitamins-supplements-and-nutrition/'),
    Source('NHS: signs that labour has begun', 'https://www.nhs.uk/pregnancy/labour-and-birth/signs-of-labour/signs-that-labour-has-begun/'),
    Source('NHS: the stages of labour and birth', 'https://www.nhs.uk/pregnancy/labour-and-birth/what-happens/the-stages-of-labour-and-birth/'),
    Source('NHS: pre-eclampsia', 'https://www.nhs.uk/conditions/pre-eclampsia/'),
    Source('NICE NG133: hypertension in pregnancy', 'https://www.nice.org.uk/guidance/ng133'),
    Source('NHS: mental health in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/mental-health/'),
    Source('NHS: exercise in pregnancy', 'https://www.nhs.uk/pregnancy/keeping-well/exercise/'),
    Source('NHS: your body after the birth', 'https://www.nhs.uk/pregnancy/labour-and-birth/after-the-birth/your-body/'),
    Source('NHS: breastfeeding and bottle feeding', 'https://www.nhs.uk/conditions/baby/breastfeeding-and-bottle-feeding/'),
    Source('NICE NG123: pelvic floor muscle training', 'https://www.nice.org.uk/guidance/ng123'),
    Source('NHS: postnatal depression', 'https://www.nhs.uk/mental-health/conditions/post-natal-depression/'),
  ],
  disclaimerEn: 'This app is a record and a reminder, not a medical device. It does not diagnose, and it cannot tell you whether you or your baby are well. Always follow the advice of your midwife, GP or maternity unit, and call them the same day when something changes.',
  disclaimerAr: 'هذا التطبيق سجل وتذكير، وليس جهازاً طبياً. لا يشخّص ولا يستطيع أن يخبرك هل أنت أو جنينك بخير. اتبعي دائماً نصيحة القابلة أو الطبيبة أو وحدة الولادة، واتصلي بهم في اليوم نفسه عند أي تغيّر.',
);
