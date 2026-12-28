/// Is the milk enough? Answered with what can be counted, and honest about
/// what cannot be.
///
/// The question every mother asks in the first fortnight has an answer, but not
/// the answer an app usually gives. Crying is not a measure of intake. A number
/// on this screen would be a guess wearing a measurement's clothes, so the
/// screen says what a midwife would actually look at, and says plainly that
/// only a person weighing the baby can settle it.
library;

import 'postpartum_models.dart';
import 'postpartum_sources.dart';

/// What can be counted, in the order a midwife counts it.
const List<PpCard> ppMilkCountable = [
  PpCard(
    titleEn: 'Wet nappies',
    titleAr: 'الحفاضات المبللة',
    bodyEn: 'Two or three wet nappies in the first 48 hours is usual. From day five, at least six heavy wet nappies every twenty-four hours.',
    bodyAr: 'حفاضان أو ثلاثة مبللة في أول 48 ساعة أمر معتاد. ومن اليوم الخامس، ست حفاضات مبللة وثقيلة كل أربع وعشرين ساعة.',
    source: ppEnoughMilkSource,
  ),
  PpCard(
    titleEn: 'What comes out the other end',
    titleAr: 'ما يخرج من الجهة الأخرى',
    bodyEn: 'Black and sticky at first, then green, then yellow. From day four, at least two soft yellow stools a day, each about the size of a two-pound coin.',
    bodyAr: 'أسود ولزج في البداية، ثم أخضر، ثم أصفر. ومن اليوم الرابع، إخراجان أصفران طريان على الأقل يومياً، حجم كل واحد كقطعة نقدية كبيرة.',
    source: ppEnoughMilkSource,
  ),
  PpCard(
    titleEn: 'How often the baby feeds',
    titleAr: 'كم مرة يرضع الطفل',
    bodyEn: 'Feed as often as the baby wants, day and night, for as long as they want. A baby who is too sleepy to feed needs a check that day.',
    bodyAr: 'أرضعي كلما طلب الطفل، ليلاً ونهاراً، وطالما أراد. والطفل النعسان جداً للرضاعة يحتاج فحصاً في اليوم نفسه.',
    source: ppEnoughMilkSource,
  ),
  PpCard(
    titleEn: 'Weight',
    titleAr: 'الوزن',
    bodyEn: 'Babies lose some weight in the first three or four days and then gain steadily. A baby who is not gaining after that needs a feeding review.',
    bodyAr: 'يفقد الأطفال بعض الوزن في أول ثلاثة أو أربعة أيام، ثم يزيدون بثبات. والطفل الذي لا يزيد بعدها يحتاج مراجعة رضاعة.',
    source: ppReviewsSource,
  ),
  PpCard(
    titleEn: 'Swallowing, not just sucking',
    titleAr: 'البلع لا المص فقط',
    bodyEn: 'Long, rhythmic sucks with pauses, swallowing you can hear, cheeks that stay rounded, and a breast that feels softer afterwards.',
    bodyAr: 'مصات طويلة منتظمة مع فترات توقف، وبلع تسمعينه، ووجنتان تبقى مستديرتين، وثدي يصبح أطرى بعدها.',
    source: ppEnoughMilkSource,
  ),
];

/// What cannot be counted, said plainly.
const List<PpCard> ppMilkNotCountable = [
  PpCard(
    titleEn: 'Crying is not a measure of hunger',
    titleAr: 'البكاء ليس مقياساً للجوع',
    bodyEn: 'A baby cries for cold, for a wet nappy, for being held and for no reason anyone can find. Crying does not tell you how much milk went in.',
    bodyAr: 'يبكي الطفل من البرد، ومن الحفاض المبلل، ومن طلب الحمل، ولأسباب لا يعرفها أحد. والبكاء لا يخبرك كم حليباً دخل.',
    source: ppEnoughMilkSource,
  ),
  PpCard(
    titleEn: 'How long a feed lasts',
    titleAr: 'طول الرضعة',
    bodyEn: 'Minutes are a poor guide: some babies take what they need in ten, others in forty. Comfort sucking at the end is not the same as feeding.',
    bodyAr: 'الدقائق دليل ضعيف: طفل يأخذ كفايته في عشر، وآخر في أربعين. المص للراحة في النهاية ليس رضاعة.',
    source: ppEnoughMilkSource,
  ),
  PpCard(
    titleEn: 'How full the breast feels',
    titleAr: 'امتلاء الثدي',
    bodyEn: 'Fullness varies with the time of day and settles after the first weeks. A soft breast is not an empty one.',
    bodyAr: 'الامتلاء يختلف بحسب وقت اليوم ويهدأ بعد الأسابيع الأولى. والثدي الطري ليس ثدياً فارغاً.',
    source: ppEnoughMilkSource,
  ),
];

/// What this app cannot tell her, and who can.
const List<PpCard> ppMilkCannotTell = [
  PpCard(
    titleEn: 'This app cannot weigh a feed',
    titleAr: 'هذا التطبيق لا يزن الرضعة',
    bodyEn: 'Whether a single feed was enough cannot be seen here. It is judged over days, by weight and by nappies, not by one feed.',
    bodyAr: 'لا يمكن معرفة إن كانت رضعة واحدة كافية من هنا. يُحكم على ذلك عبر أيام، بالوزن والحفاضات، لا برضعة واحدة.',
    source: ppEnoughMilkSource,
  ),
  PpCard(
    titleEn: 'Who can tell you',
    titleAr: 'من يستطيع أن يخبرك',
    bodyEn: 'Your midwife, health visitor or a breastfeeding specialist can watch a whole feed and tell you what they see. Ask for that rather than for reassurance.',
    bodyAr: 'قابلاتك أو زائرة الصحة أو مختص الرضاعة يستطيع مشاهدة رضعة كاملة وإخبارك بما يرى. اطلبي ذلك، لا الطمأنة وحدها.',
    source: ppEnoughMilkSource,
  ),
  PpCard(
    titleEn: 'When not to wait for an appointment',
    titleAr: 'متى لا تنتظري موعداً',
    bodyEn: 'A baby who is hard to wake, feeds poorly, has fewer wet nappies or a temperature needs to be seen today. That is not a question for an app.',
    bodyAr: 'طفل يصعب إيقاظه، أو يرضع قليلاً، أو حفاضاته المبللة أقل، أو عنده حرارة: يحتاج فحصاً اليوم. هذا ليس سؤالاً لتطبيق.',
    source: ppNewbornSource,
    urgency: PpUrgency.today,
  ),
];
