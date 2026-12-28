/// The words this feature says, in both languages.
///
/// They live here rather than in `lib/core/l10n`, because this feature is a
/// new file set in a repository three other lanes are working in: the shared
/// table is theirs to change and this file must not touch it. The rule is the
/// same one the shared table follows, and the test enforces it: every key has
/// English and Arabic, and the Arabic is Arabic.
///
/// The Arabic is written, not translated: it addresses a woman, it carries no
/// Latin script, and its numbers are Latin digits like the rest of the app.
library;

const Map<String, Map<String, String>> threeAmStrings = {
  'title': {'en': 'The 3am answer', 'ar': 'جواب الثالثة فجراً'},
  'intro': {
    'en': 'Pick the question. Each one says what it usually is, what to do tonight, and when to call.',
    'ar': 'اختاري السؤال. كل سؤال يقول ما يكون عادةً، وما تفعلينه الليلة، ومتى تتصلين.',
  },
  'intro_list': {
    'en': 'This is a list of questions, not a diagnosis.',
    'ar': 'هذه قائمة أسئلة، وليست تشخيصاً.',
  },
  'search_hint': {
    'en': 'A word: bleeding, headache',
    'ar': 'كلمة: نزيف، صداع',
  },
  'search_none': {
    'en': 'No question matches that word.',
    'ar': 'لا سؤال يطابق هذه الكلمة.',
  },
  'search_none_call': {
    'en': 'If you are worried and cannot find it, call your midwife or maternity unit. You do not need the right words.',
    'ar': 'إن كنت قلقة ولم تجدي سؤالك، فاتصلي بقابلتك أو وحدة الولادة. لا تحتاجين الكلمات الصحيحة.',
  },
  'section_pregnant': {'en': 'If you are pregnant', 'ar': 'إن كنت حاملاً'},
  'section_after': {
    'en': 'In the weeks after the birth',
    'ar': 'في الأسابيع بعد الولادة',
  },
  'section_after_first': {
    'en': 'Your baby is here, so these come first.',
    'ar': 'طفلك هنا، فهذه الأسئلة أولاً.',
  },
  'block_usually': {'en': 'What it usually is', 'ar': 'ما يكون عادةً'},
  'block_tonight': {'en': 'What to do tonight', 'ar': 'ما تفعلينه الليلة'},
  'block_call': {'en': 'When to call', 'ar': 'متى تتصلين'},
  'level_emergency': {'en': 'Call an ambulance now', 'ar': 'اتصلي بالإسعاف الآن'},
  // The one line that carries the calling, and it names everyone who is a
  // legitimate contact: the entry's own blocks never tell her to ring anybody,
  // so nothing is lost by naming all three here.
  'level_maternity': {
    'en': 'Call your midwife, your GP or your maternity unit now',
    'ar': 'اتصلي بقابلتك أو طبيبتك أو وحدة الولادة الآن',
  },
  'level_today': {
    'en': 'Call your midwife, your GP or your maternity unit today',
    'ar': 'اتصلي بقابلتك أو طبيبتك أو وحدة الولادة اليوم',
  },
  'level_next': {
    'en': 'Raise it at your next appointment',
    'ar': 'اذكريه في موعدك القادم',
  },
  'emergency_label': {'en': 'Emergency', 'ar': 'الطوارئ'},
  'urgent_label': {'en': 'Not sure', 'ar': 'لست متأكدة'},
  'call_emergency': {'en': 'Call an ambulance', 'ar': 'اتصلي بالإسعاف'},
  'call_urgent': {'en': 'Call 111', 'ar': 'اتصلي بالرقم 111'},
  'emergency_elsewhere': {
    'en': 'If you are not in England, call your local emergency number.',
    'ar': 'إن لم تكوني في إنكلترا، فاتصلي برقم الطوارئ في بلدك.',
  },
  'source_from': {'en': 'From', 'ar': 'من'},
  'checked': {'en': 'Checked', 'ar': 'آخر مراجعة'},
  'sources_title': {'en': 'Where this comes from', 'ar': 'من أين جاء هذا'},
  'sources_note': {
    'en': 'Each question names the page it was written from and the day that page was read. Nothing here comes from anywhere else.',
    'ar': 'كل سؤال يذكر الصفحة التي كُتب منها وتاريخ قراءتها. ولا شيء هنا من مصدر آخر.',
  },
  'not_diagnosis': {
    'en': 'Nothing here diagnoses you. Where the honest answer is that nobody can tell without examining you, the answer is to call.',
    'ar': 'لا شيء هنا يشخّصك. وحين تكون الإجابة الصادقة أن أحداً لا يستطيع أن يعرف دون أن يفحصك، فالإجابة أن تتصلي.',
  },
  'offline': {
    'en': 'Works offline. Nothing on this page is fetched.',
    'ar': 'يعمل دون إنترنت. لا شيء في هذه الصفحة يُجلب من الشبكة.',
  },
  'all_questions': {'en': 'All the questions', 'ar': 'كل الأسئلة'},
  'tile_title': {'en': 'The 3am answer', 'ar': 'جواب الثالثة فجراً'},
  'tile_body': {
    'en': 'A question at night, three plain answers, and the number to call.',
    'ar': 'سؤال في الليل، وثلاث إجابات واضحة، ورقم تتصلين به.',
  },
  'open': {'en': 'Open', 'ar': 'افتحي'},
};

/// One string in one language. A missing key returns the key itself, which the
/// test catches rather than a screen showing nothing.
String ta(String key, String lang) {
  final row = threeAmStrings[key];
  if (row == null) return key;
  return row[lang] ?? row['en'] ?? key;
}
