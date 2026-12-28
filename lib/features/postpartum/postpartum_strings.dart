/// The postpartum track's own words, in both languages.
///
/// These live here rather than in `core/l10n`: the shared chrome table is
/// written from one template into every app, and a key about lochia in it would
/// appear in front of a reader of a tax app. Nothing in this file is a
/// translation of the other: the Arabic is written from the fact, in the words
/// a midwife in Istanbul or Manchester would use, and then the English is set
/// beside it to check that the same facts survived.
library;

const Map<String, Map<String, String>> ppStrings = {
  // The hub
  'title': {'en': 'After the birth', 'ar': 'بعد الولادة'},
  'hub_note': {
    'en': 'The forty days, the recovery, the feeds, the mood and the baby\'s appointments. This half of the app stays with you after the birth.',
    'ar': 'الأربعون يوماً، والتعافي، وسجل الرضعات، والمزاج، ومواعيد الطفل. هذا النصف من التطبيق يبقى معك بعد الولادة.',
  },
  'need_birth_date': {
    'en': 'Set the date of the birth and this half of the app counts the days, the weeks and the appointments for you.',
    'ar': 'حددي تاريخ الولادة ليحسب لك هذا القسم الأيام والأسابيع والمواعيد.',
  },
  'set_birth_date': {'en': 'Set the birth date', 'ar': 'حددي تاريخ الولادة'},
  'birth_date_is': {'en': 'Birth date', 'ar': 'تاريخ الولادة'},
  'day_of_forty': {'en': 'Day of the first forty', 'ar': 'اليوم من الأربعين'},
  'week_after_birth': {'en': 'Week {n} after the birth', 'ar': 'الأسبوع {n} بعد الولادة'},
  'before_birth': {
    'en': 'This date is still ahead. The forty days begin on the day of the birth.',
    'ar': 'هذا التاريخ لم يأت بعد. تبدأ الأربعون يوماً يوم الولادة.',
  },
  'past_forty': {
    'en': 'The first forty days are behind you. The recovery cards, the mood check and the baby\'s appointments still apply.',
    'ar': 'انتهت الأربعون يوماً. تبقى بطاقات التعافي وفحص المزاج ومواعيد الطفل.',
  },
  'days_since': {'en': 'days since the birth', 'ar': 'يوماً منذ الولادة'},

  // Sections
  'first_forty': {'en': 'The first forty days', 'ar': 'الأربعون يوماً الأولى'},
  'first_forty_note': {
    'en': 'One day at a time: what your body is doing, what is normal, what is not, and one thing to do.',
    'ar': 'يوماً بيوم: ما يفعله جسمك، وما هو طبيعي، وما ليس طبيعياً، وشيء واحد تفعلينه.',
  },
  'recovery': {'en': 'Recovery', 'ar': 'التعافي'},
  'recovery_note': {
    'en': 'Stitches, the caesarean wound, bleeding, the first days on the toilet, the pelvic floor, hair and weight.',
    'ar': 'الغرز، وجرح القيصرية، والنزيف، وأول أيام الحمام، وقاع الحوض، والشعر، والوزن.',
  },
  'feeding': {'en': 'Feeding log', 'ar': 'سجل الرضعات'},
  'feeding_note': {
    'en': 'Breast, bottle, expressed or mixed. The last 24 hours, and which side you used last.',
    'ar': 'من الثدي أو القارورة أو حليب مسحوب أو مختلط. آخر 24 ساعة، وآخر جهة أرضعت منها.',
  },
  'milk': {'en': 'Is the milk enough?', 'ar': 'هل الحليب يكفي؟'},
  'milk_note': {
    'en': 'What adequate intake looks like, measured by what can be counted rather than by crying.',
    'ar': 'كيف يبدو أخذ الطفل كفايته، بما يمكن عده لا بالبكاء.',
  },
  'mood': {'en': 'Mood', 'ar': 'المزاج'},
  'mood_note': {
    'en': 'A short check at two weeks and at six weeks, and a lighter one for any day.',
    'ar': 'فحص قصير في الأسبوعين الثاني والسادس، وفحص أخف لأي يوم.',
  },
  'danger': {'en': 'When to get help now', 'ar': 'متى تطلبين المساعدة فوراً'},
  'danger_note': {
    'en': 'The signs after a birth that mean call today, and the ones that mean call an ambulance.',
    'ar': 'العلامات بعد الولادة التي تعني اتصلي اليوم، والتي تعني اتصلي بالإسعاف.',
  },
  'baby': {'en': 'The baby\'s appointments', 'ar': 'مواعيد الطفل'},
  'baby_note': {
    'en': 'The newborn checks, the heel prick, the hearing test, the six-to-eight-week check and the vaccinations, counted from the birth date.',
    'ar': 'فحوص المولود، ووخز الكعب، وفحص السمع، وفحص الستة إلى ثمانية أسابيع، والتطعيمات، محسوبة من تاريخ الولادة.',
  },
  'baby_sleep': {'en': 'Sleep and feeding, week by week', 'ar': 'النوم والرضاعة أسبوعاً بأسبوع'},
  'baby_sleep_note': {
    'en': 'Brief, because at three in the morning the question is whether this is normal, not what to do about it.',
    'ar': 'باختصار، لأن السؤال في الثالثة فجراً هو: هل هذا طبيعي؟ لا: ماذا أفعل؟',
  },

  // Day page fields
  'your_body': {'en': 'What your body is doing', 'ar': 'ما يفعله جسمك'},
  'normal': {'en': 'What is normal', 'ar': 'ما هو طبيعي'},
  'not_normal': {'en': 'What is not normal', 'ar': 'ما ليس طبيعياً'},
  'one_thing': {'en': 'One thing today', 'ar': 'شيء واحد اليوم'},
  'day_n_of_40': {'en': 'Day', 'ar': 'اليوم'},
  'all_forty': {'en': 'All forty days', 'ar': 'الأربعون يوماً'},
  'today_in_forty': {'en': 'Today', 'ar': 'اليوم'},

  // Recovery
  'birth_kind': {'en': 'Which birth did you have?', 'ar': 'أي ولادة كانت؟'},
  'birth_any': {'en': 'Both kinds', 'ar': 'النوعان'},
  'birth_vaginal': {'en': 'Vaginal birth', 'ar': 'ولادة طبيعية'},
  'birth_caesarean': {'en': 'Caesarean', 'ar': 'قيصرية'},
  'birth_kind_note': {
    'en': 'The cards that differ by kind of birth are shown for the one you choose. The rest hold either way.',
    'ar': 'تُعرض البطاقات التي تختلف بحسب نوع الولادة للنوع الذي تختارينه. والباقي ينطبق في الحالتين.',
  },

  // Feeding log
  'log_feed': {'en': 'Log a feed', 'ar': 'سجلي رضعة'},
  'feed_kind': {'en': 'What kind of feed', 'ar': 'نوع الرضعة'},
  'kind_breast': {'en': 'Breast', 'ar': 'من الثدي'},
  'kind_bottle': {'en': 'Bottle', 'ar': 'قارورة'},
  'kind_expressed': {'en': 'Expressed milk', 'ar': 'حليب مسحوب'},
  'kind_mixed': {'en': 'Mixed', 'ar': 'مختلط'},
  'side': {'en': 'Which side', 'ar': 'أي جهة'},
  'side_left': {'en': 'Left', 'ar': 'اليسرى'},
  'side_right': {'en': 'Right', 'ar': 'اليمنى'},
  'side_both': {'en': 'Both', 'ar': 'الاثنتان'},
  'side_none': {'en': 'Not a breast feed', 'ar': 'ليست من الثدي'},
  'started': {'en': 'Start time', 'ar': 'وقت البداية'},
  'duration_min': {'en': 'Minutes', 'ar': 'الدقائق'},
  'note': {'en': 'A note', 'ar': 'ملاحظة'},
  'last_24h': {'en': 'The last 24 hours', 'ar': 'آخر 24 ساعة'},
  'feeds_count': {'en': 'Feeds', 'ar': 'الرضعات'},
  'total_time': {'en': 'Total time', 'ar': 'الوقت الكلي'},
  'longest_gap': {'en': 'Longest gap', 'ar': 'أطول فاصل'},
  'last_side': {'en': 'Last side used', 'ar': 'آخر جهة'},
  'last_feed_was': {'en': 'Last feed', 'ar': 'آخر رضعة'},
  'no_feeds': {'en': 'Nothing logged yet.', 'ar': 'لا رضعات مسجلة بعد.'},
  'nothing_logged_note': {
    'en': 'A feed is saved on this phone only. Nothing is uploaded.',
    'ar': 'تُحفظ الرضعة على هذا الهاتف فقط. لا يُرسل شيء.',
  },
  'no_gap': {'en': 'One feed only', 'ar': 'رضعة واحدة فقط'},
  'minutes': {'en': 'min', 'ar': 'دقيقة'},
  'delete_feed': {'en': 'Delete', 'ar': 'حذف'},
  'ago': {'en': 'ago', 'ar': 'مضت'},

  // Milk supply
  'milk_measured': {'en': 'What can be counted', 'ar': 'ما يمكن عده'},
  'milk_not_measured': {'en': 'What cannot be counted', 'ar': 'ما لا يمكن عده'},
  'milk_cannot_tell': {'en': 'What this app cannot tell you', 'ar': 'ما لا يستطيع التطبيق معرفته'},
  'milk_who': {'en': 'Who can tell you', 'ar': 'من يستطيع أن يخبرك'},

  // Mood
  'mood_check_2w': {'en': 'The two-week check', 'ar': 'فحص الأسبوعين'},
  'mood_check_6w': {'en': 'The six-week check', 'ar': 'فحص الستة أسابيع'},
  'mood_check_any': {'en': 'A check for any day', 'ar': 'فحص لأي يوم'},
  'mood_check_any_note': {
    'en': 'Three questions, a minute, and nothing saved unless you save it.',
    'ar': 'ثلاثة أسئلة، دقيقة واحدة، ولا يُحفظ شيء إلا إذا حفظته.',
  },
  'start_check': {'en': 'Start the check', 'ar': 'ابدئي الفحص'},
  'answer_0': {'en': 'Not at all', 'ar': 'أبداً'},
  'answer_1': {'en': 'Sometimes', 'ar': 'أحياناً'},
  'answer_2': {'en': 'Often', 'ar': 'كثيراً'},
  'answer_3': {'en': 'Almost always', 'ar': 'في معظم الوقت'},
  'mood_result': {'en': 'What this says', 'ar': 'ما تعنيه النتيجة'},
  'mood_none': {
    'en': 'Nothing here suggests you need to do anything. If that changes, the check is here any day.',
    'ar': 'لا شيء هنا يشير إلى أنك بحاجة لفعل شيء. وإن تغير ذلك، فالفحص موجود في أي يوم.',
  },
  'mood_soon': {
    'en': 'Your answers suggest you should speak to someone in the next few days: your midwife, health visitor or GP.',
    'ar': 'تشير إجاباتك إلى أنك بحاجة للحديث مع أحد في الأيام القليلة القادمة: قابلاتك أو زائرة الصحة أو طبيبتك.',
  },
  'mood_today': {
    'en': 'Your answers suggest you should speak to someone today. This is not a diagnosis, and it is not a reason to be ashamed: it is a reason to be seen.',
    'ar': 'تشير إجاباتك إلى أنك بحاجة للحديث مع أحد اليوم. هذه ليست تشخيصاً، وليست سبباً للخجل: إنها سبب لمراجعة طبيبة.',
  },
  'mood_harm': {
    'en': 'You have said you have had thoughts of harming yourself or your baby. Please speak to someone now. You are not a bad mother for having the thought, and help works.',
    'ar': 'قلت إن خطرت لك أفكار بإيذاء نفسك أو طفلك. تحدثي مع أحد الآن. لست أماً سيئة لأن الفكرة جاءت، والمساعدة تنفع.',
  },
  'mood_not_diagnosis': {
    'en': 'This check does not diagnose anything. It says whether your answers are worth taking to someone who can.',
    'ar': 'هذا الفحص لا يشخّص شيئاً. يقول فقط إن كانت إجاباتك تستحق أن تعرضيها على من يستطيع التشخيص.',
  },
  'mood_saved': {'en': 'Saved.', 'ar': 'تم الحفظ.'},
  'mood_last': {'en': 'Last check', 'ar': 'آخر فحص'},
  // The mood drawing's spoken label describes the marks, not the screen: a
  // screen reader told "Mood" learns nothing about what is drawn.
  'mood_line_label': {
    'en': 'Your recent mood checks, most recent first. Higher marks mean the app asked you to speak to someone sooner.',
    'ar': 'فحوص مزاجك الأخيرة، الأحدث أولاً. العلامة الأعلى تعني أن التطبيق طلب منك التحدث إلى أحدهم عاجلاً.',
  },
  'mood_none_saved': {'en': 'No check taken yet.', 'ar': 'لم تجري فحصاً بعد.'},
  // The band as a record of what a check found, not as an instruction to her.
  // The present-tense band names (mood_none, mood_soon, mood_today) stay for the
  // result screen, where she has just answered and is being told what to do now.
  'mood_band_none_past': {
    'en': 'found nothing that needed following up',
    'ar': 'لم يجد ما يستدعي المتابعة',
  },
  'mood_band_soon_past': {
    'en': 'suggested speaking to someone soon',
    'ar': 'أشار إلى أهمية التحدث إلى أحدهم قريباً',
  },
  'mood_band_today_past': {
    'en': 'suggested speaking to someone that day',
    'ar': 'أشار إلى أهمية التحدث إلى أحدهم في ذلك اليوم',
  },
  'mood_band_harm_past': {
    'en': 'raised something that needed help that day',
    'ar': 'أثار ما يستدعي المساعدة في ذلك اليوم',
  },
  // Which instrument produced the record, because the two do not share a scale.
  'mood_check_2w_name': {'en': 'the two-week check', 'ar': 'فحص الأسبوعين'},
  'mood_check_6w_name': {'en': 'the six-week check', 'ar': 'فحص الأسابيع الستة'},
  'mood_check_daily_name': {'en': 'the daily check', 'ar': 'الفحص اليومي'},
  'pnd_name': {'en': 'Postnatal depression', 'ar': 'اكتئاب ما بعد الولادة'},
  'psychosis_name': {'en': 'Postpartum psychosis', 'ar': 'ذهان ما بعد الولادة'},
  'call_111': {'en': 'NHS 111, day or night, for advice on what to do next', 'ar': 'خدمة الصحة 111، ليلاً أو نهاراً، لمعرفة الخطوة التالية'},
  'call_999': {'en': 'an ambulance if you or your baby are seriously unwell', 'ar': 'الإسعاف إن كنت أنت أو طفلك في حالة خطيرة'},
  'call_samaritans': {'en': '116 123, the Samaritans, any hour, free', 'ar': '116 123، خط ساماريتانز، في أي ساعة، مجاناً'},
  'call_gp': {'en': 'Your GP, midwife or health visitor', 'ar': 'طبيبتك أو قابلاتك أو زائرة الصحة'},
  'outside_england': {
    'en': 'The numbers above are England\'s. If you are elsewhere, use your own emergency number and your own maternity unit.',
    'ar': 'الأرقام أعلاه لإنجلترا. إن كنت في بلد آخر فاستخدمي رقم الإسعاف في بلدك ووحدة الولادة عندك.',
  },

  // Danger
  'urgent_now': {'en': 'Call an ambulance', 'ar': 'اتصلي بالإسعاف'},
  'urgent_today': {'en': 'Call today', 'ar': 'اتصلي اليوم'},
  'urgent_soon': {'en': 'Mention it', 'ar': 'اذكريه'},

  // Baby appointments
  'appointments': {'en': 'Appointments', 'ar': 'المواعيد'},
  'vaccines': {'en': 'Vaccinations', 'ar': 'التطعيمات'},
  'country': {'en': 'Country', 'ar': 'البلد'},
  'country_england': {'en': 'England', 'ar': 'إنجلترا'},
  'country_other': {'en': 'Another country', 'ar': 'بلد آخر'},
  'schedule_is': {'en': 'This is the schedule for', 'ar': 'هذا جدول'},
  'schedule_not_carried': {
    'en': 'The app carries England\'s schedule only. Your country\'s own appointments and vaccinations may be different, and the app will not guess at them. Ask your health visitor, paediatrician or family doctor.',
    'ar': 'يحمل التطبيق جدول إنجلترا فقط. مواعيد بلدك وتطعيماته قد تكون مختلفة، ولن يخمّنها التطبيق. اسألي زائرة الصحة أو طبيب الأطفال أو طبيب الأسرة.',
  },
  'opens_on': {'en': 'From', 'ar': 'من'},
  'closes_on': {'en': 'to', 'ar': 'إلى'},
  'due_on': {'en': 'Due', 'ar': 'الموعد'},
  'past': {'en': 'Passed', 'ar': 'مضى'},
  'now_due': {'en': 'Now', 'ar': 'الآن'},
  'coming': {'en': 'Coming', 'ar': 'قادم'},

  // Baby sleep
  'sleep': {'en': 'Sleep', 'ar': 'النوم'},
  'feeding_word': {'en': 'Feeding', 'ar': 'الرضاعة'},
  'week_n': {'en': 'Week', 'ar': 'الأسبوع'},
  'not_a_plan': {
    'en': 'These are what is usual, not a schedule to impose. A baby who has not read the week is not behind.',
    'ar': 'هذه هي المعتاد، وليست جدولاً تفرضينه. الطفل الذي لم يقرأ الأسبوع ليس متأخراً.',
  },

  // Shared
  'checked': {'en': 'checked', 'ar': 'آخر مراجعة:'},
  'source': {'en': 'Source', 'ar': 'المصدر'},
  'england_note': {
    'en': 'This guidance is England\'s. Your country may offer different appointments, tests and vaccinations.',
    'ar': 'هذا الإرشاد لإنجلترا. قد يقدم بلدك مواعيد وفحوصاً وتطعيمات مختلفة.',
  },
  'disclaimer': {
    'en': 'This is educational content, not medical advice. It cannot tell whether you or your baby are well. When something changes, call your midwife, health visitor or doctor the same day.',
    'ar': 'هذا محتوى تعليمي وليس نصيحة طبية. لا يستطيع أن يقول إن كنت أنت أو طفلك بخير. وعندما يتغير شيء، اتصلي بقابلاتك أو زائرة الصحة أو طبيبتك في اليوم نفسه.',
  },
};

/// The string for [key] in [lang]. A missing key returns the key, which the
/// strings test fails on rather than letting it reach a screen.
String pp(String key, String lang) {
  final row = ppStrings[key];
  if (row == null) return key;
  return row[lang] ?? row['en'] ?? key;
}
