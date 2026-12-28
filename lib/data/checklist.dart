/// The appointments and tests of a pregnancy, in the order they come, with the
/// weeks each one usually falls in written into its own label.
///
/// The weeks are the sources' weeks, not the old app's: the booking appointment
/// by 10 weeks, the dating scan at 11 to 14 and the anomaly scan at 18 to 20
/// are NICE NG201 (read 27 December 2026), and the appointments at 16, 25, 28,
/// 31, 34, 36, 38, 40 and 41 weeks are the NHS antenatal appointments page
/// (read the same day). The old list said 6 to 10 for booking and 8 to 14 for
/// the dating scan, and folded the third-trimester appointments into "every two
/// weeks", which is a cadence rather than an appointment anyone can write down.
/// A test compares every line with that source table, so an edit to one without
/// the other fails. Local practice differs by country and by hospital, so the
/// page says so at the top rather than letting a list read like a set of
/// instructions.
library;

enum Trimester { first, second, third }

class CheckItem {
  const CheckItem({
    required this.id,
    required this.trimester,
    required this.labelEn,
    required this.labelAr,
    this.bodyEn = '',
    this.bodyAr = '',
  });

  final String id;
  final Trimester trimester;
  final String labelEn;
  final String labelAr;

  /// The sentence a line needs when its weeks are not the whole story: where
  /// two sources set a window and one of them books later than the other, the
  /// line says both and says why, rather than printing one of them and letting
  /// a woman with the other decide she is late.
  final String bodyEn;
  final String bodyAr;

  String label(String lang) => lang == 'ar' ? labelAr : labelEn;
  String body(String lang) => lang == 'ar' ? bodyAr : bodyEn;
}

const List<CheckItem> prenatalChecklist = [
  CheckItem(id: 'booking', trimester: Trimester.first,
      labelEn: 'Booking appointment, by week 10',
      labelAr: 'موعد الحجز، بحلول الأسبوع 10'),
  CheckItem(id: 'earlyLabs', trimester: Trimester.first,
      labelEn: 'First blood tests: blood group, anaemia, infections',
      labelAr: 'أول تحاليل الدم: فصيلة الدم والأنيميا والالتهابات'),
  CheckItem(id: 'datingScan', trimester: Trimester.first,
      labelEn: 'Dating scan, weeks 11 to 14',
      labelAr: 'تصوير تحديد العمر، من الأسبوع 11 إلى 14'),
  CheckItem(id: 'ntScan', trimester: Trimester.first,
      labelEn: 'First-trimester screening if you choose it, weeks 11 to 14',
      labelAr: 'فحص الثلث الأول إن اخترتِه، من الأسبوع 11 إلى 14'),
  CheckItem(id: 'visit16', trimester: Trimester.second,
      labelEn: 'Appointment at 16 weeks',
      labelAr: 'موعد في الأسبوع 16'),
  CheckItem(id: 'tdap', trimester: Trimester.second,
      labelEn: 'Whooping cough vaccine, weeks 16 to 32',
      labelAr: 'لقاح السعال الديكي، من الأسبوع 16 إلى 32'),
  CheckItem(id: 'anatomyScan', trimester: Trimester.second,
      labelEn: 'The anomaly scan, from 18 weeks',
      labelAr: 'الفحص التشريحي، من الأسبوع 18',
      bodyEn: 'Offered from 18 weeks. NICE sets the window at 18 weeks and 0 '
          'days to 20 weeks and 6 days. The NHS books up to 21, so a 21-week '
          'date is not late.',
      bodyAr: 'يُعرض الفحص من الأسبوع 18. ويحدد المعهد الوطني للصحة والرعاية '
          'الممتازة نافذته من الأسبوع 18 إلى الأسبوع 20 و6 أيام. '
          'وتحجز الصحة البريطانية حتى الأسبوع 21. فموعد في الأسبوع 21 ليس متأخراً.'),
  CheckItem(id: 'glucose', trimester: Trimester.second,
      labelEn: 'Glucose test for gestational diabetes, weeks 24 to 28',
      labelAr: 'فحص سكري الحمل، من الأسبوع 24 إلى 28'),
  CheckItem(id: 'visit25', trimester: Trimester.second,
      labelEn: 'Appointment at 25 weeks, if this is your first baby',
      labelAr: 'موعد في الأسبوع 25، إن كان هذا حملك الأول'),
  CheckItem(id: 'rhogam', trimester: Trimester.second,
      labelEn: 'Anti-D injection if your blood is RhD negative, around week 28',
      labelAr: 'حقنة المضاد لعامل دي إن كان دمك سالب العامل الريسوسي، حول الأسبوع 28'),
  CheckItem(id: 'visit28', trimester: Trimester.second,
      labelEn: 'Appointment at 28 weeks: blood tests and a growth check',
      labelAr: 'موعد في الأسبوع 28: تحاليل دم وقياس نمو'),
  CheckItem(id: 'rsv', trimester: Trimester.second,
      labelEn: 'RSV vaccine, around week 28',
      labelAr: 'لقاح الفيروس المخلوي التنفسي، حول الأسبوع 28',
      bodyEn: 'It can be given from 28 weeks and at any point up to labour. It '
          'lowers the risk of severe bronchiolitis in the first six months by '
          'about 70 in 100.',
      bodyAr: 'من الأسبوع 28 يُعرض عليك، ويمكن أخذه في أي وقت حتى بدء المخاض. '
          'ويقلل خطر التهاب القصيبات الشديد في الأشهر الستة الأولى بنحو 70 من كل 100.'),
  CheckItem(id: 'visit31', trimester: Trimester.second,
      labelEn: 'Appointment at 31 weeks, if this is your first baby',
      labelAr: 'موعد في الأسبوع 31، إن كان هذا حملك الأول'),
  CheckItem(id: 'gbs', trimester: Trimester.second,
      labelEn: 'Group B strep: ask your midwife whether it is offered where you live',
      labelAr: 'العقديات من المجموعة ب: اسألي قابلتك إن كان الفحص متاحاً حيث تسكنين'),
  CheckItem(id: 'visit34', trimester: Trimester.third,
      labelEn: 'Appointment at 34 weeks',
      labelAr: 'موعد في الأسبوع 34'),
  CheckItem(id: 'visit36', trimester: Trimester.third,
      labelEn: 'Appointment at 36 weeks: the position of the baby',
      labelAr: 'موعد في الأسبوع 36: وضعية الجنين'),
  CheckItem(id: 'birthplan', trimester: Trimester.third,
      labelEn: 'Birth plan, hospital bag and the signs of labour by week 36',
      labelAr: 'خطة الولادة وحقيبة المستشفى وعلامات المخاض بحلول الأسبوع 36'),
  CheckItem(id: 'visit38', trimester: Trimester.third,
      labelEn: 'Appointment at 38 weeks',
      labelAr: 'موعد في الأسبوع 38'),
  CheckItem(id: 'visit40', trimester: Trimester.third,
      labelEn: 'Appointment at 40 weeks',
      labelAr: 'موعد في الأسبوع 40'),
  CheckItem(id: 'visit41', trimester: Trimester.third,
      labelEn: 'Appointment at 41 weeks',
      labelAr: 'موعد في الأسبوع 41'),
  CheckItem(id: 'kickcounts', trimester: Trimester.third,
      labelEn: 'Get to know your baby\'s movements from week 28',
      labelAr: 'تعرّفي على حركة جنينك من الأسبوع 28'),
];

/// The items of one trimester, in the order they were written.
List<CheckItem> checkItemsFor(Trimester trimester) =>
    prenatalChecklist.where((item) => item.trimester == trimester).toList();
