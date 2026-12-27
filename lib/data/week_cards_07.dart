// Week 7: the grape, the hands beginning, and the blood volume rising.
//
// The symptom list is still week 4's, so the pointer card is here again. What
// is new: the head growing faster than the body, the nerves spreading, the
// thirst that comes with more blood, and the gums that bleed.
//
// 16 cards of its own, plus the 15 standing cards. Groups: the baby 6, her body
// 8, appointments 1, when to call 1.
//
// Sources read on 27 December 2026: the week 7 page and Tommy's week 7 page.

import '../spec.dart';

const week07Cards = <WeekCard>[
  // ---------------------------------------------------------------- the baby
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'About the size of a grape',
    titleAr: 'بحجم حبة عنب',
    bodyEn: 'Your baby is around 10mm long from head to bottom this week, about the size of a grape.',
    bodyAr: 'طول طفلك هذا الأسبوع نحو 10 مليمترات من الرأس إلى المقعدة، أي بحجم حبة عنب.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The head grows fastest',
    titleAr: 'الرأس ينمو أسرع',
    bodyEn: 'The brain is growing faster than the rest of the body, which is why the forehead looks so large.',
    bodyAr: 'ينمو الدماغ أسرع من بقية الجسم، ولهذا تبدو الجبهة كبيرة.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Dimples where the nose and ears will be',
    titleAr: 'نقر حيث سيكون الأنف والأذنان',
    bodyEn: 'There are small dimples where the nose and the ears will be, and the eyelids are beginning to grow over the eyes.',
    bodyAr: 'هناك نقر صغيرة حيث سيكون الأنف والأذنان، وتبدأ الجفون بالنمو فوق العينين.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'Cartilage in the limb buds',
    titleAr: 'غضروف في براعم الأطراف',
    bodyEn: 'The limb buds are starting to form cartilage, which will become the bones of the arms and legs.',
    bodyAr: 'تبدأ براعم الأطراف بتكوين الغضروف، الذي سيصبح عظام الذراعين والساقين.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'The beginning of hands',
    titleAr: 'بداية اليدين',
    bodyEn: 'The arm buds are getting longer and their flattened ends will soon become tiny hands.',
    bodyAr: 'تطول براعم الذراعين، وستصبح أطرافها المسطحة قريباً يدان صغيرتان.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.baby,
    titleEn: 'A hundred brain cells a minute',
    titleAr: 'مئة خلية دماغية في الدقيقة',
    bodyEn: 'The brain and spinal cord are taking shape fast, and your embryo is making around 100 new brain cells every minute.',
    bodyAr: 'يتشكل الدماغ والحبل الشوكي بسرعة، ويصنع جنينك نحو 100 خلية دماغية جديدة كل دقيقة.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------------- her body
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The symptoms are the same as week 4',
    titleAr: 'الأعراض هي نفسها كما في الأسبوع 4',
    bodyEn: 'The early symptoms have not changed. Tap to open the full set from week 4.',
    bodyAr: 'الأعراض المبكرة لم تتغير. اضغطي لفتح القائمة الكاملة من الأسبوع 4.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
    opensWeek: 4,
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'More blood, and more thirst',
    titleAr: 'دم أكثر وعطش أكثر',
    bodyEn: 'There is more blood in your body than there was, and it will rise by up to 50 per cent. That can make you thirstier.',
    bodyAr: 'في جسمك الآن دم أكثر مما كان، وسيزيد بنسبة تصل إلى 50 بالمئة. وهذا قد يزيد عطشك.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Eight glasses of fluid a day',
    titleAr: 'ثمانية أكواب سائل يومياً',
    bodyEn: 'Try to drink 8 medium glasses of fluid a day: water, fruit tea, fruit juice, or skimmed or semi-skimmed milk.',
    bodyAr: 'حاولي شرب ثمانية أكواب متوسطة من السوائل يومياً: ماء أو شاي فواكه أو عصير أو حليباً منزوع الدسم.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Water helps the amniotic fluid',
    titleAr: 'الماء يساعد السائل الأمنيوسي',
    bodyEn: 'Water helps make the amniotic fluid around the baby, and it can reduce constipation too. Sip it if you feel sick.',
    bodyAr: 'الماء يساعد في تكوين السائل الأمنيوسي حول الطفل، ويقلل الإمساك أيضاً. وارتشفيه إن شعرت بالغثيان.',
    source: Source('Tommy\'s · Week 7', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/7-weeks-pregnant', labelAr: 'توميز · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'The womb is the size of a lemon',
    titleAr: 'الرحم بحجم حبة ليمون',
    bodyEn: 'Your womb is now about the size of a lemon, while your baby is about the size of a grape.',
    bodyAr: 'رحمك الآن بحجم حبة ليمون تقريباً، وطفلك بحجم حبة عنب.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Nerves are spreading',
    titleAr: 'الأعصاب تنتشر',
    bodyEn: 'A delicate network of nerves is spreading through your baby, and soon the brain and spinal cord will send signals that make the muscles move.',
    bodyAr: 'تنتشر شبكة دقيقة من الأعصاب في جسم طفلك، وقريباً سيرسل الدماغ والحبل الشوكي إشارات تحرك العضلات.',
    source: Source('Tommy\'s · Week 7', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/7-weeks-pregnant', labelAr: 'توميز · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Gums that bleed when you brush',
    titleAr: 'لثة تنزف عند التفريش',
    bodyEn: 'Your teeth need extra care in pregnancy, and gums that bleed when you brush are common. Keep brushing and tell your dentist you are pregnant.',
    bodyAr: 'أسنانك تحتاج عناية أكثر في الحمل، ونزيف اللثة عند التفريش شائع. واصلي التفريش وأخبري طبيب الأسنان أنك حامل.',
    source: Source('Tommy\'s · Week 7', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/7-weeks-pregnant', labelAr: 'توميز · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
  WeekCard(
    group: CardGroup.body,
    titleEn: 'Peeing more, and why it changes',
    titleAr: 'تبول أكثر، ولماذا يتغير سببه',
    bodyEn: 'In early pregnancy hormones make you pee more often. Later it is the growing womb pressing on the bladder.',
    bodyAr: 'في بداية الحمل تزيد الهرمونات عدد مرات التبول. وفي وقت لاحق يكون السبب ضغط الرحم النامي على المثانة.',
    source: Source('Tommy\'s · Week 7', 'https://www.tommys.org/pregnancy-information/im-pregnant/pregnancy-week-by-week/7-weeks-pregnant', labelAr: 'توميز · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ---------------------------------------------------------- appointments
  WeekCard(
    group: CardGroup.appointments,
    titleEn: 'You do not have to share the news',
    titleAr: 'لست مضطرة لمشاركة الخبر',
    bodyEn: 'When you tell friends and family is entirely up to you. Legally you do not have to tell your employer until the 15th week before the baby is due.',
    bodyAr: 'إخبار الأهل والأصدقاء قرارك وحدك. أما جهة عملك فلا يلزمك إبلاغها قانوناً قبل 15 أسبوعاً من موعد الولادة.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),

  // ----------------------------------------------------------- when to call
  WeekCard(
    group: CardGroup.flags,
    titleEn: 'Strange symptoms',
    titleAr: 'أعراض غريبة',
    bodyEn: 'Do not ignore a strange symptom, such as itching all over. It is probably nothing, but tell your midwife or doctor just in case.',
    bodyAr: 'لا تتجاهلي عرضاً غريباً، مثل حكة في كل الجسم. والأرجح أنه لا شيء، لكن أخبري قابلتك أو طبيبتك احتياطاً.',
    source: Source('NHS · Week 7', 'https://www.nhs.uk/best-start-in-life/pregnancy/week-by-week-guide-to-pregnancy/1st-trimester/week-7/', labelAr: 'الصحة البريطانية · الأسبوع 7'),
    checkedEn: '27 Dec 2026',
    checkedAr: '27 ديسمبر 2026',
  ),
];
