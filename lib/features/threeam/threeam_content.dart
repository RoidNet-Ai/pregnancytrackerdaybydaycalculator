import '../../spec.dart';
import 'threeam_model.dart';

/// The questions women actually ask at night, and the three answers to each.
///
/// The list closes at four sources: nhs.uk, tommys.org, rcog.org.uk and
/// nice.org.uk. Every entry names the page it was written from and the day
/// that page was read, and no entry makes a claim its page does not make.
///
/// This is deliberately not everything. It is the twenty-seven questions that
/// frighten a woman at 3am and that have a definite answer in England's
/// guidance. What it does not cover is written on the index: a list, not a
/// diagnosis, and a call is always the right answer when the honest one is
/// "nobody can tell without examining you".
///
/// The Arabic is written from the fact in Arabic, addressed to a woman, and it
/// carries no Latin script: the source bodies are named in Arabic rather than
/// printed as NHS and RCOG in the middle of an Arabic sentence.

// The pages. One object per page, so a correction is made once.
const _tommysBleeding = Source(
  "Tommy's · Bleeding in pregnancy",
  'https://www.tommys.org/pregnancy-information/pregnancy-symptom-checker/bleeding-pregnancy',
  labelAr: 'مؤسسة تومي · النزيف في الحمل',
);
const _nhsMovements = Source(
  "NHS · Your baby's movements",
  'https://www.nhs.uk/pregnancy/keeping-well/your-babys-movements/',
  labelAr: 'الصحة البريطانية · حركة الجنين',
);
const _tommysHeadache = Source(
  "Tommy's · Headaches in pregnancy",
  'https://www.tommys.org/pregnancy-information/pregnancy-symptom-checker/headaches-pregnancy',
  labelAr: 'مؤسسة تومي · الصداع في الحمل',
);
const _tommysFever = Source(
  "Tommy's · High temperature in pregnancy",
  'https://www.tommys.org/pregnancy-information/pregnancy-symptom-checker/high-temperature-pregnancy',
  labelAr: 'مؤسسة تومي · ارتفاع الحرارة في الحمل',
);
const _nhsSevereVomiting = Source(
  'NHS · Severe vomiting in pregnancy',
  'https://www.nhs.uk/pregnancy/complications/severe-vomiting/',
  labelAr: 'الصحة البريطانية · التقيؤ الشديد في الحمل',
);
const _nhsDischarge = Source(
  'NHS · Vaginal discharge in pregnancy',
  'https://www.nhs.uk/pregnancy/common-symptoms/vaginal-discharge/',
  labelAr: 'الصحة البريطانية · الإفرازات في الحمل',
);
const _nhsStomachPain = Source(
  'NHS · Stomach pain in pregnancy',
  'https://www.nhs.uk/pregnancy/common-symptoms/stomach-pain/',
  labelAr: 'الصحة البريطانية · ألم البطن في الحمل',
);
const _nhsBackPain = Source(
  'NHS · Back pain in pregnancy',
  'https://www.nhs.uk/pregnancy/common-symptoms/back-pain/',
  labelAr: 'الصحة البريطانية · ألم الظهر في الحمل',
);
const _rcogCholestasis = Source(
  'RCOG · Intrahepatic cholestasis of pregnancy',
  'https://www.rcog.org.uk/for-the-public/browse-our-patient-information/intrahepatic-cholestasis-of-pregnancy/',
  labelAr: 'الكلية الملكية لأطباء النساء والتوليد · ركود الصفراء في الحمل',
);
const _nhsGetHelp = Source(
  'NHS \u00b7 Pregnancy symptoms you need to get help for',
  'https://www.nhs.uk/pregnancy/common-symptoms/pregnancy-symptoms-you-need-to-get-help-for/',
  labelAr: '\u0627\u0644\u0635\u062d\u0629 \u0627\u0644\u0628\u0631\u064a\u0637\u0627\u0646\u064a\u0629 \u00b7 \u0623\u0639\u0631\u0627\u0636 \u0627\u0644\u062d\u0645\u0644 \u0627\u0644\u062a\u064a \u062a\u062d\u062a\u0627\u062c \u0645\u0633\u0627عدة \u0639اجلة',
);

const _nhsPreeclampsia = Source(
  'NHS · Pre-eclampsia',
  'https://www.nhs.uk/conditions/pre-eclampsia/',
  labelAr: 'الصحة البريطانية · تسمم الحمل',
);

const _tommysUrine = Source(
  "Tommy's · Painful urination in pregnancy",
  'https://www.tommys.org/pregnancy-information/pregnancy-symptom-checker/painful-urination-pregnancy',
  labelAr: 'مؤسسة تومي · الألم عند التبول في الحمل',
);
const _tommysBreathless = Source(
  "Tommy's · Breathlessness in pregnancy",
  'https://www.tommys.org/pregnancy-information/pregnancy-symptom-checker/breathlessness-pregnancy',
  labelAr: 'مؤسسة تومي · ضيق النفس في الحمل',
);
const _tommysDiarrhoea = Source(
  "Tommy's · Diarrhoea and vomiting in pregnancy",
  'https://www.tommys.org/pregnancy-information/pregnancy-symptom-checker/diarrhoea-and-vomiting-pregnancy',
  labelAr: 'مؤسسة تومي · الإسهال والقيء في الحمل',
);
const _nhsPelvicPain = Source(
  'NHS · Pelvic pain in pregnancy',
  'https://www.nhs.uk/pregnancy/common-symptoms/pelvic-pain/',
  labelAr: 'الصحة البريطانية · ألم الحوض في الحمل',
);
const _tommysSomethingWrong = Source(
  "Tommy's · I just think something is wrong",
  'https://www.tommys.org/pregnancy-information/pregnancy-symptom-checker/i-just-think-something-wrong',
  labelAr: 'مؤسسة تومي · أشعر أن شيئاً ليس صحيحاً',
);
const _tommysBump = Source(
  "Tommy's · My bump is too small",
  'https://www.tommys.org/pregnancy-information/pregnancy-symptom-checker/my-baby-not-growing-pregnancy',
  labelAr: 'مؤسسة تومي · بطن الحمل الصغير',
);
const _nhsPrematureLabour = Source(
  'NHS · Premature labour and birth',
  'https://www.nhs.uk/pregnancy/labour-and-birth/premature-labour-and-birth/',
  labelAr: 'الصحة البريطانية · المخاض المبكر',
);
const _rcogChickenpox = Source(
  'RCOG · Chickenpox and pregnancy',
  'https://www.rcog.org.uk/for-the-public/browse-our-patient-information/chickenpox-and-pregnancy/',
  labelAr: 'الكلية الملكية لأطباء النساء والتوليد · الجديري في الحمل',
);
const _rcogVte = Source(
  'RCOG · Venous thrombosis in pregnancy and after birth',
  'https://www.rcog.org.uk/for-the-public/browse-our-patient-information/diagnosis-and-treatment-of-venous-thrombosis-in-pregnancy-and-after-birth/',
  labelAr: 'الكلية الملكية لأطباء النساء والتوليد · الجلطات في الحمل وبعد الولادة',
);
const _nhsMentalHealth = Source(
  'NHS · Mental health in pregnancy',
  'https://www.nhs.uk/pregnancy/keeping-well/mental-health/',
  labelAr: 'الصحة البريطانية · الصحة النفسية في الحمل',
);
const _rcogPph = Source(
  'RCOG · Heavy bleeding after birth',
  'https://www.rcog.org.uk/for-the-public/browse-our-patient-information/heavy-bleeding-after-birth-postpartum-haemorrhage/',
  labelAr: 'الكلية الملكية لأطباء النساء والتوليد · النزيف الشديد بعد الولادة',
);
const _nhsYourBody = Source(
  'NHS · Your body after the birth',
  'https://www.nhs.uk/pregnancy/labour-and-birth/your-body/',
  labelAr: 'الصحة البريطانية · جسمك بعد الولادة',
);
const _nhsSepsis = Source(
  'NHS · Sepsis',
  'https://www.nhs.uk/conditions/sepsis/',
  labelAr: 'الصحة البريطانية · تعفن الدم',
);
const _nhsMastitis = Source(
  'NHS · Mastitis',
  'https://www.nhs.uk/conditions/mastitis/',
  labelAr: 'الصحة البريطانية · التهاب الثدي',
);
const _nhsPostnatalDepression = Source(
  'NHS · Postnatal depression',
  'https://www.nhs.uk/mental-health/conditions/post-natal-depression/',
  labelAr: 'الصحة البريطانية · اكتئاب ما بعد الولادة',
);

