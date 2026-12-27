/// The baby's appointments and vaccinations, counted from the birth date.
///
/// The schedule is England's, and the page says so in words rather than letting
/// a list of dates look universal. A country the app does not carry gets an
/// honest sentence and the person who can tell her, not an invented schedule:
/// a wrong date for a heel prick or a first vaccination is exactly the kind of
/// confident mistake this app must not make.
library;

import 'postpartum_models.dart';
import 'postpartum_sources.dart';

/// Which country's schedule a page is showing.
enum PpCountry { england, other }

/// The appointments England offers, in the order they come.
const List<PpAppointment> ppEnglandAppointments = [
  PpAppointment(
    id: 'newborn_exam',
    labelEn: 'The newborn physical examination',
    labelAr: 'فحص المولود الجسدي',
    fromDay: 0,
    toDay: 3,
    noteEn: 'Within 72 hours of the birth. Eyes, heart, hips, and the testicles in boys.',
    noteAr: 'خلال 72 ساعة من الولادة. العينان والقلب والوركان والخصيتان للصبي.',
    source: ppReviewsSource,
  ),
  PpAppointment(
    id: 'heel_prick',
    labelEn: 'The heel prick (blood spot) test',
    labelAr: 'وخز الكعب (بقعة الدم)',
    fromDay: 5,
    toDay: 8,
    noteEn: 'Usually on day five. It screens for rare conditions including cystic fibrosis and sickle cell disease.',
    noteAr: 'عادة في اليوم الخامس. يفحص حالات نادرة منها التليف الكيسي وفقر الدم المنجلي.',
    source: ppReviewsSource,
  ),
  PpAppointment(
    id: 'hearing',
    labelEn: 'The newborn hearing test',
    labelAr: 'فحص سمع المولود',
    fromDay: 0,
    toDay: 28,
    noteEn: 'Soon after birth, often before you leave hospital, otherwise in the first weeks.',
    noteAr: 'قريباً من الولادة، غالباً قبل خروجك من المستشفى، وإلا في الأسابيع الأولى.',
    source: ppReviewsSource,
  ),
  PpAppointment(
    id: 'new_baby_review',
    labelEn: 'The health visitor\'s new baby review',
    labelAr: 'مراجعة زائرة الصحة للمولود',
    fromDay: 10,
    toDay: 14,
    noteEn: 'Safe sleep, feeding, vaccinations and how you are adjusting.',
    noteAr: 'النوم الآمن، والرضاعة، والتطعيمات، وكيف تتأقلمين.',
    source: ppReviewsSource,
  ),
  PpAppointment(
    id: 'six_week_baby',
    labelEn: 'The six-to-eight-week baby check',
    labelAr: 'فحص الطفل في الستة إلى الثمانية أسابيع',
    fromDay: 42,
    toDay: 56,
    noteEn: 'Usually with a GP: eyes, heart, hips, and weight, length and head measured.',
    noteAr: 'عادة عند الطبيب: العينان والقلب والوركان، وقياس الوزن والطول ومحيط الرأس.',
    source: ppReviewsSource,
  ),
  PpAppointment(
    id: 'six_week_mother',
    labelEn: 'Your own six-to-eight-week check',
    labelAr: 'فحصك أنت في الستة إلى الثمانية أسابيع',
    fromDay: 42,
    toDay: 56,
    noteEn: 'Your mood, your bleeding, your wound, the pelvic floor and contraception.',
    noteAr: 'مزاجك، ونزيفك، وجرحك، وقاع الحوض، ومنع الحمل.',
    source: ppReviewsSource,
  ),
];

/// The vaccinations England offers in the first years, with the age in days.
const List<PpVaccine> ppEnglandVaccines = [
  PpVaccine(
    id: 'v8',
    atDay: 56,
    labelEn: '8 weeks: 6-in-1 (1st), rotavirus (1st), MenB (1st)',
    labelAr: 'الأسبوع 8: السداسي (الأول)، الروتا (الأول)، المكورات B (الأول)',
    source: ppVaccineSource,
  ),
  PpVaccine(
    id: 'v12',
    atDay: 84,
    labelEn: '12 weeks: 6-in-1 (2nd), MenB (2nd), rotavirus (2nd)',
    labelAr: 'الأسبوع 12: السداسي (الثاني)، المكورات B (الثاني)، الروتا (الثاني)',
    source: ppVaccineSource,
  ),
  PpVaccine(
    id: 'v16',
    atDay: 112,
    labelEn: '16 weeks: 6-in-1 (3rd), pneumococcal (1st)',
    labelAr: 'الأسبوع 16: السداسي (الثالث)، المكورات الرئوية (الأول)',
    source: ppVaccineSource,
  ),
  PpVaccine(
    id: 'v1y',
    atDay: 365,
    labelEn: '1 year: MMRV (1st), pneumococcal (2nd), MenB (3rd)',
    labelAr: 'سنة: MMRV (الأول)، المكورات الرئوية (الثاني)، المكورات B (الثالث)',
    source: ppVaccineSource,
  ),
  PpVaccine(
    id: 'v18m',
    atDay: 548,
    labelEn: '18 months: 6-in-1 (4th), MMRV (second dose)',
    labelAr: '18 شهراً: السداسي (الرابع)، MMRV (الجرعة الثانية)',
    source: ppVaccineSource,
  ),
  PpVaccine(
    id: 'v3y',
    atDay: 1217,
    labelEn: '3 years and 4 months: pre-school booster and MMRV',
    labelAr: 'ثلاث سنوات وأربعة أشهر: جرعة ما قبل المدرسة وMMRV',
    source: ppVaccineSource,
  ),
];

/// Where an appointment is, relative to [today].
enum PpWhen { passed, now, coming }

PpWhen ppWhenFor(PpAppointment appointment, DateTime birthDate, DateTime today) {
  final from = appointment.opensOn(birthDate);
  final to = appointment.closesOn(birthDate);
  final day = DateTime(today.year, today.month, today.day);
  if (day.isAfter(to)) return PpWhen.passed;
  if (day.isBefore(from)) return PpWhen.coming;
  return PpWhen.now;
}

PpWhen ppWhenForVaccine(PpVaccine vaccine, DateTime birthDate, DateTime today) {
  final due = vaccine.dueOn(birthDate);
  final day = DateTime(today.year, today.month, today.day);
  if (day.isAfter(due)) return PpWhen.passed;
  if (day.isBefore(due)) return PpWhen.coming;
  return PpWhen.now;
}
