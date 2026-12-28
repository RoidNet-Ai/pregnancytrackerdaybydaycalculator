/// Recovery, card by card, with the two kinds of birth kept apart where the
/// guidance actually differs.
///
/// A woman who has had a caesarean does not need to read about her stitches,
/// and a woman who has not does not need a card about lifting nothing heavier
/// than the baby for six weeks. The kind is on the card, and the page filters
/// on the birth she had.
library;

import 'postpartum_models.dart';
import 'postpartum_sources.dart';

const List<PpCard> ppRecoveryCards = [
  PpCard(
    titleEn: 'Stitches after a tear',
    titleAr: 'الغرز بعد التمزق',
    bodyEn: 'Bathe the stitches every day with plain warm water, then pat them dry. If they are sore, tell your midwife, and take a painkiller that is safe with breastfeeding.',
    bodyAr: 'اغسلي الغرز يومياً بماء دافئ دون صابون، ثم جففيها بالتربيت. وإن كانت تؤلم، أخبري قابلاتك، وخذي مسكناً آمناً مع الرضاعة.',
    source: ppBodySource,
    kind: PpBirthKind.vaginal,
  ),
  PpCard(
    titleEn: 'Stitches after a cut (episiotomy)',
    titleAr: 'الغرز بعد الشق',
    bodyEn: 'A cut made to help the birth is repaired the same way as a tear and heals the same way. Keep it clean, keep it dry, and do not sit for long on a hard chair.',
    bodyAr: 'الشق الذي يُجرى لتسهيل الولادة يُخاط مثل التمزق ويشفى مثله. أبقي موضعه نظيفاً وجافاً، ولا تجلسي طويلاً على كرسي صلب.',
    source: ppBodySource,
    kind: PpBirthKind.vaginal,
  ),
  PpCard(
    titleEn: 'A tear that reached the back passage',
    titleAr: 'تمزق وصل إلى فتحة الشرج',
    bodyEn: 'A third or fourth degree tear is repaired in theatre and needs follow-up of its own. Ask for the clinic appointment, and tell any doctor about it before they examine you.',
    bodyAr: 'التمزق من الدرجة الثالثة أو الرابعة يُخاط في غرفة العمليات ويحتاج متابعة خاصة. اطلبي موعد العيادة، وأخبري أي طبيب به قبل الفحص.',
    source: ppBodySource,
    kind: PpBirthKind.vaginal,
  ),
  PpCard(
    titleEn: 'The caesarean wound',
    titleAr: 'جرح القيصرية',
    bodyEn: 'Keep the wound clean and dry. It will itch and feel numb as the nerves knit, and that can last months. Tell someone if it leaks, spreads red, or you have a fever.',
    bodyAr: 'أبقي الجرح نظيفاً وجافاً. سيحكّ ويصيبه تنميل مع التئام الأعصاب، وقد يستمر أشهراً. أخبري أحداً إن سال منه شيء أو اتسع الاحمرار أو جاءتك حرارة.',
    source: ppCaesareanSource,
    kind: PpBirthKind.caesarean,
  ),
  PpCard(
    titleEn: 'Driving and lifting after a caesarean',
    titleAr: 'القيادة والرفع بعد القيصرية',
    bodyEn: 'Do not drive until you can brake hard without pain, and check your insurance. Lift nothing heavier than the baby at first, and nothing heavy for about six weeks.',
    bodyAr: 'لا تقودي حتى تستطيعي الضغط على الفرامل بقوة دون ألم، وتأكدي من تأمينك. لا ترفعي أثقل من الطفل في البداية، ولا شيئاً ثقيلاً نحو ستة أسابيع.',
    source: ppCaesareanSource,
    kind: PpBirthKind.caesarean,
  ),
  PpCard(
    titleEn: 'Bleeding: what is normal',
    titleAr: 'النزيف: ما هو طبيعي',
    bodyEn: 'Heavy and red at first, then brownish, then lighter, over two to six weeks. It can be redder while you feed, because feeding makes the womb contract.',
    bodyAr: 'غزير وأحمر في البداية، ثم بني، ثم أخف، على مدى أسبوعين إلى ستة. وقد يعود أحمر أثناء الرضاعة، لأن الرضاعة تجعل الرحم ينقبض.',
    source: ppBodySource,
  ),
  PpCard(
    titleEn: 'Bleeding that is too much',
    titleAr: 'نزيف أكثر من اللازم',
    bodyEn: 'Soaking more than one pad an hour, passing large clots, or feeling faint and cold means call an ambulance. Do not wait to see whether it settles.',

    bodyAr: 'تبليل أكثر من فوطة في الساعة، أو خروج جلطات كبيرة، أو دوار وبرد: اتصلي بالإسعاف. لا تنتظري لتعرفي إن كان سيهدأ.',

    source: ppBodySource,
    urgency: PpUrgency.now,
  ),
  PpCard(
    titleEn: 'Afterpains',
    titleAr: 'آلام ما بعد الولادة',
    bodyEn: 'The womb contracting back feels like strong period pain, worst for the first few days and worse while you feed. It eases, and a painkiller helps.',
    bodyAr: 'انقباض الرحم ليعود إلى حجمه يشبه مغص دورة قوياً، وأشده في الأيام الأولى وأثناء الرضاعة. يخف، والمسكن يساعد.',
    source: ppBodySource,
  ),
  PpCard(
    titleEn: 'The first bowel movement',
    titleAr: 'أول إخراج',
    bodyEn: 'A few days without one is normal, and you will not break your stitches. Eat fruit, vegetables and wholemeal bread, drink water, and do not strain.',
    bodyAr: 'مرور أيام دون إخراج أمر معتاد، ولن تتفتق الغرز. كلي فاكهة وخضاراً وخبزاً كاملاً، واشربي ماء، ولا تدفعي بقوة.',
    source: ppBodySource,
  ),
  PpCard(
    titleEn: 'Piles',
    titleAr: 'البواسير',
    bodyEn: 'Very common after a birth, and they usually settle within days or weeks. Fibre, water and not straining do most of the work; a pharmacist can add a cream.',
    bodyAr: 'شائعة جداً بعد الولادة، وتهدأ عادة في أيام أو أسابيع. الألياف والماء وعدم الدفع تفعل معظم العمل، ويمكن للصيدلي أن يضيف مرهماً.',
    source: ppBodySource,
  ),
  PpCard(
    titleEn: 'Leaking urine',
    titleAr: 'تسريب البول',
    bodyEn: 'Leaking when you laugh, cough or move suddenly is common. Pelvic floor exercises help, and if they do not, say so at the six-week check for a physiotherapy referral.',
    bodyAr: 'التسريب عند الضحك أو السعال أو الحركة المفاجئة شائع. تمارين قاع الحوض تساعد، وإن لم تساعد فقولي ذلك في فحص الستة أسابيع لتحالي إلى علاج طبيعي.',
    source: ppBodySource,
  ),
  PpCard(
    titleEn: 'The pelvic floor',
    titleAr: 'قاع الحوض',
    bodyEn: 'Squeeze as if stopping wind and urine. Long squeezes: hold as long as you can, up to 10 seconds. Short squeezes: let go straight away. Build up to 10 of each, at least 3 times a day.',
    bodyAr: 'اقبضي كأنك توقفين الريح والبول. القبضة الطويلة: أمسكي بقدر ما تستطيعين، حتى 10 ثوانٍ. والقصيرة: أرخي فوراً. واجعلي هدفك 10 من كل نوع، ثلاث مرات يومياً على الأقل.',
    source: ppPostPregnancyBodySource,
  ),
  PpCard(
    titleEn: 'A gap in the abdominal muscles',
    titleAr: 'فرجة عضلات البطن',
    bodyEn: 'The muscles down the middle of the belly separate in pregnancy, usually by about two fingers. Deep stomach muscle exercises and standing tall help, and it usually closes by eight weeks.',
    bodyAr: 'تنفرج عضلات وسط البطن في الحمل، بنحو إصبعين عادة. وتمارين عضلات البطن العميقة والوقفة المستقيمة تساعد، وتعود غالباً في ثمانية أسابيع.',
    source: ppPostPregnancyBodySource,
  ),
  PpCard(
    titleEn: 'Hair',
    titleAr: 'الشعر',
    bodyEn: 'The shedding starts at about three months, is hormonal, and grows back. It is not a deficiency, and it does not need a supplement.',
    bodyAr: 'يبدأ التساقط في الشهر الثالث تقريباً، وهو هرموني، ويعود ينمو. ليس نقصاً، ولا يحتاج مكملاً.',
    source: ppBodySource,
  ),
  PpCard(
    titleEn: 'Losing weight while you breastfeed',
    titleAr: 'إنقاص الوزن مع الرضاعة',
    bodyEn: 'Healthy eating and moderate exercise, like a brisk walk for 30 minutes a day, will not affect the quality or quantity of your breast milk.',
    bodyAr: 'الأكل الصحي والحركة المعتدلة، كالمشي السريع نصف ساعة يومياً، لا تؤثر على جودة حليبك ولا على كميته.',
    source: ppFitSource,
  ),
  PpCard(
    titleEn: 'Joints that are still soft',
    titleAr: 'مفاصل ما زالت طرية',
    bodyEn: 'The hormone that loosened your joints in pregnancy stays for weeks. Bend your knees to lift, and do not twist while carrying the baby.',
    bodyAr: 'الهرمون الذي أرخى مفاصلك في الحمل يبقى أسابيع. اثني ركبتيك عند الرفع، ولا تلوي جسمك وأنت تحملين الطفل.',
    source: ppBodySource,
  ),
  PpCard(
    titleEn: 'Sex again',
    titleAr: 'العودة إلى العلاقة',
    bodyEn: 'Six weeks is a healing marker, not a green light. Pain, dryness and fear are common and treatable. Wait until you want to, and say so if it hurts.',
    bodyAr: 'ستة أسابيع علامة شفاء لا إشارة انطلاق. الألم والجفاف والخوف شائعة وعلاجها ممكن. انتظري حتى ترغبي، وقولي إن كان مؤلماً.',
    source: ppBodySource,
  ),
  PpCard(
    titleEn: 'Tiredness that sleep does not fix',
    titleAr: 'تعب لا يصلحه النوم',
    bodyEn: 'Waking exhausted after a full stretch, or feeling nothing at all, is worth saying at the six-week check rather than waiting for it to pass.',
    bodyAr: 'الاستيقاظ منهكة بعد نوم كامل، أو عدم الشعور بشيء، يستحق الذكر في فحص الستة أسابيع بدل انتظار زواله.',
    source: ppNiceMentalSource,
  ),
];

/// The recovery cards that apply to [kind]. [PpBirthKind.any] means no choice
/// has been made yet, and then every card is shown rather than a guess.
List<PpCard> ppRecoveryFor(PpBirthKind? kind) {
  if (kind == null || kind == PpBirthKind.any) return ppRecoveryCards;
  return ppRecoveryCards
      .where((card) => card.kind == PpBirthKind.any || card.kind == kind)
      .toList();
}