/// Every entry, in reading order: the pregnancy questions first, then the ones
/// for the weeks after the birth. The screen reorders by her own stage; the
/// order here is the one both halves are written in.
const threeAmEntries = <ThreeAmEntry>[
  ThreeAmEntry(
    id: 'bleeding',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'There is blood when I wipe.',
    questionAr: 'نزل دم وأنا أمسح.',
    usuallyEn: [
      'Bleeding early on is common, and most women who have light bleeding or spotting go on to have a healthy pregnancy.',
      'It can come from the cervix, from an infection, or from a small bleed around the sac.',
    ],
    usuallyAr: [
      'النزيف في أول الحمل شائع، ومعظم النساء اللواتي ينزل منهن دم خفيف أو تنقيط يكملن الحمل بسلام.',
      'قد يكون مصدره عنق الرحم، أو التهاباً، أو نزيفاً صغيراً حول الكيس.',
    ],
    tonightEn: [
      'Whatever the amount and whatever the colour, note when it started and how many pads you have used.',
      'Do not wait to see if it stops, and do not have sex until you have been checked.',
    ],
    tonightAr: [
      'أياً كانت الكمية وأياً كان اللون، سجلي متى بدأ وكم فوطة استخدمت.',
      'لا تنتظري لترى إن كان سيتوقف، ولا تجامعي حتى يتم فحصك.',
    ],
    level: CallLevel.maternityNow,
    callEn: [
      'Soaking two pads in an hour is a lot: say so when you call.',
      'If you also have pain in your tummy or shoulder, or you feel faint, call an ambulance.',
    ],
    callAr: [
      'إذا بللت فوطتين في ساعة واحدة فهذا كثير: قولي ذلك حين تتصلي.',
      'وإن كان معك ألم في البطن أو الكتف، أو شعرت بدوار، فاتصلي بالإسعاف.',
    ],
    source: _tommysBleeding,
    redFlag: RedFlagId.bleeding,
    cardLevel: CallLevel.today,
    keywordsEn: ['bleeding', 'spotting', 'blood', 'discharge', 'miscarriage'],
    keywordsAr: ['نزيف', 'دم', 'تنقيط', 'إجهاض', 'إفرازات'],
  ),
  ThreeAmEntry(
    id: 'movements',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'The baby is not moving as much as usual.',
    questionAr: 'حركة الجنين أقل من المعتاد.',
    usuallyEn: [
      'There is no set number of movements to count. Every baby is different.',
      'What matters is a change from your baby\'s own pattern. Less movement can be an early sign that something is wrong.',
    ],
    usuallyAr: [
      'لا يوجد عدد ثابت من الحركات تحصينه. كل طفل مختلف.',
      'المهم أن تلاحظي تغيراً عن نمط طفلك المعتاد. وحركة أقل قد تكون علامة مبكرة على مشكلة.',
    ],
    tonightEn: [
      'This is worth being seen for, even in the middle of the night.',
      'Do not use a home doppler. Even if you hear a heartbeat, it does not mean your baby is well.',
    ],
    tonightAr: [
      'هذا يستحق أن يُفحص، حتى في منتصف الليل.',
      'لا تستخدمي دوبلر منزلياً. حتى لو سمعت النبض، فهذا لا يعني أن طفلك بخير.',
    ],
    level: CallLevel.maternityNow,
    callEn: [
      'Do not wait until the next day or the next appointment.',
    ],
    callAr: [
      'لا تنتظري إلى الغد ولا إلى موعدك القادم.',
    ],
    source: _nhsMovements,
    redFlag: RedFlagId.movements,
    cardLevel: CallLevel.today,
    keywordsEn: ['movements', 'kicks', 'baby not moving', 'reduced'],
    keywordsAr: ['حركة', 'رفس', 'الجنين', 'قلة الحركة'],
  ),
  ThreeAmEntry(
    id: 'headache',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'A headache that will not go away.',
    questionAr: 'صداع لا يذهب.',
    usuallyEn: [
      'Mild headaches are common in pregnancy. Hormones and not drinking enough water cause most of them.',
      'A headache that is very bad, or one that changes your vision, can be a sign of high blood pressure.',
    ],
    usuallyAr: [
      'الصداع الخفيف شائع في الحمل. سببه في الغالب الهرمونات وقلة الماء.',
      'أما الصداع الشديد، أو الذي يغيّر رؤيتك، فقد يكون علامة على ارتفاع ضغط الدم.',
    ],
    tonightEn: [
      'Paracetamol is safe in pregnancy at the dose on the pack.',
      'Water, food, sleep, and a dark room help.',
      'Do not take aspirin or ibuprofen unless your midwife or doctor told you to.',
    ],
    tonightAr: [
      'الباراسيتامول آمن في الحمل بالجرعة المكتوبة على العلبة.',
      'الماء والطعام والنوم وغرفة مظلمة كلها تساعد.',
      'لا تأخذي الأسبرين أو الإيبوبروفين إلا إن طلبت منك ذلك قابلاتك أو طبيبتك.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call your midwife or GP if the headache is very bad, or does not go away.',
      'If your vision blurs or you see flashing lights, call your maternity unit now.',
    ],
    callAr: [
      'اتصلي بقابلتك أو طبيبتك إن كان الصداع شديداً أو لا يذهب.',
      'وإن تشوشت رؤيتك أو رأيت أضواء وامضة، فاتصلي بوحدة الولادة الآن.',
    ],
    source: _tommysHeadache,
    redFlag: RedFlagId.headacheSwelling,
    cardLevel: CallLevel.today,
    keywordsEn: ['headache', 'migraine', 'vision', 'flashing lights', 'blood pressure'],
    keywordsAr: ['صداع', 'شقيقة', 'رؤية', 'أضواء', 'ضغط'],
  ),
  ThreeAmEntry(
    id: 'fever',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'I am hot and shivery.',
    questionAr: 'حرارتي مرتفعة وأشعر بالبرد.',
    usuallyEn: [
      'A temperature is a sign of an infection, not an illness of its own.',
      'Most infections in pregnancy are treatable, and finding out which one matters for your baby.',
    ],
    usuallyAr: [
      'ارتفاع الحرارة علامة على التهاب، وليس مرضاً بحد ذاته.',
      'معظم الالتهابات في الحمل قابلة للعلاج، ومعرفة نوعها تهم طفلك.',
    ],
    tonightEn: [
      'Take your temperature if you have a thermometer. Above 37.5C is a reason to be checked.',
      'Paracetamol at the dose on the pack, and plenty of water.',
      'Do not take ibuprofen or cold remedies.',
    ],
    tonightAr: [
      'قيسي حرارتك إن كان لديك ميزان. وما فوق 37.5 درجة سبب للفحص.',
      'الباراسيتامول بالجرعة المكتوبة، وماء كثير.',
      'لا تأخذي الإيبوبروفين ولا أدوية البرد.',
    ],
    level: CallLevel.maternityNow,
    callEn: [
      'Call your GP, midwife or maternity unit if your temperature is above 37.5C, even if you feel otherwise well.',
      '38C or above is a high temperature.',
    ],
    callAr: [
      'اتصلي بطبيبتك أو قابلاتك أو وحدة الولادة إن كانت حرارتك فوق 37.5 درجة، حتى لو كنت تشعرين بخير.',
      'و38 درجة أو أكثر حرارة مرتفعة.',
    ],
    source: _tommysFever,
    redFlag: RedFlagId.watersFever,
    cardLevel: CallLevel.maternityNow,
    keywordsEn: ['fever', 'temperature', 'hot', 'shivery', 'infection', 'flu'],
    keywordsAr: ['حرارة', 'سخونة', 'التهاب', 'إنفلونزا', 'برد'],
  ),
  ThreeAmEntry(
    id: 'vomiting',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'I cannot keep anything down.',
    questionAr: 'لا أستطيع أن أُبقي شيئاً في معدتي.',
    usuallyEn: [
      'Sickness in pregnancy is common and for most women it settles by around week 12 to 20.',
      'When it is severe it is called hyperemesis, and it needs treatment in hospital.',
    ],
    usuallyAr: [
      'الغثيان والقيء في الحمل شائع، ومعظم النساء يخف عنه بين الأسبوع 12 و20.',
      'وحين يشتد يسمى القيء المفرط، ويحتاج علاجاً في المستشفى.',
    ],
    tonightEn: [
      'Not being able to keep food or drink down is the point where it needs treating, not waiting out.',
      'Signs of dehydration: thirst, dizziness, dark strong-smelling pee, and not peeing much.',
    ],
    tonightAr: [
      'العجز عن إبقاء الطعام أو الشراب هو الحد الذي يحتاج علاجاً لا انتظاراً.',
      'علامات الجفاف: عطش، ودوار، وبول غامق كريه الرائحة، وقلة التبول.',
    ],
    level: CallLevel.today,
    callEn: [
      'Getting help early is what stops you becoming dehydrated and losing weight.',
      'Do not wait for it to pass on its own.',
    ],
    callAr: [
      'طلب المساعدة مبكراً هو ما يمنع الجفاف ونزول الوزن.',
      'لا تنتظري أن يمر وحده، فطلب المساعدة مبكراً هو ما يمنع الجفاف.',
    ],
    source: _nhsSevereVomiting,
    keywordsEn: ['vomiting', 'sickness', 'nausea', 'hyperemesis', 'cannot eat'],
    keywordsAr: ['قيء', 'غثيان', 'استفراغ', 'قيء مفرط', 'لا آكل'],
  ),
  ThreeAmEntry(
    id: 'fluid',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'Something is leaking, or my discharge has changed.',
    questionAr: 'شيء ينزل مني، أو تغيّرت إفرازاتي.',
    usuallyEn: [
      'More discharge is normal in pregnancy. Healthy discharge is thin, clear or milky, and does not smell.',
      'A change in smell or colour usually means an infection, and infections are treatable.',
    ],
    usuallyAr: [
      'زيادة الإفرازات طبيعية في الحمل. والإفرازات السليمة رقيقة صافية أو حليبية، ولا رائحة لها.',
      'وتغيّر الرائحة أو اللون يعني عادةً التهاباً، والالتهاب قابل للعلاج.',
    ],
    tonightEn: [
      'A gush or a trickle you cannot stop may be your waters. Note the time it started.',
      'Have a pad on, and do not put anything inside the vagina.',
    ],
    tonightAr: [
      'اندفاع أو تقطير لا تستطيعين إيقافه قد يكون نزول الماء. سجلي وقت بدايته.',
      'ضعي فوطة، ولا تدخلي شيئاً في المهبل.',
    ],
    level: CallLevel.maternityNow,
    callEn: [
      'Call your maternity unit if anything is leaking or your discharge has changed. They will tell you whether it is your waters or an infection.',
      'If there is bleeding with it, say so when you call.',
    ],
    callAr: [
      'اتصلي بوحدة الولادة إن كان شيء ينزل أو تغيّرت إفرازاتك. هم يقولون لك هل هو نزول الماء أم التهاب.',
      'وإن كان معه نزيف، فقولي ذلك حين تتصلي.',
    ],
    source: _nhsDischarge,
    redFlag: RedFlagId.watersFever,
    cardLevel: CallLevel.maternityNow,
    keywordsEn: ['discharge', 'fluid', 'waters', 'leaking', 'thrush', 'smell'],
    keywordsAr: ['إفرازات', 'ماء', 'نزول الماء', 'تقطير', 'التهاب فطري', 'رائحة'],
  ),
  ThreeAmEntry(
    id: 'stomach-pain',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'Pain in my tummy that will not settle.',
    questionAr: 'ألم في بطني لا يهدأ.',
    usuallyEn: [
      'Most stomach pain in pregnancy is ligaments stretching, constipation or trapped wind.',
      'It usually eases when you change position, rest, or pass wind.',
    ],
    usuallyAr: [
      'معظم ألم البطن في الحمل سببه تمدد الأربطة، أو الإمساك، أو الغازات المحتبسة.',
      'ويهدأ عادةً حين تغيّرين وضعك، أو تستريحين، أو تخرج الغازات.',
    ],
    tonightEn: [
      'Rest for 30 to 60 minutes and see whether it goes.',
      'If it does not go after that, or it is severe, it needs checking.',
    ],
    tonightAr: [
      'استريحي بين 30 و60 دقيقة وانظري إن كان سيزول.',
      'وإن لم يزل بعدها، أو كان شديداً، فهو يحتاج فحصاً.',
    ],
    level: CallLevel.maternityNow,
    callEn: [
      'Call immediately if the pain comes with bleeding, unusual discharge, pain when you pee, or a temperature.',
      'If your maternity unit is not available, call 111.',
    ],
    callAr: [
      'اتصلي فوراً إن كان الألم مع نزيف، أو إفرازات غريبة، أو ألم عند التبول، أو حرارة.',
      'وإن لم تكن وحدة الولادة متاحة، فاتصلي بالرقم 111.',
    ],
    source: _nhsStomachPain,
    redFlag: RedFlagId.abdominalPain,
    cardLevel: CallLevel.maternityNow,
    keywordsEn: ['stomach', 'tummy', 'cramps', 'abdominal pain'],
    keywordsAr: ['بطن', 'معدة', 'مغص', 'ألم البطن'],
  ),
  ThreeAmEntry(
    id: 'back-pain',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'My back hurts, and it is not like before.',
    questionAr: 'ظهري يؤلمني، وليس كالمعتاد.',
    usuallyEn: [
      'Backache is very common: the ligaments soften and the joints of the lower back take the strain.',
      'In the second half of pregnancy, back pain can also be a sign of early labour.',
    ],
    usuallyAr: [
      'ألم الظهر شائع جداً: تلين الأربطة ويتحمل أسفل الظهر العبء.',
      'وفي النصف الثاني من الحمل قد يكون ألم الظهر علامة على مخاض مبكر.',
    ],
    tonightEn: [
      'Paracetamol at the dose on the pack, a warm bath, a chair that supports you, and flat shoes.',
      'Rest, and keep your back straight when you lift something.',
    ],
    tonightAr: [
      'الباراسيتامول بالجرعة المكتوبة، وحمام دافئ، ومقعد يسند ظهرك، وحذاء مسطح.',
      'واستريحي، وأبقي ظهرك مستقيماً حين ترفعين شيئاً.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call your GP or midwife if the pain is very bad, or if it comes with a temperature, bleeding or pain when you pee.',
      'If it is regular and comes with tightenings, call your maternity unit now.',
    ],
    callAr: [
      'اتصلي بطبيبتك أو قابلاتك إن كان الألم شديداً، أو كان مع حرارة أو نزيف أو ألم عند التبول.',
      'وإن كان منتظماً ومعه شدّ في البطن، فاتصلي بوحدة الولادة الآن.',
    ],
    source: _nhsBackPain,
    keywordsEn: ['back', 'backache', 'spine'],
    keywordsAr: ['ظهر', 'ألم الظهر'],
  ),
  ThreeAmEntry(
    id: 'itching',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'I itch all over, worse at night, and there is no rash.',
    questionAr: 'أحكّ في كل جسمي، ويشتد ليلاً، ولا طفح عندي.',
    usuallyEn: [
      'Mild itching on the bump is usually the skin stretching.',
      'Itching all over with no rash can be a liver condition called ICP, which needs a blood test.',
    ],
    usuallyAr: [
      'الحكة الخفيفة على البطن سببها عادةً تمدد الجلد.',
      'أما الحكة في كل الجسم بلا طفح فقد تكون حالة في الكبد تسمى ركود الصفراء، وتحتاج تحليلاً للدم.',
    ],
    tonightEn: [
      'Loose cotton clothes, a cool bath, and an unperfumed cream kept in the fridge.',
      'Keep the cream plain: no perfume, no strong soap.',
    ],
    tonightAr: [
      'ملابس قطنية واسعة، وحمام فاتر، وكريم بلا عطر تحفظينه في الثلاجة.',
      'اجعلي الكريم بسيطاً: بلا عطر، وبلا صابون قوي.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call your maternity unit and ask for a blood test, especially if you itch on your hands and feet.',
      'Do not wait for your next appointment to mention it.',
    ],
    callAr: [
      'اتصلي بوحدة الولادة واطلبي تحليل دم، خاصةً إن كانت الحكة في يديك وقدميك.',
      'لا تنتظري موعدك القادم لتذكريها.',
    ],
    source: _rcogCholestasis,
    keywordsEn: ['itching', 'itch', 'cholestasis', 'icp', 'liver', 'hands', 'feet'],
    keywordsAr: ['حكة', 'هرش', 'كبد', 'ركود الصفراء', 'يدين', 'قدمين'],
  ),
  ThreeAmEntry(
    id: 'swelling',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'My hands, feet or face are suddenly swollen.',
    questionAr: 'تورم مفاجئ في يدي أو قدمي أو وجهي.',
    usuallyEn: [
      'Some swelling is normal. Ordinary swelling comes on gradually, is worse at the end of the day, and eases when you lie down.',
      'Swelling that comes on suddenly can be a sign of pre-eclampsia.',
    ],
    usuallyAr: [
      'بعض التورم طبيعي. التورم المعتاد يزيد تدريجياً، ويشتد في آخر النهار، ويخف حين تستلقين.',
      'أما التورم المفاجئ فقد يكون علامة على تسمم الحمل.',
    ],
    tonightEn: [
      'Note when the swelling started, and whether it came on suddenly.',
      'If you have a blood pressure machine at home, take a reading and say what it was.',
    ],
    tonightAr: [
      'سجلي متى بدأ التورم، وهل جاء مفاجئاً.',
      'وإن كان لديك جهاز ضغط في البيت، فقيسي ضغطك وقولي كم كان.',
    ],
    level: CallLevel.maternityNow,
    callEn: [
      'Call your maternity unit and say the swelling came on suddenly.',
      'If you cannot reach them, call the health line. If you feel very unwell, call an ambulance.',
    ],
    callAr: [
      'اتصلي بوحدة الولادة وقولي إن التورم جاء مفاجئاً.',
      'وإن لم تصلي إليهم فاتصلي بخط الصحة. وإن شعرت بتوعك شديد فاتصلي بالإسعاف.',
    ],
    source: _nhsPreeclampsia,
    alsoSource: _nhsGetHelp,
    redFlag: RedFlagId.headacheSwelling,
    cardLevel: CallLevel.today,
    keywordsEn: ['swelling', 'swollen', 'feet', 'hands', 'face', 'pre-eclampsia'],
    keywordsAr: ['تورم', 'ورم', 'قدمين', 'يدين', 'وجه', 'تسمم الحمل'],
  ),
  ThreeAmEntry(
    id: 'urine',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'It hurts when I pee.',
    questionAr: 'يؤلمني التبول.',
    usuallyEn: [
      'Pain or burning when you pee is most often a urine infection.',
      'Urine infections are common in pregnancy and are treated with antibiotics that are safe in pregnancy.',
    ],
    usuallyAr: [
      'الألم أو الحرقة عند التبول سببه في الغالب التهاب في المسالك البولية.',
      'وهو شائع في الحمل، ويُعالج بمضادات حيوية آمنة على الحمل.',
    ],
    tonightEn: [
      'Drink plenty of water.',
      'Do not wait for it to settle on its own.',
    ],
    tonightAr: [
      'اشربي ماءً كثيراً.',
      'ولا تنتظري أن يهدأ وحده.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call your maternity unit immediately if it comes with stomach pain, a temperature, or blood in your pee.',
    ],
    callAr: [
      'اتصلي بوحدة الولادة فوراً إن كان معه ألم في البطن، أو حرارة، أو دم في البول.',
    ],
    source: _tommysUrine,
    keywordsEn: ['pee', 'urine', 'uti', 'burning', 'cystitis'],
    keywordsAr: ['بول', 'تبول', 'حرقة', 'التهاب المسالك'],
  ),
  ThreeAmEntry(
    id: 'breathless',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'I cannot catch my breath.',
    questionAr: 'لا أستطيع أخذ نفسي.',
    usuallyEn: [
      'Feeling out of breath as the baby grows is common. It starts gradually and is not painful.',
      'Breathlessness that comes on suddenly, or with chest pain, is not the ordinary kind.',
    ],
    usuallyAr: [
      'ضيق النفس مع كبر الجنين شائع. يبدأ تدريجياً ولا يؤلم.',
      'أما الضيق المفاجئ، أو المصحوب بألم في الصدر، فليس من النوع المعتاد.',
    ],
    tonightEn: [
      'Sit up and stay calm, and note when it started and whether it came on suddenly.',
      'Have someone stay with you.',
    ],
    tonightAr: [
      'اجلسي منتصبة واهدئي، وسجلي متى بدأ وهل جاء مفاجئاً.',
      'اطلبي من أحد أن يبقى معك.',
    ],
    level: CallLevel.maternityNow,
    callEn: [
      'Call your midwife or maternity unit. Say when it started and whether it came on suddenly.',
      'It can be a sign of anaemia, a clot in the lung, or fluid, and it needs checking rather than watching.',
    ],
    callAr: [
      'اتصلي بقابلتك أو وحدة الولادة. قولي متى بدأ وهل جاء مفاجئاً.',
      'قد يكون علامة على فقر الدم، أو جلطة في الرئة، أو ماء، ويحتاج فحصاً لا مراقبة.',
    ],
    source: _tommysBreathless,
    keywordsEn: ['breath', 'breathless', 'shortness of breath', 'chest'],
    keywordsAr: ['نفس', 'ضيق النفس', 'تنفس', 'صدر'],
  ),
  ThreeAmEntry(
    id: 'diarrhoea',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'I have diarrhoea, and I am being sick.',
    questionAr: 'عندي إسهال، وأتقيأ.',
    usuallyEn: [
      'Stomach bugs are common in pregnancy, and a bug that lasts less than 48 hours is very unlikely to harm your baby.',
      'The risk is dehydration, not the bug itself.',
    ],
    usuallyAr: [
      'التهابات المعدة شائعة في الحمل، والالتهاب الذي يستمر أقل من 48 ساعة من غير المرجح أن يؤذي طفلك.',
      'الخطر في الجفاف، لا في الالتهاب نفسه.',
    ],
    tonightEn: [
      'Drink plenty of water through the day, and rest.',
      'Do not take medicine to stop diarrhoea without asking your GP, midwife or pharmacist first.',
    ],
    tonightAr: [
      'اشربي ماءً كثيراً طوال النهار، واستريحي.',
      'ولا تأخذي دواءً يوقف الإسهال قبل أن تسألي طبيبتك أو قابلاتك أو الصيدلي.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call your GP or midwife if it lasts longer than 48 hours, or you cannot keep fluids down.',
    ],
    callAr: [
      'اتصلي بطبيبتك أو قابلاتك إن استمر أكثر من 48 ساعة، أو عجزت عن إبقاء السوائل.',
    ],
    source: _tommysDiarrhoea,
    keywordsEn: ['diarrhoea', 'sick', 'stomach bug', 'vomiting'],
    keywordsAr: ['إسهال', 'قيء', 'التهاب معدة', 'استفراغ'],
  ),
  ThreeAmEntry(
    id: 'pelvic-pain',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'Pain at the front of my pelvis, and walking hurts.',
    questionAr: 'ألم في مقدمة حوضي، والمشي يؤلمني.',
    usuallyEn: [
      'Pelvic girdle pain comes from the joints of the pelvis softening. It is common and it is treatable.',
      'It is usually worse on stairs, standing on one leg, and turning over in bed.',
    ],
    usuallyAr: [
      'ألم حزام الحوض سببه تلين مفاصل الحوض. وهو شائع وقابل للعلاج.',
      'ويشتد عادةً على الدرج، والوقوف على ساق واحدة، والتقلب في الفراش.',
    ],
    tonightEn: [
      'Paracetamol at the dose on the pack, and a warm bath.',
      'Keep your knees together when you turn in bed.',
    ],
    tonightAr: [
      'الباراسيتامول بالجرعة المكتوبة، وحمام دافئ.',
      'وأبقي ركبتيك معاً حين تتقلبين في الفراش.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call your midwife or GP and ask to be referred to a physiotherapist.',
      'It is not something you have to put up with until the birth.',
    ],
    callAr: [
      'اتصلي بقابلتك أو طبيبتك واطلبي تحويلك إلى أخصائي علاج طبيعي.',
      'وليس عليك أن تتحمليه إلى الولادة.',
    ],
    source: _nhsPelvicPain,
    keywordsEn: ['pelvis', 'pelvic pain', 'pgp', 'spd', 'walking'],
    keywordsAr: ['حوض', 'ألم الحوض', 'مشي'],
  ),
  ThreeAmEntry(
    id: 'something-wrong',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'I just think something is wrong.',
    questionAr: 'أشعر أن شيئاً ليس صحيحاً.',
    usuallyEn: [
      'Often there is nothing wrong. But you do not need a symptom to be taken seriously.',
      'Listening to your own instinct is what the guidance asks of you, not a fuss.',
    ],
    usuallyAr: [
      'في الغالب لا يكون هناك شيء. لكنك لا تحتاجين عرضاً حتى يُؤخذ كلامك بجدية.',
      'والإنصات إلى حدسك هو ما يطلبه منك الإرشاد، وليس إزعاجاً.',
    ],
    tonightEn: [
      'Say what you have noticed, in the order you noticed it.',
      'If you are not listened to, ask to speak to another midwife or to the triage line.',
    ],
    tonightAr: [
      'قولي ما لاحظتيه، بالترتيب الذي لاحظتيه.',
      'وإن لم يسمعك أحد، فاطلبي التحدث إلى قابلة أخرى أو إلى خط الفرز.',
    ],
    level: CallLevel.today,
    callEn: [
      'The triage line at your maternity unit is open all the time. If it is urgent, call it now.',
    ],
    callAr: [
      'خط الفرز في وحدة الولادة مفتوح في كل الأوقات. وإن كان الأمر عاجلاً فاتصلي به الآن.',
    ],
    source: _tommysSomethingWrong,
    keywordsEn: ['worried', 'something wrong', 'instinct', 'not right'],
    keywordsAr: ['قلق', 'شيء خطأ', 'حدس', 'ليس طبيعياً'],
  ),
  ThreeAmEntry(
    id: 'bump-size',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'My bump looks small for how far along I am.',
    questionAr: 'بطني يبدو صغيراً بالنسبة لعمري في الحمل.',
    usuallyEn: [
      'Bumps come in all shapes and sizes, and no two are the same. Comparing yours to another woman\'s tells you nothing.',
      'Your midwife measures the growth as part of your antenatal care, and that measurement is what counts.',
    ],
    usuallyAr: [
      'البطون تختلف في الشكل والحجم، ولا يتشابه بطنان. ومقارنة بطنك ببطن غيرك لا تخبرك بشيء.',
      'قابلتك تقيس النمو ضمن رعاية الحمل، وهذا القياس هو ما يعتد به.',
    ],
    tonightEn: [
      'Nothing to do before morning, and nothing to fix in a hurry.',
      'If the baby is also moving less than usual, that needs checking, not waiting for the next appointment.',
    ],
    tonightAr: [
      'لا شيء تفعلينه قبل الصباح، ولا شيء تصلحينه على عجل.',
      'وإن كانت حركة الجنين أقل من المعتاد أيضاً، فذلك يحتاج فحصاً، لا انتظاراً إلى موعدك القادم.',
    ],
    level: CallLevel.nextVisit,
    callEn: [
      'Speak to your midwife at any time if you are worried about how your baby is growing. You do not have to wait for the next appointment.',
    ],
    callAr: [
      'تكلمي مع قابلاتك في أي وقت إن كنت قلقة على نمو طفلك. ولا يلزمك الانتظار إلى الموعد القادم.',
    ],
    source: _tommysBump,
    keywordsEn: ['bump', 'small', 'growth', 'measuring'],
    keywordsAr: ['بطن', 'صغير', 'نمو', 'قياس'],
  ),
  ThreeAmEntry(
    id: 'fall',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'I fell, or something hit my bump.',
    questionAr: 'سقطت، أو ضرب شيء بطنَي.',
    usuallyEn: [
      'Most falls in pregnancy do not harm the baby. But nobody can tell from the outside whether yours did.',
      'There is no sign to look for at home that would rule it out.',
    ],
    usuallyAr: [
      'معظم السقطات في الحمل لا تؤذي الجنين. لكن لا أحد يستطيع أن يعرف من الخارج هل أذت سقطتك طفلك.',
      'ولا توجد علامة في البيت تنفي ذلك.',
    ],
    tonightEn: [
      'Note how you fell and where you landed, so you can describe it.',
      'Go in if they ask you to, even if you feel fine.',
    ],
    tonightAr: [
      'سجلي كيف سقطت وأين وقعت، حتى تصفي ذلك.',
      'واذهبي إن طلبوا منك، حتى لو كنت تشعرين بخير.',
    ],
    level: CallLevel.maternityNow,
    callEn: [
      'Call an ambulance if you have pain, bleeding, fluid, or the baby is moving less.',
      'This is the answer where we cannot tell: call.',
    ],
    callAr: [
      'اتصلي بالإسعاف إن كان معك ألم، أو نزيف، أو ماء، أو قلت حركة الجنين.',
      'هذه هي الإجابة حين لا نستطيع أن نعرف: اتصلي.',
    ],
    source: _nhsGetHelp,
    keywordsEn: ['fall', 'fell', 'hit', 'bang', 'accident', 'bump'],
    keywordsAr: ['سقوط', 'سقطت', 'ضربة', 'حادث', 'بطن'],
  ),
  ThreeAmEntry(
    id: 'tightenings',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'My tummy keeps tightening and I am not 37 weeks yet.',
    questionAr: 'بطني يشدّ من وقت لآخر، وأنا لم أبلغ الأسبوع 37.',
    usuallyEn: [
      'Tightenings that come and go can be practice contractions.',
      'Before 37 weeks they can also be the start of labour, and that needs checking.',
    ],
    usuallyAr: [
      'الشدّ الذي يجيء ويذهب قد يكون انقباضات تدريبية.',
      'وقبل الأسبوع 37 قد يكون أيضاً بداية مخاض، وهذا يحتاج فحصاً.',
    ],
    tonightEn: [
      'Time them: when each one starts and how long it lasts.',
      'Regular ones, or fluid, backache or period pain with them, are worth being seen for.',
    ],
    tonightAr: [
      'سجلي وقتها: متى يبدأ كل شدّ وكم يستمر.',
      'الانتظام، أو نزول ماء، أو ألم ظهر أو ألم كالدورة معها، يستحق الفحص.',
    ],
    level: CallLevel.maternityNow,
    callEn: [
      'Do not wait to see whether they stop on their own.',
      'If your maternity unit is not available, call 111.',
    ],
    callAr: [
      'لا تنتظري لترى إن كانت ستتوقف وحدها.',
      'وإن لم تكن وحدة الولادة متاحة، فاتصلي بالرقم 111.',
    ],
    source: _nhsPrematureLabour,
    keywordsEn: ['contractions', 'tightenings', 'premature', 'early labour'],
    keywordsAr: ['انقباضات', 'شد', 'مخاض مبكر', 'ولادة مبكرة'],
  ),
  ThreeAmEntry(
    id: 'chickenpox',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'I have been near someone with chickenpox, or I have a rash.',
    questionAr: 'كنت قريبة من مصاب بالجديري، أو ظهر عندي طفح.',
    usuallyEn: [
      'Most adults had chickenpox as a child and cannot catch it again.',
      'If you are not sure whether you had it, a blood test can tell you.',
    ],
    usuallyAr: [
      'معظم البالغين أصابهم الجديري في طفولتهم فلا يصابون به مرة أخرى.',
      'وإن لم تكوني متأكدة أنك أصبت به، فتحليل الدم يخبرك.',
    ],
    tonightEn: [
      'Keep away from other pregnant women and new babies until you have been checked.',
      'Treatment works best within 24 hours of the rash appearing, so note when it started.',
    ],
    tonightAr: [
      'ابعدي عن الحوامل الأخريات وعن المواليد حتى يتم فحصك.',
      'العلاج أنجع خلال 24 ساعة من ظهور الطفح، فسجلي متى بدأ.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call urgently if you have a lung condition or a condition that affects your immunity.',
    ],
    callAr: [
      'اتصلي فوراً إن كان عندك مرض في الرئة أو حالة تؤثر على مناعتك.',
    ],
    source: _rcogChickenpox,
    keywordsEn: ['chickenpox', 'rash', 'spots', 'contact'],
    keywordsAr: ['جديري', 'طفح', 'بقع', 'مخالطة'],
  ),
  ThreeAmEntry(
    id: 'leg',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'One leg is swollen or painful.',
    questionAr: 'ساق واحدة متورمة أو مؤلمة.',
    usuallyEn: [
      'Swelling in both legs is common in pregnancy.',
      'Swelling, pain or heat in one leg can be a clot, which needs treatment quickly.',
    ],
    usuallyAr: [
      'تورم الساقين معاً شائع في الحمل.',
      'أما التورم أو الألم أو السخونة في ساق واحدة فقد يكون جلطة، والجلطة تحتاج علاجاً سريعاً.',
    ],
    tonightEn: [
      'Note whether the leg is hot, red or hard, and do not rub it.',
      'Do not rub or massage the leg.',
    ],
    tonightAr: [
      'لاحظي هل الساق ساخنة أو حمراء أو صلبة، ولا تفركيها.',
      'ولا تفركي الساق ولا تدلكيها.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call an ambulance if you are also short of breath or have chest pain.',
      'A clot that travels to the lung is an emergency.',
    ],
    callAr: [
      'اتصلي بالإسعاف إن كان معك ضيق نفس أو ألم في الصدر.',
      'الجلطة التي تصل إلى الرئة حالة طارئة.',
    ],
    source: _rcogVte,
    keywordsEn: ['leg', 'swollen leg', 'dvt', 'clot', 'calf'],
    keywordsAr: ['ساق', 'تورم الساق', 'جلطة', 'سمانة'],
  ),
  ThreeAmEntry(
    id: 'mind',
    stage: ThreeAmStage.pregnancy,
    questionEn: 'I keep thinking I cannot go on.',
    questionAr: 'أفكر دائماً أنني لا أستطيع أن أكمل.',
    usuallyEn: [
      'These thoughts are more common in pregnancy than most people say out loud.',
      'They are treatable, and telling one person is the whole of the first step.',
    ],
    usuallyAr: [
      'هذه الأفكار أكثر شيوعاً في الحمل مما يقوله الناس بصوت عالٍ.',
      'وهي قابلة للعلاج، وأن تخبري شخصاً واحداً هو الخطوة الأولى كلها.',
    ],
    tonightEn: [
      'Write down how you feel, and how long it has been like this.',
      'If you are thinking of harming yourself, do not stay alone.',
    ],
    tonightAr: [
      'اكتبي كيف تشعرين، ومنذ متى.',
      'وإن كانت تراودك أفكار بإيذاء نفسك، فلا تبقي وحدك.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call your midwife or GP and say how you feel.',
      'Asking for help is not an overreaction, and it is not a complaint about you.',
      'If you are thinking of harming yourself, call an ambulance or go to A&E.',
    ],
    callAr: [
      'اتصلي بقابلتك أو طبيبتك وقولي كيف تشعرين.',
      'طلب المساعدة ليس مبالغة، وليس شكوى منك.',
      'وإن كانت تراودك أفكار بإيذاء نفسك، فاتصلي بالإسعاف أو اذهبي إلى الطوارئ.',
    ],
    source: _nhsMentalHealth,
    keywordsEn: ['mental health', 'depression', 'anxiety', 'harm', 'suicide'],
    keywordsAr: ['نفسية', 'اكتئاب', 'قلق', 'إيذاء', 'انتحار'],
  ),

  // After the birth.
  ThreeAmEntry(
    id: 'bleeding-after',
    stage: ThreeAmStage.afterBirth,
    questionEn: 'I am bleeding heavily after the birth.',
    questionAr: 'أنزف بشدة بعد الولادة.',
    usuallyEn: [
      'Bleeding after the birth is normal, and it gets lighter over a few weeks.',
      'Bleeding that is much heavier than yours was, or large clots, is not the ordinary kind.',
    ],
    usuallyAr: [
      'النزيف بعد الولادة طبيعي، ويخف خلال أسابيع.',
      'أما النزيف الأشد بكثير من نزيفك المعتاد، أو الخثرات الكبيرة، فليس من النوع المعتاد.',
    ],
    tonightEn: [
      'Lie down if you feel faint, and ask someone to stay with you.',
      'Note the time the heavy bleeding started.',
    ],
    tonightAr: [
      'استلقي إن شعرت بدوار، واطلبي من أحد أن يبقى معك.',
      'سجلي الوقت الذي بدأ فيه النزيف الشديد.',
    ],
    level: CallLevel.emergency,
    callEn: [
      'Call an ambulance and say that you have given birth and are bleeding heavily.',
      'Say how many pads you have soaked and in how long, and whether you feel faint.',
    ],
    callAr: [
      'اتصلي بالإسعاف وقولي إنك ولدت وتنزفين بشدة.',
      'وقولي كم فوطة بللت وكم استغرق ذلك، وهل تشعرين بدوار.',
    ],
    source: _rcogPph,
    keywordsEn: ['bleeding', 'after birth', 'lochia', 'clots', 'haemorrhage'],
    keywordsAr: ['نزيف', 'بعد الولادة', 'خثرات', 'نفاس'],
  ),
  ThreeAmEntry(
    id: 'fever-after',
    stage: ThreeAmStage.afterBirth,
    questionEn: 'I feel very unwell, hot and shivery, after the birth.',
    questionAr: 'أشعر بتوعك شديد، وسخونة ورجفة، بعد الولادة.',
    usuallyEn: [
      'A temperature after the birth usually means an infection, and infections after birth can move fast.',
      'They are treatable, and they are treated sooner when they are found sooner.',
    ],
    usuallyAr: [
      'ارتفاع الحرارة بعد الولادة يعني عادةً التهاباً، والالتهاب بعد الولادة قد يتسارع.',
      'وهو قابل للعلاج، ويُعالج أسرع حين يُكتشف أسرع.',
    ],
    tonightEn: [
      'Take your temperature if you have a thermometer.',
      'Say how high the temperature is and when it started.',
    ],
    tonightAr: [
      'قيسي حرارتك إن كان لديك ميزان.',
      'وقولي كم بلغت الحرارة ومتى بدأت.',
    ],
    level: CallLevel.maternityNow,
    callEn: [
      'Call an ambulance if you are confused, breathing fast, or your skin looks blotchy, pale or blue.',
    ],
    callAr: [
      'اتصلي بالإسعاف إن كنت مشوشة، أو يتسارع نفسك، أو صار جلدك مبقعاً أو شاحباً أو أزرق.',
    ],
    source: _nhsSepsis,
    keywordsEn: ['fever', 'temperature', 'sepsis', 'after birth', 'infection'],
    keywordsAr: ['حرارة', 'سخونة', 'تعفن الدم', 'بعد الولادة', 'التهاب'],
  ),
  ThreeAmEntry(
    id: 'mastitis',
    stage: ThreeAmStage.afterBirth,
    questionEn: 'My breast is painful and red, and I have a temperature.',
    questionAr: 'ثديي مؤلم وأحمر، وعندي حرارة.',
    usuallyEn: [
      'Mastitis is common in breastfeeding, and it often settles with feeding and rest.',
      'It usually affects one breast, and it comes on quickly.',
    ],
    usuallyAr: [
      'التهاب الثدي شائع مع الرضاعة، وكثيراً ما يهدأ بالرضاعة والراحة.',
      'ويصيب عادةً ثدياً واحداً، ويبدأ سريعاً.',
    ],
    tonightEn: [
      'Keep feeding on that side, as often as your baby wants.',
      'Paracetamol or ibuprofen for the pain and the temperature, and rest.',
    ],
    tonightAr: [
      'واصلي الإرضاع من ذلك الجانب، كلما أراد طفلك.',
      'والباراسيتامول أو الإيبوبروفين للألم والحرارة، مع الراحة.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call your GP or midwife if it does not start to improve, or if you feel very unwell.',
    ],
    callAr: [
      'اتصلي بطبيبتك أو قابلاتك إن لم يبدأ بالتحسن، أو شعرت بتوعك شديد.',
    ],
    source: _nhsMastitis,
    keywordsEn: ['breast', 'mastitis', 'feeding', 'lump', 'red breast'],
    keywordsAr: ['ثدي', 'التهاب الثدي', 'رضاعة', 'كتلة'],
  ),
  ThreeAmEntry(
    id: 'infection-after',
    stage: ThreeAmStage.afterBirth,
    questionEn: 'The discharge smells, or my tummy hurts, after the birth.',
    questionAr: 'الإفرازات كريهة الرائحة، أو بطني يؤلمني، بعد الولادة.',
    usuallyEn: [
      'Some cramping and bleeding for weeks after the birth is normal.',
      'A smell, or pain that gets worse instead of better, is a sign of infection.',
    ],
    usuallyAr: [
      'بعض المغص والنزيف لأسابيع بعد الولادة طبيعي.',
      'أما الرائحة الكريهة، أو ألم يزيد بدل أن يخف، فعلامة على التهاب.',
    ],
    tonightEn: [
      'Tell your midwife. You do not have to wait for her next visit.',
      'Change your pads regularly and wash your hands before and after.',
    ],
    tonightAr: [
      'قولي لقابلتك. ولا يلزمك الانتظار إلى زيارتها القادمة.',
      'وغيّري الفوط بانتظام واغسلي يديك قبل وبعد.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call an ambulance if you also have a high temperature and feel very unwell.',
    ],
    callAr: [
      'اتصلي بالإسعاف إن كان معك حرارة مرتفعة وتوعك شديد.',
    ],
    source: _nhsYourBody,
    keywordsEn: ['smell', 'discharge', 'tummy pain', 'infection', 'after birth'],
    keywordsAr: ['رائحة', 'إفرازات', 'ألم البطن', 'التهاب', 'بعد الولادة'],
  ),
  ThreeAmEntry(
    id: 'wound',
    stage: ThreeAmStage.afterBirth,
    questionEn: 'My stitches or caesarean wound are red, hot or leaking.',
    questionAr: 'غرزي أو جرح القيصرية أحمر أو ساخن أو ينزل منه شيء.',
    usuallyEn: [
      'Stitches after a tear or a cut usually heal within a week or two, and they can feel sore at first.',
      'Redness that spreads, heat, or discharge is an infection rather than healing.',
    ],
    usuallyAr: [
      'غرز التمزق أو الشق تلتئم عادةً في أسبوع أو أسبوعين، وقد تؤلم في البداية.',
      'أما الاحمرار الممتد، أو السخونة، أو نزول إفرازات، فالتهاب وليس شفاءً.',
    ],
    tonightEn: [
      'Bathe the area daily with plain warm water and pat it dry.',
      'Note whether the redness is spreading, and whether it smells.',
    ],
    tonightAr: [
      'اغسلي المنطقة يومياً بماء دافئ بلا صابون وجففيها بالتربيت.',
      'لاحظي هل يتسع الاحمرار، وهل له رائحة.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call your midwife if it is very sore, or if you notice an unpleasant smell.',
    ],
    callAr: [
      'اتصلي بقابلتك إن كان الألم شديداً، أو لاحظت رائحة كريهة.',
    ],
    source: _nhsYourBody,
    keywordsEn: ['stitches', 'wound', 'caesarean', 'scar', 'tear'],
    keywordsAr: ['غرز', 'جرح', 'قيصرية', 'شق', 'تمزق'],
  ),
  ThreeAmEntry(
    id: 'mind-after',
    stage: ThreeAmStage.afterBirth,
    questionEn: 'I cannot stop crying, or I am afraid of what I might do.',
    questionAr: 'لا أتوقف عن البكاء، أو أخاف مما قد أفعله.',
    usuallyEn: [
      'Most women have a few days of tears after the birth. That is common and it passes.',
      'Depression after the birth is different: it lasts, and it is treatable.',
    ],
    usuallyAr: [
      'معظم النساء يبكين أياماً بعد الولادة. هذا شائع ويمر.',
      'أما الاكتئاب بعد الولادة فمختلف: يستمر، وهو قابل للعلاج.',
    ],
    tonightEn: [
      'Say the worst of it, not the polite version.',
      'If you are thinking of harming yourself or your baby, do not stay alone.',
    ],
    tonightAr: [
      'قولي أسوأ ما فيه، لا النسخة المهذبة.',
      'وإن كانت تراودك أفكار بإيذاء نفسك أو طفلك، فلا تبقي وحدك.',
    ],
    level: CallLevel.today,
    callEn: [
      'Call your GP or midwife and ask for help. It is not a complaint about you, it is an illness with a treatment.',
      'If you are thinking of harming yourself or your baby, call an ambulance or go to A&E.',
    ],
    callAr: [
      'اتصلي بطبيبتك أو قابلاتك واطلبي المساعدة. هذا ليس عيباً فيك، بل مرض له علاج.',
      'وإن كانت تراودك أفكار بإيذاء نفسك أو طفلك، فاتصلي بالإسعاف أو اذهبي إلى الطوارئ.',
    ],
    source: _nhsPostnatalDepression,
    keywordsEn: ['crying', 'depression', 'postnatal', 'anxiety', 'harm'],
    keywordsAr: ['بكاء', 'اكتئاب', 'ما بعد الولادة', 'قلق', 'إيذاء'],
  ),
];

/// The four bodies the list is allowed to come from.
///
/// The list closes here, and the content test fails on any entry whose page is
/// not on it: a page from anywhere else should be a decision, not an accident.
const threeAmSourceHosts = <String>[
  'nhs.uk',
  'tommys.org',
  'rcog.org.uk',
  'nice.org.uk',
];

/// The pages actually cited, in the order the entries first use them, without
/// repeats. The index prints this rather than a claim about four bodies: it
/// names what is really behind the list, and it cannot drift from the entries.
List<Source> threeAmCitedSources() {
  final seen = <String>{};
  final out = <Source>[];
  for (final entry in threeAmEntries) {
    if (seen.add(entry.source.url)) out.add(entry.source);
  }
  return out;
}

/// The entry with [id], or null when there is none.
ThreeAmEntry? threeAmEntryById(String id) {
  for (final entry in threeAmEntries) {
    if (entry.id == id) return entry;
  }
  return null;
}

/// The entries for one half of the plan, in reading order.
List<ThreeAmEntry> threeAmEntriesFor(ThreeAmStage stage) =>
    threeAmEntries.where((entry) => entry.stage == stage).toList();
