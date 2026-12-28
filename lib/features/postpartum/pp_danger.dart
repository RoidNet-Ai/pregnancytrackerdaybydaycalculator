/// The signs after a birth that mean call today, and the ones that mean call an
/// ambulance.
///
/// These are the causes of most maternal deaths in the weeks after a birth, and
/// they are the part of this app that has to be found without scrolling and
/// read without interpreting. Each card says what to do and how fast, and the
/// urgency is a property of the card rather than a colour chosen on the page.
library;

import 'postpartum_models.dart';
import 'postpartum_sources.dart';

const List<PpCard> ppDangerCards = [
  PpCard(
    titleEn: 'Heavy bleeding',
    titleAr: 'نزيف غزير',
    bodyEn: 'Soaking more than one pad an hour, large clots, or feeling faint, cold and fast-hearted. Call an ambulance. This is a haemorrhage until someone says it is not.',

    bodyAr: 'تبليل أكثر من فوطة في الساعة، أو جلطات كبيرة، أو دوار وبرد وتسارع في القلب. اتصلي بالإسعاف. هذا نزيف خطر حتى يقول طبيب غير ذلك.',

    source: ppBodySource,
    urgency: PpUrgency.now,
  ),
  PpCard(
    titleEn: 'A fever',
    titleAr: 'حرارة',
    bodyEn: 'A temperature of 38 or more, or feeling shivery and hot with a tender tummy. Infection after a birth moves fast. Call the maternity unit or 111 today.',
    bodyAr: 'حرارة 38 أو أكثر، أو ارتجاف وحرارة مع بطن مؤلم. الالتهاب بعد الولادة يتقدم بسرعة. اتصلي بوحدة الولادة أو بخدمة 111 اليوم.',
    source: ppSepsisSource,
    urgency: PpUrgency.today,
  ),
  PpCard(
    titleEn: 'A headache that will not go',
    titleAr: 'صداع لا يزول',
    bodyEn: 'A severe headache that tablets do not touch, especially with blurred vision, vomiting or swelling, can be pre-eclampsia after the birth. Get seen today.',
    bodyAr: 'صداع شديد لا يؤثر فيه المسكن، خصوصاً مع تشوش الرؤية أو القيء أو تورم، قد يكون تسمم حمل بعد الولادة. راجعي طبيباً اليوم.',
    source: ppPreEclampsiaSource,
    urgency: PpUrgency.today,
  ),
  PpCard(
    titleEn: 'Breathlessness',
    titleAr: 'ضيق نفس',
    bodyEn: 'Sudden breathlessness, or breathlessness at rest, can be a clot on the lung. Call an ambulance. Do not wait for it to pass.',
    bodyAr: 'ضيق نفس مفاجئ، أو ضيق نفس وأنت مرتاحة، قد يكون جلطة في الرئة. اتصلي بالإسعاف. لا تنتظري أن يمر.',
    source: ppDvtSource,
    urgency: PpUrgency.now,
  ),
  PpCard(
    titleEn: 'Chest pain',
    titleAr: 'ألم في الصدر',
    bodyEn: 'Pain in the chest, especially with breathlessness or a racing heart, is an emergency in the weeks after a birth. Call an ambulance.',
    bodyAr: 'ألم في الصدر، خصوصاً مع ضيق نفس أو تسارع القلب، حالة طارئة في الأسابيع التي تلي الولادة. اتصلي بالإسعاف.',
    source: ppDvtSource,
    urgency: PpUrgency.now,
  ),
  PpCard(
    titleEn: 'A wound that is getting worse',
    titleAr: 'جرح يزداد سوءاً',
    bodyEn: 'Spreading redness, heat, discharge or a bad smell at the scar or the stitches, with a fever. Call today rather than at the next appointment.',
    bodyAr: 'احمرار ينتشر، أو حرارة موضعية، أو إفرازات، أو رائحة كريهة عند الندبة أو الغرز، مع حرارة. اتصلي اليوم لا في الموعد القادم.',
    source: ppCaesareanSource,
    urgency: PpUrgency.today,
  ),
  PpCard(
    titleEn: 'Pain or swelling in one leg',
    titleAr: 'ألم أو تورم في ساق واحدة',
    bodyEn: 'A hot, swollen, painful calf can be a deep vein thrombosis, which is more common after a birth. Get it looked at the same day.',
    bodyAr: 'سمانة حارة ومتورمة ومؤلمة قد تكون جلطة وريدية عميقة، وهي أكثر شيوعاً بعد الولادة. افحصيها في اليوم نفسه.',
    source: ppDvtSource,
    urgency: PpUrgency.today,
  ),
  PpCard(
    titleEn: 'Thoughts of harming yourself or the baby',
    titleAr: 'أفكار بإيذاء نفسك أو طفلك',
    bodyEn: 'Thoughts like these are a sign of an illness that is common and treatable, and they need help today. Tell someone now: your midwife, your GP, 111, or an ambulance if you are afraid of what you might do.',
    bodyAr: 'أفكار كهذه علامة على مرض شائع وعلاجه ممكن، وتحتاج مساعدة اليوم. أخبري أحداً الآن: قابلاتك أو طبيبتك أو خدمة 111، أو الإسعاف إن خفت مما قد تفعلينه.',
    source: ppDepressionSource,
    urgency: PpUrgency.now,
  ),
  PpCard(
    titleEn: 'Hearing or seeing things that are not there',
    titleAr: 'سماع أو رؤية أشياء غير موجودة',
    bodyEn: 'Losing touch with reality, extreme confusion, or beliefs that others find strange, especially in the first two weeks, can be postpartum psychosis. It is a medical emergency. Call an ambulance.',
    bodyAr: 'فقدان الصلة بالواقع، أو تشوش شديد، أو اعتقادات يراها الآخرون غريبة، خصوصاً في الأسبوعين الأولين، قد يكون ذهان ما بعد الولادة. إنها حالة طارئة. اتصلي بالإسعاف.',
    source: ppPsychosisSource,
    urgency: PpUrgency.now,
  ),
];
