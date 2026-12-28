/// Where every postpartum claim in this app comes from, and the day it was
/// read there.
///
/// One file, so a page that cites a body and a card that cites the same body
/// cannot drift apart, and so the day the whole track was last checked against
/// its sources is written once. Every URL below was opened on 27 December 2026;
/// the pages that carry their own review date say so on the card.
library;

import '../../spec.dart';

/// The day the postpartum sources were last read.
const String ppCheckedEn = '27 Dec 2026';
const String ppCheckedAr = '27 ديسمبر 2026';

/// The English guidance this track follows. It is England's, and the screens
/// say so where it matters: the appointments, the vaccinations and the number
/// to call.
/// The body page moved. It used to sit under after-the-birth/, which now
/// returns not found; the same page with the same sections - stitches, bladder
/// control, piles, bleeding, breasts, tummy, the serious-signs table - lives one
/// level up. Re-citing is the whole change for the cards whose claims are on it.
const Source ppBodySource = Source(
  'NHS · Your body after the birth',
  'https://www.nhs.uk/pregnancy/labour-and-birth/your-body/',
  labelAr: 'الصحة البريطانية · جسمك بعد الولادة',
);

/// The other half of the same subject: the separated stomach muscles, the
/// pelvic floor, and the back. It is where the two-finger gap is written down
/// in the source's own numbers.
const Source ppPostPregnancyBodySource = Source(
  'NHS · Your post-pregnancy body',
  'https://www.nhs.uk/baby/support-and-services/your-post-pregnancy-body/',
  labelAr: 'الصحة البريطانية · جسمك بعد الحمل',
);

/// The page that says the opposite of what the weight card used to say:
/// losing weight by healthy eating and moderate exercise "will not affect the
/// quality or quantity of your breast milk". The card told her restricting
/// food lowers her milk, which is not what the source says and is the sort of
/// sentence that makes an app feel like it is scolding her.
const Source ppFitSource = Source(
  'NHS · Keeping fit and healthy with a baby',
  'https://www.nhs.uk/baby/support-and-services/keeping-fit-and-healthy-with-a-baby/',
  labelAr: 'الصحة البريطانية · اللياقة والصحة مع طفل',
);

/// Tommy's first six weeks, read for the things the NHS body page does not
/// carry. It gives the night sweats a number - up to 1 in 3 - and names the
/// hormone as the cause rather than the fluid of pregnancy.
const Source ppTommysBodySource = Source(
  'Tommy\'s · Your body after the birth',
  'https://www.tommys.org/pregnancy-information/after-birth/your-body-after-birth',
  labelAr: 'توميز · جسمك بعد الولادة',
);

const Source ppCaesareanSource = Source(
  'NHS · Caesarean section: recovery',
  'https://www.nhs.uk/conditions/caesarean-section/recovery/',
  labelAr: 'الصحة البريطانية · التعافي بعد القيصرية',
);

const Source ppFeedingSource = Source(
  'NHS · Breastfeeding and bottle feeding',
  'https://www.nhs.uk/conditions/baby/breastfeeding-and-bottle-feeding/',
  labelAr: 'الصحة البريطانية · الرضاعة الطبيعية والصناعية',
);

/// The page that answers the question every mother asks in the first
/// fortnight, in the words the app uses: six heavy wet nappies from day five,
/// swallowing that can be heard, a baby who comes off the breast satisfied.
const Source ppEnoughMilkSource = Source(
  'NHS · Is my baby getting enough milk?',
  'https://www.nhs.uk/baby/breastfeeding-and-bottle-feeding/breastfeeding-problems/enough-milk/',
  labelAr: 'الصحة البريطانية · هل يأخذ طفلي كفايته من الحليب؟',
);

const Source ppNewbornSource = Source(
  'NHS · Caring for a newborn',
  'https://www.nhs.uk/conditions/baby/caring-for-a-newborn/',
  labelAr: 'الصحة البريطانية · رعاية المولود',
);

const Source ppReviewsSource = Source(
  'NHS · Your baby\'s health and development reviews',
  'https://www.nhs.uk/conditions/baby/babys-development/height-weight-and-reviews/baby-reviews/',
  labelAr: 'الصحة البريطانية · مواعيد متابعة الطفل',
);

const Source ppVaccineSource = Source(
  'NHS · Vaccinations and when to have them',
  'https://www.nhs.uk/vaccinations/nhs-vaccinations-and-when-to-have-them/',
  labelAr: 'الصحة البريطانية · التطعيمات ومواعيدها',
);

const Source ppDepressionSource = Source(
  'NHS · Postnatal depression',
  'https://www.nhs.uk/mental-health/conditions/post-natal-depression/',
  labelAr: 'الصحة البريطانية · اكتئاب ما بعد الولادة',
);

const Source ppPsychosisSource = Source(
  'NHS · Postpartum psychosis',
  'https://www.nhs.uk/mental-health/conditions/post-partum-psychosis/',
  labelAr: 'الصحة البريطانية · ذهان ما بعد الولادة',
);

const Source ppNiceMentalSource = Source(
  'NICE CG192 · Antenatal and postnatal mental health',
  'https://www.nice.org.uk/guidance/cg192',
  labelAr: 'المعهد الوطني للصحة · الصحة النفسية قبل الولادة وبعدها',
);

const Source ppSepsisSource = Source(
  'NHS · Sepsis',
  'https://www.nhs.uk/conditions/sepsis/',
  labelAr: 'الصحة البريطانية · تعفن الدم',
);

const Source ppPreEclampsiaSource = Source(
  'NHS · Pre-eclampsia',
  'https://www.nhs.uk/conditions/pre-eclampsia/',
  labelAr: 'الصحة البريطانية · تسمم الحمل',
);

const Source ppDvtSource = Source(
  'NHS · DVT (deep vein thrombosis)',
  'https://www.nhs.uk/conditions/deep-vein-thrombosis-dvt/',
  labelAr: 'الصحة البريطانية · الجلطة الوريدية العميقة',
);

/// The sources a page can name in its footer, in the order they are read.
const List<Source> ppSourceList = [
  ppBodySource,
  ppCaesareanSource,
  ppFeedingSource,
  ppEnoughMilkSource,
  ppNewbornSource,
  ppReviewsSource,
  ppVaccineSource,
  ppDepressionSource,
  ppPsychosisSource,
  ppNiceMentalSource,
  ppSepsisSource,
  ppPreEclampsiaSource,
  ppDvtSource,
];
