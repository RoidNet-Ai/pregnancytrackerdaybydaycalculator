import '../spec.dart';

/// The food safety list, read against its sources on the date below.
///
/// Every row carries the body it comes from. The two pages are the NHS "Foods
/// to avoid in pregnancy" page and Tommy's equivalent, both read on
/// [foodsReviewedOn]; nothing here is written from general knowledge, and a row
/// that the two bodies phrase differently says so in its own sentence rather
/// than picking one silently.
const _nhs = Source(
  'NHS: foods to avoid in pregnancy',
  'https://www.nhs.uk/pregnancy/keeping-well/foods-to-avoid/',
  labelAr: 'هيئة الصحة البريطانية: أطعمة تُتجنب في الحمل',
);

const _tommys = Source(
  "Tommy's: foods to avoid in pregnancy",
  'https://www.tommys.org/pregnancy-information/im-pregnant/nutrition-in-pregnancy/foods-avoid-pregnancy',
  labelAr: 'توميز: أطعمة تُتجنب في الحمل',
);

final foodsReviewedOn = DateTime(2026, 12, 20);

const foodLibrary = <FoodEntry>[
  FoodEntry(
    nameEn: 'Unpasteurised milk and dairy',
    nameAr: 'حليب ومنتجات ألبان غير مبسترة',
    status: FoodStatus.avoid,
    noteEn:
        'Milk, cream, yoghurt, butter and ice cream made from unpasteurised milk can carry listeria; buy the pasteurised ones.',
    noteAr:
        'الحليب والقشدة والزبادي والزبدة والمثلجات المصنوعة من حليب غير مبستر قد تحمل الليستيريا؛ اشتري المبستر منها.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Soft ripened cheese with a white rind',
    nameAr: 'أجبان طرية بقشرة بيضاء (بري، كامامبير، شيفر)',
    status: FoodStatus.cook,
    noteEn:
        'Brie, camembert and chevre are safe only when cooked until steaming hot, pasteurised or not.',
    noteAr:
        'البري والكامامبير والشيفر لا تؤكل إلا مطهوة حتى يتصاعد منها البخار، سواء كانت مبسترة أم لا.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Soft blue-veined cheese',
    nameAr: 'أجبان زرقاء طرية (الدنماركي الأزرق، الغورغونزولا، الروكفور)',
    status: FoodStatus.cook,
    noteEn:
        'Danish blue, gorgonzola and roquefort are safe only when cooked until steaming hot.',
    noteAr:
        'الجبن الأزرق الدنماركي والغورغونزولا والروكفور لا تؤكل إلا مطهوة حتى يتصاعد منها البخار.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Soft cheese made from unpasteurised milk',
    nameAr: 'جبن طري من حليب غير مبستر',
    status: FoodStatus.cook,
    noteEn:
        'Any food made from unpasteurised milk, including soft ripened goats cheese, must be thoroughly cooked.',
    noteAr:
        'أي طعام من حليب غير مبستر، ومنه جبن الماعز الطري، يجب أن يُطهى جيداً قبل الأكل.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Pre-packaged sandwiches and salads',
    nameAr: 'ساندويتشات وسلطات معبأة مسبقاً',
    status: FoodStatus.check,
    noteEn:
        'The NHS repeats this rule in four sections, so it is one row here: keep them chilled and eat before the use-by date, whatever the filling.',
    noteAr:
        'تكرر هيئة الصحة البريطانية هذه القاعدة في أربعة أقسام، فهي صف واحد هنا: أبقيها مبردة وكُلها قبل تاريخ الانتهاء، أياً كان الحشو.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Raw or undercooked meat',
    nameAr: 'لحم نيء أو غير مطهو جيداً',
    status: FoodStatus.avoid,
    noteEn:
        'Meat should have no trace of pink or blood after cooking; raw and undercooked meat can carry toxoplasma.',
    noteAr:
        'لا يبقى في اللحم أثر للون الوردي أو الدم بعد الطهو؛ واللحم النيء أو غير المطهو جيداً قد يحمل المقوسة.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Liver and liver products',
    nameAr: 'الكبد ومنتجات الكبد',
    status: FoodStatus.avoid,
    noteEn:
        'Liver is very high in vitamin A, and too much vitamin A can harm a developing baby.',
    noteAr:
        'الكبد غني جداً بفيتامين أ، وزيادته قد تضر الجنين.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Game: goose, partridge, pheasant, venison',
    nameAr: 'لحوم الصيد: الإوز والحجل والتدرج والغزال',
    status: FoodStatus.avoid,
    noteEn:
        'Game may carry lead shot and is often hung; the NHS lists it among the foods to avoid.',
    noteAr:
        'لحوم الصيد قد تحمل رصاص الطلقات وتُعلّق مدة طويلة؛ وتذكرها هيئة الصحة البريطانية ضمن ما يُتجنب.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Rolled joints of meat',
    nameAr: 'قطع اللحم الملفوفة',
    status: FoodStatus.cook,
    noteEn:
        'A rolled joint has to be cooked all the way through, not just on the outside.',
    noteAr:
        'القطعة الملفوفة يجب أن تُطهى حتى عمقها، لا من الخارج فقط.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Cold cured meats: salami, pepperoni, chorizo, prosciutto',
    nameAr: 'لحوم مملحة باردة: السلامي والبيبروني والتشوريزو والبروشوتو',
    status: FoodStatus.cook,
    noteEn:
        'Cured meats are safe once cooked until steaming hot; cold they can carry toxoplasma and listeria.',
    noteAr:
        'اللحوم المملحة تصبح آمنة إذا طُهيت حتى يتصاعد منها البخار؛ وباردة قد تحمل المقوسة والليستيريا.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Cold pre-cooked meats: ham, chicken',
    nameAr: 'لحوم مطهوة مسبقاً وتؤكل باردة: الهام والدجاج',
    status: FoodStatus.check,
    noteEn:
        'Keep them chilled and eat them before the use-by date; the NHS puts them among foods to be careful with, not to avoid.',
    noteAr:
        'أبقيها مبردة وكُلها قبل تاريخ الانتهاء؛ وتضعها هيئة الصحة البريطانية في ما يُحذر منه لا في ما يُتجنب.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Meat pate',
    nameAr: 'باتيه اللحم',
    status: FoodStatus.check,
    noteEn:
        'The NHS says keep it chilled and eat it before the use-by date; Tommy\'s says avoid pate altogether, so this row carries both rather than choosing.',
    noteAr:
        'تقول هيئة الصحة البريطانية أبقيه مبرداً وكُله قبل تاريخ الانتهاء؛ وتقول توميز تجنب الباتيه كله، فهذا الصف يحمل القولين ولا يختار أحدهما.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Hen eggs without the British Lion stamp',
    nameAr: 'بيض دجاج بلا ختم الأسد البريطاني',
    status: FoodStatus.avoid,
    noteEn:
        'Eggs that are not British Lion stamped, or not produced under the Laid in Britain scheme, should be avoided unless cooked thoroughly.',
    noteAr:
        'البيض غير المختوم بختم الأسد البريطاني، أو غير المنتج وفق مخطط Laid in Britain، يُتجنب ما لم يُطهَ جيداً.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Raw or undercooked goose, duck and quail eggs',
    nameAr: 'بيض الإوز والبط والسمان نيئاً أو غير مطهو',
    status: FoodStatus.avoid,
    noteEn:
        'These are not covered by the British Lion scheme, so they have to be cooked thoroughly.',
    noteAr:
        'هذه ليست مشمولة بختم الأسد البريطاني، لذلك يجب طهوها جيداً.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Raw fish and raw shellfish',
    nameAr: 'سمك ومحار نيء',
    status: FoodStatus.avoid,
    noteEn:
        'Raw fish and raw shellfish can carry parasites and bacteria; the NHS lists them among foods to avoid.',
    noteAr:
        'السمك النيء والمحار النيء قد يحملان طفيليات وبكتيريا؛ وتذكرهما هيئة الصحة البريطانية ضمن ما يُتجنب.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Sushi made with raw fish',
    nameAr: 'سوشي بسمك نيء',
    status: FoodStatus.avoid,
    noteEn:
        'Sushi with raw fish is on the avoid list even if the fish was previously frozen.',
    noteAr:
        'السوشي بالسمك النيء في قائمة التجنب حتى لو كان السمك قد جُمّد سابقاً.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Swordfish',
    nameAr: 'سمك أبو سيف',
    status: FoodStatus.avoid,
    noteEn:
        'Swordfish is on the NHS avoid list for pregnancy, with shark and marlin.',
    noteAr:
        'سمك أبو سيف في قائمة التجنب لدى هيئة الصحة البريطانية، ومعه القرش والمارلين.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Shark',
    nameAr: 'سمك القرش',
    status: FoodStatus.avoid,
    noteEn: 'Shark is on the NHS avoid list for pregnancy.',
    noteAr: 'سمك القرش في قائمة التجنب في الحمل لدى هيئة الصحة البريطانية.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Marlin',
    nameAr: 'سمك المارلين',
    status: FoodStatus.avoid,
    noteEn: 'Marlin is on the NHS avoid list for pregnancy.',
    noteAr: 'سمك المارلين في قائمة التجنب في الحمل لدى هيئة الصحة البريطانية.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Tuna',
    nameAr: 'التونة',
    status: FoodStatus.limit,
    noteEn:
        'No more than 4 medium cans or 2 tuna steaks a week, because of the mercury in it.',
    noteAr:
        'لا أكثر من أربع علب وسط أو شريحتين من التونة في الأسبوع، بسبب الزئبق فيها.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Oily fish: salmon, trout, mackerel, sardines, herring',
    nameAr: 'أسماك دهنية: السلمون والتراوت والإسقمري والسردين والرنجة',
    status: FoodStatus.limit,
    noteEn:
        'No more than 2 portions a week, and the NHS counts fresh and tinned together.',
    noteAr:
        'لا أكثر من حصتين في الأسبوع، وتحتسب هيئة الصحة البريطانية الطازج والمعلب معاً.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Cold-smoked and cured fish, like smoked salmon',
    nameAr: 'سمك مدخن ومملح بارد، مثل السلمون المدخن',
    status: FoodStatus.cook,
    noteEn:
        'Smoked salmon and other cold-smoked fish must be cooked until steaming hot before eating.',
    noteAr:
        'السلمون المدخن وغيره من السمك المدخن البارد يجب طهوه حتى يتصاعد منه البخار قبل الأكل.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Cold pre-cooked prawns',
    nameAr: 'جمبري مطهو مسبقاً ويؤكل بارداً',
    status: FoodStatus.cook,
    noteEn:
        'Ready-to-eat cold prawns have to be cooked until steaming hot before you eat them.',
    noteAr:
        'الجمبري الجاهز البارد يجب طهوه حتى يتصاعد منه البخار قبل الأكل.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Caffeine',
    nameAr: 'الكافيين',
    status: FoodStatus.limit,
    noteEn:
        'No more than 200 mg a day: about 2 mugs of instant coffee, or 2 to 3 cups of tea, or 1 filter coffee.',
    noteAr:
        'لا أكثر من 200 ملغ في اليوم: نحو كوبين كبيرين من القهوة سريعة التحضير، أو كوبين إلى ثلاثة أكواب شاي، أو قهوة مفلترة واحدة.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Herbal teas: peppermint, chamomile',
    nameAr: 'شاي الأعشاب: النعناع والبابونج',
    status: FoodStatus.limit,
    noteEn: 'No more than 4 cups of herbal tea a day.',
    noteAr: 'لا أكثر من أربعة أكواب من شاي الأعشاب في اليوم.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Herbal teas containing liquorice root',
    nameAr: 'شاي أعشاب يحتوي جذر عرق السوس',
    status: FoodStatus.avoid,
    noteEn: 'Avoid herbal teas with liquorice root in them.',
    noteAr: 'تجنبي شاي الأعشاب الذي يحتوي جذر عرق السوس.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Alcohol',
    nameAr: 'الكحول',
    status: FoodStatus.avoid,
    noteEn:
        'The NHS advice is not to drink alcohol at all while pregnant or trying to conceive.',
    noteAr:
        'نصيحة هيئة الصحة البريطانية ألا تشربي الكحول إطلاقاً في الحمل أو عند محاولة الحمل.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Unwashed salad vegetables',
    nameAr: 'خضار السلطة غير المغسولة',
    status: FoodStatus.check,
    noteEn:
        'Wash salad vegetables such as lettuce and tomatoes thoroughly before eating them.',
    noteAr:
        'اغسلي خضار السلطة مثل الخس والطماطم جيداً قبل الأكل.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Enoki mushrooms',
    nameAr: 'عيش الغراب إنوكي',
    status: FoodStatus.cook,
    noteEn: 'Enoki mushrooms have to be cooked thoroughly before eating.',
    noteAr: 'عيش الغراب إنوكي يجب طهوه جيداً قبل الأكل.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Pre-packaged and pre-cut fruit, like melon',
    nameAr: 'فواكه معبأة ومقطعة مسبقاً، مثل البطيخ',
    status: FoodStatus.check,
    noteEn: 'Keep it chilled and eat it before the use-by date.',
    noteAr: 'أبقيها مبردة وكُلها قبل تاريخ الانتهاء.',
    sources: [_nhs],
  ),
  FoodEntry(
    nameEn: 'Vegetable pate',
    nameAr: 'باتيه الخضار',
    status: FoodStatus.check,
    noteEn:
        'The NHS says keep it chilled and eat it before the use-by date; Tommy\'s puts all pate, vegetable included, on the avoid list, so this row carries both.',
    noteAr:
        'تقول هيئة الصحة البريطانية أبقيه مبرداً وكُله قبل تاريخ الانتهاء؛ وتضع توميز كل الباتيه، ومنه النباتي، في قائمة التجنب، فهذا الصف يحمل القولين.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Peanuts',
    nameAr: 'الفول السوداني',
    status: FoodStatus.fine,
    noteEn:
        'Not on the avoid list: both bodies say there is no need to avoid peanuts in pregnancy unless you are allergic to them.',
    noteAr:
        'ليس في قائمة التجنب: تقول الجهتان إنه لا حاجة لتجنب الفول السوداني في الحمل إلا إذا كانت لديك حساسية منه.',
    sources: [_nhs, _tommys],
  ),
  FoodEntry(
    nameEn: 'Cannabidiol (CBD)',
    nameAr: 'الكانابيديول (CBD)',
    status: FoodStatus.avoid,
    noteEn:
        'Tommy\'s advises avoiding CBD products in pregnancy; the NHS foods page does not cover it, so this row has one source and says so.',
    noteAr:
        'تنصح توميز بتجنب منتجات الكانابيديول في الحمل؛ ولا تغطيها صفحة هيئة الصحة البريطانية، فهذا الصف له مصدر واحد ويقول ذلك.',
    sources: [_tommys],
  ),
];
