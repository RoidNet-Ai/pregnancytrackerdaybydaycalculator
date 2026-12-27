/// The appointments and tests of a pregnancy, in the order they come, with the
/// weeks each one usually falls in written into its own label.
///
/// Carried from the app that came before this one, whose checklist was the
/// screen people used to know what is next. The timing follows the common
/// schedule the old copy named; local practice differs by country and by
/// hospital, so the page says so at the top rather than letting a list read
/// like a set of instructions.
library;

enum Trimester { first, second, third }

class CheckItem {
  const CheckItem({
    required this.id,
    required this.trimester,
    required this.labelEn,
    required this.labelAr,
  });

  final String id;
  final Trimester trimester;
  final String labelEn;
  final String labelAr;

  String label(String lang) => lang == 'ar' ? labelAr : labelEn;
}

const List<CheckItem> prenatalChecklist = [
  CheckItem(id: 'booking', trimester: Trimester.first,
      labelEn: 'First prenatal (booking) visit, weeks 6-10',
      labelAr: 'أول زيارة متابعة للحمل، الأسابيع من 6 إلى 10'),
  CheckItem(id: 'earlyLabs', trimester: Trimester.first,
      labelEn: 'Early blood tests: blood type, anemia, infections (verify locally)',
      labelAr: 'تحاليل الدم الأولى: فصيلة الدم وفقر الدم والعدوى (تحققي محليا)'),
  CheckItem(id: 'datingScan', trimester: Trimester.first,
      labelEn: 'Dating ultrasound, weeks 8-14',
      labelAr: 'موجات تحديد عمر الحمل، الأسابيع من 8 إلى 14'),
  CheckItem(id: 'ntScan', trimester: Trimester.first,
      labelEn: 'Optional first-trimester screening (NT scan), weeks 11-14',
      labelAr: 'فحص الثلث الأول الاختياري (الشفافية القفوية)، الأسابيع من 11 إلى 14'),
  CheckItem(id: 'anatomyScan', trimester: Trimester.second,
      labelEn: 'Anatomy (mid-pregnancy) ultrasound, weeks 18-22',
      labelAr: 'الفحص التشريحي في منتصف الحمل، الأسابيع من 18 إلى 22'),
  CheckItem(id: 'glucose', trimester: Trimester.second,
      labelEn: 'Gestational diabetes glucose screening, weeks 24-28',
      labelAr: 'فحص سكري الحمل، الأسابيع من 24 إلى 28'),
  CheckItem(id: 'tdap', trimester: Trimester.second,
      labelEn: 'Tdap (whooping cough) vaccine, weeks 27-36 (CDC window; verify locally)',
      labelAr: 'لقاح السعال الديكي، الأسابيع من 27 إلى 36 (نافذة CDC؛ تحققي محليا)'),
  CheckItem(id: 'rhogam', trimester: Trimester.second,
      labelEn: 'Rh-negative only: anti-D injection around week 28 (verify)',
      labelAr: 'لأصحاب الدم السالب فقط: حقنة anti-D حول الأسبوع 28 (تحققي)'),
  CheckItem(id: 'visits2w', trimester: Trimester.third,
      labelEn: 'Visits every 2 weeks, weeks 28-36',
      labelAr: 'مواعيد كل أسبوعين، الأسابيع من 28 إلى 36'),
  CheckItem(id: 'gbs', trimester: Trimester.third,
      labelEn: 'Group B strep swab, weeks 36-38',
      labelAr: 'مسحة العقدية المجموعة B، الأسابيع من 36 إلى 38'),
  CheckItem(id: 'weekly', trimester: Trimester.third,
      labelEn: 'Weekly visits from week 36 until delivery',
      labelAr: 'مواعيد أسبوعية من الأسبوع 36 حتى الولادة'),
  CheckItem(id: 'birthplan', trimester: Trimester.third,
      labelEn: 'Discuss birth plan, hospital bag and labor signs by week 36',
      labelAr: 'ناقشي خطة الولادة وحقيبة المستشفى وعلامات المخاض قبل الأسبوع 36'),
  CheckItem(id: 'kickcounts', trimester: Trimester.third,
      labelEn: 'Daily kick counts from week 28',
      labelAr: 'عد الركلات يوميا من الأسبوع 28'),
];

/// The items of one trimester, in the order they were written.
List<CheckItem> checkItemsFor(Trimester trimester) =>
    prenatalChecklist.where((item) => item.trimester == trimester).toList();
