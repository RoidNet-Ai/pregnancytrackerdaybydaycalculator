
import '../../data/app_spec.dart';

/// UI chrome strings. Content lives in data/content.dart; this file only holds
/// the labels the screens share. Every key must exist in both languages, and
/// the content test enforces that.
const Map<String, Map<String, String>> uiStrings = {
  'app_language': {'en': 'Language', 'ar': 'اللغة'},
  'english': {'en': 'English', 'ar': 'الإنجليزية'},
  'arabic': {'en': 'Arabic', 'ar': 'العربية'},
  'home': {'en': 'Home', 'ar': 'الرئيسية'},
  'today': {'en': 'Today', 'ar': 'اليوم'},
  'programme': {'en': 'Program', 'ar': 'البرنامج'},
  'log': {'en': 'Log', 'ar': 'السجل'},
  'guide': {'en': 'Guide', 'ar': 'الدليل'},
  'settings': {'en': 'Settings', 'ar': 'الإعدادات'},
  'about': {'en': 'About and sources', 'ar': 'عن التطبيق والمصادر'},
  'sources': {'en': 'Sources', 'ar': 'المصادر'},
  'disclaimer': {'en': 'Important', 'ar': 'تنبيه مهم'},
  'start_here': {'en': 'Start here', 'ar': 'ابدأ من هنا'},
  'start_here_f': {'en': 'Start here', 'ar': 'ابدئي من هنا'},
  'your_progress': {'en': 'Your progress', 'ar': 'تقدمك'},
  'example_title': {'en': 'This is an example', 'ar': 'هذا مثال'},
  'example_body': {
    'en': 'The screen is showing sample entries so you can see how it works. They are not your records and nothing was saved.',
    'ar': 'الشاشة تعرض تسجيلات تجريبية لترى كيف تعمل. ليست تسجيلاتك ولم يُحفظ منها شيء.',
  },
  'example_clear': {'en': 'Clear the example', 'ar': 'امسح المثال'},
  'week_n': {'en': 'Week', 'ar': 'الأسبوع'},
  'day_n': {'en': 'Day', 'ar': 'اليوم'},
  'mark_done': {'en': 'Mark done', 'ar': 'تم'},
  'done': {'en': 'Done', 'ar': 'منجز'},
  'not_started': {'en': 'Not started', 'ar': 'لم يبدأ'},
  'add_entry': {'en': 'Add entry', 'ar': 'أضف تسجيلاً'},
  'save': {'en': 'Save', 'ar': 'حفظ'},
  'cancel': {'en': 'Cancel', 'ar': 'إلغاء'},
  'delete': {'en': 'Delete', 'ar': 'حذف'},
  'history': {'en': 'History', 'ar': 'السجل'},
  // The log's own section heading. It cannot be 'history' in Arabic, where the
  // page title is already السجل: one word, two headings, one screen.
  'log_history': {'en': 'History', 'ar': 'التسجيلات'},
  'no_entries': {'en': 'Nothing recorded yet.', 'ar': 'لا توجد تسجيلات بعد.'},
  'stats': {'en': 'Summary', 'ar': 'الملخص'},
  'share_report': {'en': 'Share summary', 'ar': 'شارك الملخص'},
  'reset': {'en': 'Reset all data', 'ar': 'حذف كل البيانات'},
  'reset_confirm': {
    'en': 'Delete every entry and all progress on this device?',
    'ar': 'حذف كل التسجيلات والتقدم على هذا الجهاز؟'
  },
  'reset_done': {'en': 'All data deleted.', 'ar': 'تم حذف كل البيانات.'},
  'offline_note': {
    'en': 'Works offline. No account and no cloud: your entries stay on this phone.',
    'ar': 'يعمل دون إنترنت. بلا حساب وبلا سحابة: تسجيلاتك تبقى على هذا الهاتف.'
  },
  'open_source': {'en': 'Open source', 'ar': 'افتح المصدر'},
  'entries': {'en': 'entries', 'ar': 'تسجيلات'},
  'completed': {'en': 'completed', 'ar': 'مكتمل'},
  'read_more': {'en': 'Read more', 'ar': 'اقرأ المزيد'},
  'read_less': {'en': 'Read less', 'ar': 'أقل'},
  'search': {'en': 'Search', 'ar': 'بحث'},
  'nothing_found': {'en': 'Nothing matches that search.', 'ar': 'لا نتائج مطابقة.'},
  'step': {'en': 'Step', 'ar': 'الخطوة'},
  'notes': {'en': 'Notes', 'ar': 'ملاحظات'},
  'optional': {'en': 'optional', 'ar': 'اختياري'},
  'required': {'en': 'required', 'ar': 'مطلوب'},
  'saved': {'en': 'Saved.', 'ar': 'تم الحفظ.'},
  'red_flags': {'en': 'When to get help now', 'ar': 'متى تطلب المساعدة فوراً'},
  'quick_actions': {'en': 'Quick actions', 'ar': 'إجراءات سريعة'},
  'week_of': {'en': 'Week of', 'ar': 'أسبوع'},
  'streak': {'en': 'Days recorded', 'ar': 'أيام مسجلة'},
  'contact': {'en': 'Contact the developer', 'ar': 'تواصل مع المطور'},
  'understood': {'en': 'I understand', 'ar': 'فهمت'},
  'average': {'en': 'average', 'ar': 'المتوسط'},
  'steps_word': {'en': 'steps', 'ar': 'خطوة'},
  'pick_date': {'en': 'Set the start date', 'ar': 'حدد تاريخ البداية'},
  'pick_date_f': {'en': 'Set the start date', 'ar': 'حددي تاريخ البداية'},
  'example_clear_f': {'en': 'Clear the example', 'ar': 'امسحي المثال'},
  'add_entry_f': {'en': 'Add entry', 'ar': 'أضيفي تسجيلاً'},
  'read_more_f': {'en': 'Read more', 'ar': 'اقرئي المزيد'},
  'share_report_f': {'en': 'Share summary', 'ar': 'شاركي الملخص'},
  'open_source_f': {'en': 'Open source', 'ar': 'افتحي المصدر'},
  'of_word': {'en': 'of', 'ar': 'من'},
  'pro_title': {'en': 'Pro', 'ar': 'برو'},
  'pro_body': {
    'en': 'No ads. Ask the assistant any time. All names open.',
    'ar': 'بلا إعلانات. اسألي المساعد في أي وقت. كل الأسماء مفتوحة.'
  },
  'pro_no_ads': {'en': 'No ads anywhere in the app', 'ar': 'بلا إعلانات في التطبيق'},
  'pro_sheet': {
    'en': 'The appointment sheet: your record on one page',
    'ar': 'ورقة الموعد: سجلك في صفحة واحدة'
  },
  'pro_open': {'en': 'See what Pro adds', 'ar': 'اعرف ما تضيفه برو'},
  'pro_active': {'en': 'Pro is on', 'ar': 'برو مفعّلة'},
  'pro_restore': {'en': 'Restore a purchase', 'ar': 'استعادة عملية شراء'},
  'pro_unavailable': {
    'en': 'Buying is not available in this build yet. Everything you have logged still works, and nothing is charged.',
    'ar': 'الشراء غير متاح في هذه النسخة بعد. كل ما سجلته يعمل، ولا يُخصم شيء.'
  },
  'pro_thanks': {'en': 'Pro is on. Thank you.', 'ar': 'تم تشغيل برو. شكراً لك.'},
  'not_now': {'en': 'Not now', 'ar': 'ليس الآن'},
  'sheet_title': {'en': 'Appointment sheet', 'ar': 'ورقة الموعد'},
  'sheet_tile_body': {
    'en': 'Your record gathered into one page to read out or hand over',
    'ar': 'سجلك مجموعة في صفحة واحدة لتقرأها أو تسلّمها'
  },
  'sheet_prepared': {'en': 'Prepared', 'ar': 'أُعدّت في'},
  'sheet_medicines': {'en': 'Medicines and their rules', 'ar': 'الأدوية وقواعدها'},
  'sheet_record': {'en': 'Record', 'ar': 'السجل'},
  'sheet_ask': {'en': 'Worth raising in the appointment', 'ar': 'جدير بالذكر في الموعد'},
  'sheet_locked_title': {
    'en': 'The appointment sheet is part of Pro',
    'ar': 'ورقة الموعد جزء من برو'
  },
  'sheet_locked_body': {
    'en': 'Everything you have logged stays free and stays on this phone. The sheet takes that record and lays it out for a consultation: dates, values, medicines and the questions worth asking.',
    'ar': 'كل ما سجلته يبقى مجاناً ويبقى على هذا الهاتف. الورقة تأخذ هذا السجل وترتبه لموعد طبي: التواريخ والقيم والأدوية والأسئلة الجديرة بالطرح.'
  },
  'ads_note': {
    'en': 'The free version shows one banner ad. It is non-personalised: no profile, no tracking, and nothing you log is sent with it.',
    'ar': 'النسخة المجانية تعرض إعلاناً واحداً أسفل الشاشة. وهو غير مخصص: بلا ملف تعريفي وبلا تتبع، ولا يُرسل معه أي شيء تسجله.'
  },
};

/// Copy that belongs to this app rather than to the shared chrome table.
///
/// The chrome table is written from one template into every app, so a key that
/// names one app's subject appears in all of them - and ui_keys_test exists to
/// stop exactly that. Items in this app's guide are reference items (vitamin D,
/// the foods off the list), not log entries, so the word lives here instead.
const Map<String, Map<String, String>> appStrings = {
  'items': {'en': 'items', 'ar': 'عناصر'},
  // These four are this app's subject, not the kit's chrome. The calendar
  // switch belongs to an app whose dates are read in two calendars; the size
  // note belongs to an app that compares a baby to a fruit. The table above is
  // written from one template into every app, so a key there reaches all of
  // them - a Hijri calendar in front of a reader of a tax app, and a note about
  // growth charts in front of someone counting exam days. They live here, where
  // only this app reads them, and t() looks here first.
  'calendar': {'en': 'Calendar', 'ar': 'التقويم'},
  'gregorian': {'en': 'Gregorian', 'ar': 'ميلادي'},
  'hijri': {'en': 'Hijri', 'ar': 'هجري'},
  'size_illustration': {
    'en': 'Illustration, not a measurement.',
    'ar': 'توضيحية، وليست قياساً.',
  },
  // The week page. One heading per field, in the order the plan was written,
  // because the page is read top to bottom and the headings are the only thing
  // telling her which of the six she is in.
  'week_baby': {'en': 'What is happening with the baby', 'ar': 'ما يحدث مع الطفل'},
  'week_feel': {'en': 'What you may feel', 'ar': 'ما قد تشعرين به'},
  'week_body': {'en': 'What your body is doing', 'ar': 'ما يفعله جسمك'},
  'week_tip': {'en': 'A tip for this week', 'ar': 'نصيحة لهذا الأسبوع'},
  'week_steps': {'en': "This week's steps", 'ar': 'خطوات هذا الأسبوع'},
  // The week in full: the cards behind the week page's short fields. The
  // headings are the reading order, and the flags are last because they are
  // the part nobody wants to read first and are found by their colour when
  // they are needed.
  'all_weeks': {'en': 'All weeks', 'ar': 'كل الأسابيع'},
  // The ruler's spoken label. It says what the drawing is for, not what it
  // looks like: a screen reader cannot see forty-two ticks.
  'weeks_ruler_label': {
    'en': 'Where you are in the weeks',
    'ar': 'أين أنت بين الأسابيع',
  },
  'all_weeks_note': {
    'en': 'Every week written so far, with its sources. Open any week, not only yours.',
    'ar': 'كل أسبوع كُتب حتى الآن، مع مصادره. افتحي أي أسبوع، لا أسبوعك فقط.',
  },
  'cards_baby': {'en': 'The baby', 'ar': 'الطفل'},
  'cards_body': {'en': 'Your body', 'ar': 'جسمك'},
  'cards_appointments': {'en': 'Appointments and tests', 'ar': 'المواعيد والفحوص'},
  'cards_ask': {'en': 'What to ask', 'ar': 'ما تسألين عنه'},
  'cards_avoid': {'en': 'What to avoid', 'ar': 'ما تتجنبينه'},
  'cards_flags': {'en': 'When to call', 'ar': 'متى تتصلين'},
  'cards_entry': {'en': 'The week in full', 'ar': 'الأسبوع بالتفصيل'},
  'cards_entry_note': {
    'en': 'one idea each, with its source',
    'ar': 'فكرة واحدة، ومعها مصدرها',
  },
  'cards_unit': {'en': 'cards', 'ar': 'بطاقة'},
  'all_weeks_rest': {
    'en': 'The rest of the weeks are being written. Greyed weeks are not ready yet.',
    'ar': 'بقية الأسابيع قيد الكتابة. الأسابيع الباهتة لم تجهز بعد.',
  },
  'week_pending': {'en': 'being written', 'ar': 'قيد الكتابة'},
  'cards_checked': {'en': 'Checked', 'ar': 'آخر مراجعة'},
  'cards_index': {'en': 'In this week', 'ar': 'في هذا الأسبوع'},
  // The cards that are true whatever week she is in. They sit at the foot of
  // every week under their own heading, because they are not this week's news
  // and they are not counted in this week's count.
  'cards_standing': {'en': 'Every week', 'ar': 'في كل أسبوع'},
  'cards_standing_note': {
    'en': 'These hold whatever week you are in.',
    'ar': 'هذه تنطبق في أي أسبوع كنت.',
  },
  // Weeks 1 to 3 have no steps on purpose: the period, the days before
  // ovulation, fertilisation. The page says so rather than showing an empty
  // list, which would read as content that failed to load.
  'week_no_steps': {
    'en': 'Nothing to book this week. These are the days before a pregnancy test can tell you anything.',
    'ar': 'لا موعد تحجزينه هذا الأسبوع. هذه الأيام قبل أن يستطيع اختبار الحمل أن يخبرك بشيء.',
  },
  'weeks_word': {'en': 'weeks', 'ar': 'أسبوعاً'},
  // Every clinical instruction in this app is England's. Saying so where the
  // guidance is read costs one line and stops the app claiming to be global
  // when it is not.
  // The three panels of the intro. One idea each, and the third carries the
  // disclaimer, so the first screen a person sees is not a warning.
  'onb_week_title': {
    'en': 'Your week, in one page',
    'ar': 'أسبوعك في صفحة واحدة',
  },
  'onb_week_body': {
    'en': 'What is happening, what your body is doing, and what to book this week. Long enough to be worth reading, short enough to finish.',
    'ar': 'ما يحدث، وما يفعله جسمك، وما تحجزينه هذا الأسبوع. طويل بما يكفي ليفيد، وقصير بما يكفي لتنهيه.',
  },
  'onb_schedule_title': {
    'en': 'Know what is coming',
    'ar': 'اعرفي ما هو قادم',
  },
  'onb_schedule_body': {
    'en': 'Every appointment and test on the schedule, in the order it happens, with a reminder of what each one is for.',
    'ar': 'كل موعد وفحص في الجدول، بترتيب حدوثه، مع تذكير بغرض كل واحد منها.',
  },
  'onb_call_title': {
    'en': 'The signs that mean call today',
    'ar': 'العلامات التي تعني اتصلي اليوم',
  },
  'onb_call_body': {
    'en': 'The red flags are one tap away on every screen, with the number to call where you are. Nothing to search for at three in the morning.',
    'ar': 'العلامات الخطرة على بعد لمسة من كل شاشة، مع رقم الاتصال في مكانك. لا شيء تبحثين عنه في الثالثة فجراً.',
  },
  'next': {'en': 'Next', 'ar': 'التالي'},
  'skip': {'en': 'Skip', 'ar': 'تخطي'},
  'start_now': {'en': 'Start now', 'ar': 'ابدئي الآن'},
  'step_of': {'en': 'of', 'ar': 'من'},
  'guidance_england': {
    'en': 'This guidance is for England. Your own country may offer different appointments, tests and vaccinations.',
    'ar': 'هذا الإرشاد لإنجلترا. قد تقدم بلدك مواعيد وفحوصاً وتطعيمات مختلفة.',
  },
  // The appointments list and the kick counter: this app's own screens, so
  // they live here rather than in the shared chrome table that every app gets.
  'checklist_note': {
    'en': 'The weeks on each line are the common schedule. Practice differs by country and by hospital, so confirm each one with your own midwife or doctor.\nNICE sets the booking appointment and the two scans; the NHS page sets the rest.',
    'ar': 'الأسابيع المكتوبة في كل سطر هي الجدول الشائع. تختلف الممارسة بين البلدان والمستشفيات، فتأكدي من كل بند مع القابلة أو الطبيبة.\nهيئة NICE تحدد موعد الحجز والتصويرين، وبقية المواعيد من صفحة الصحة البريطانية.'
  },
  'checklist_title': {'en': 'Appointments and tests', 'ar': 'المواعيد والفحوصات'},
  'kick_cancel': {'en': 'Cancel', 'ar': 'إلغاء'},
  'kick_elapsed': {'en': 'so far', 'ar': 'حتى الآن'},
  'kick_empty': {'en': 'No sessions yet.', 'ar': 'لا جلسات بعد.'},
  'kick_history': {'en': 'Past sessions', 'ar': 'الجلسات السابقة'},
  'kick_history_pro': {
    'en': 'The session history is part of the one-time purchase.',
    'ar': 'سجل الجلسات ضمن الشراء لمرة واحدة.'
  },
  'kick_how': {
    'en': 'Count ten movements in one sitting, at a time of day your baby is usually active.',
    'ar': 'عُدّي عشر حركات في جلسة واحدة، في وقت يكون فيه جنينك عادةً نشيطاً.'
  },
  'kick_minutes': {'en': 'minutes', 'ar': 'دقائق'},
  // The hero's own words. Short and plain, the register the week cards use:
  // a sentence read at seven in the morning, not a heading. The two label
  // functions are templates because they carry the week, the date and the
  // drawing's facts - the caller fills {week}, {from}, {title}.
  // The numeral is the week number. Saying "Week 22" above a 22 is the same
  // fact twice in two adjacent lines, which is what the owner read as a screen
  // saying nothing; the line keeps only the date the count runs from.
  'home_week_label': {
    'en': 'Counted from {from}',
    'ar': 'محسوباً من {from}',
  },
  'home_art_label': {
    'en': 'Week {week}. The baby drawn at the proportions recorded for this '
        'week, inside the womb. This week: {title}.',
    'ar': 'الأسبوع {week}. الطفل مرسوم بالنسب المسجّلة لهذا الأسبوع، داخل الرحم. '
        'هذا الأسبوع: {title}.',
  },
  'home_hero_sentence': {
    'en': 'What is happening, what your body is doing, and what to book.',
    'ar': 'ما يحدث، وما يفعله جسمك، وما تحجزينه.',
  },
  // One line, on the home screen, while the log is showing sample entries. The
  // paragraph that explains it lives on the log page, where she is looking at
  // the sample entries as if they were hers and might believe they were saved.
  'example_one_line': {'en': 'Sample entries', 'ar': 'مدخلات تجريبية'},
  'example_one_line_action': {'en': 'Clear them', 'ar': 'امسحيها'},
  'home_log_today': {'en': 'Log today', 'ar': 'سجّلي اليوم'},
  'home_kicks': {'en': 'Kicks', 'ar': 'الرفسات'},
  // "Visits" rather than "Appointments": the page behind this tile is
  // appointments and tests, and the short word fits the tile at 200% where the
  // long one broke across "Appointme / nts". Shrinking the label instead would
  // land hardest on the reader who set 200% because she needs the words big.
  'home_appointments': {'en': 'Visits', 'ar': 'الزيارات'},
  'home_all_tools': {'en': 'All tools', 'ar': 'كل الأدوات'},
  // The safety door on the home screen. English says the question the page
  // answers; the Arabic is the app's own red-flag wording, not a new phrase.
  'home_call_line': {
    'en': 'When to call for help',
    'ar': 'متى تطلب المساعدة فوراً',
  },
  'due_lmp_question': {
    'en': 'When did your last period start?',
    'ar': 'متى بدأت آخر دورة؟',
  },
  'due_pick_date': {'en': 'Choose the date', 'ar': 'اختاري التاريخ'},
  'due_unknown_link': {
    'en': 'I do not know that date',
    'ar': 'لا أعرف ذلك التاريخ',
  },
  'due_alt_title': {
    'en': 'Which date do you know?',
    'ar': 'أي تاريخ تعرفينه؟',
  },
  'due_alt_conception': {'en': 'The day of conception', 'ar': 'يوم حدوث الحمل'},
  'due_alt_transfer': {
    'en': 'The day of the IVF transfer',
    'ar': 'يوم نقل الأجنة',
  },
  'due_conception_question': {
    'en': 'When did conception happen?',
    'ar': 'متى حدث الحمل؟',
  },
  'due_transfer_question': {'en': 'When was the transfer?', 'ar': 'متى كان النقل؟'},
  'due_counted_from': {
    'en': 'Counted from {date}',
    'ar': 'محسوباً من {date}',
  },
  'due_use_this': {'en': 'Use this date', 'ar': 'استخدمي هذا التاريخ'},
  // The day's arc. The sentence under it is built from the same values the
  // arcs are drawn from - count, first start, last end, longest stretch - so
  // the words cannot drift from the picture. It says "sessions", which is what
  // the data is, and it does not take a side on whether the tile says الرفسات
  // or حركة الجنين.
  'kick_trail_empty': {
    'en': 'nothing counted today yet',
    'ar': 'لم تعُدّي اليوم بعد',
  },
  'kick_trail_prompt': {
    'en': 'tap the day to start',
    'ar': 'اضغطي على اليوم لتبدأي',
  },
  'kick_trail_today': {
    'en': '{n} sessions today, from {first} to {last}, the longest {longest} minutes',
    'ar': 'جلسات اليوم: {n}، من {first} إلى {last}، أطولها {longest} دقيقة',
  },
  'kick_trail_today_one': {
    'en': 'one session today, from {first} to {last}, {longest} minutes long',
    'ar': 'جلسة واحدة اليوم، من {first} إلى {last}، مدتها {longest} دقيقة',
  },
  'kick_trail_said': {
    'en': '{n} sessions, {first} to {last}, longest {longest} minutes',
    'ar': 'جلسات اليوم: {n}، من {first} إلى {last}، أطولها {longest} دقيقة',
  },
  'kick_trail_said_one': {
    'en': 'one session, {first} to {last}, {longest} minutes',
    'ar': 'جلسة واحدة، من {first} إلى {last}، مدتها {longest} دقيقة',
  },
  'kick_note': {
    'en': 'If the movements slow down or stop, contact your midwife or maternity unit straight away, day or night.',
    'ar': 'إن قلّت الحركات أو توقفت، اتصلي بالقابلة أو وحدة الولادة فوراً، ليلاً أو نهاراً.'
  },
  'kick_start': {'en': 'Start counting', 'ar': 'ابدئي العد'},
  'kick_tap': {'en': 'Tap', 'ar': 'اضغطي'},
  'kick_title': {'en': 'Kick counter', 'ar': 'عدّ الحركات'},
  'trimester_first': {'en': 'First trimester', 'ar': 'الثلث الأول'},
  'trimester_second': {'en': 'Second trimester', 'ar': 'الثلث الثاني'},
  'trimester_third': {'en': 'Third trimester', 'ar': 'الثلث الثالث'},
  'close': {'en': 'Close', 'ar': 'إغلاق'},
  'back': {'en': 'Back', 'ar': 'رجوع'},
  'tab_today': {'en': 'Today', 'ar': 'اليوم'},
  'tab_weeks': {'en': 'Weeks', 'ar': 'الأسابيع'},
  'tab_tools': {'en': 'Tools', 'ar': 'الأدوات'},
  'tab_log': {'en': 'My log', 'ar': 'سجلي'},
  'week_word': {'en': 'Week', 'ar': 'الأسبوع'},
  'day_word': {'en': 'Day', 'ar': 'اليوم'},
  'days_left': {'en': 'days to your due date', 'ar': 'يوم على موعد الولادة'},
  'due_date_word': {'en': 'Due date', 'ar': 'موعد الولادة'},
  'baby_size': {'en': 'Your baby now', 'ar': 'طفلك الآن'},
  'today_tip': {'en': 'Tip for today', 'ar': 'نصيحة اليوم'},
  'open_week': {'en': 'Open this week', 'ar': 'افتحي هذا الأسبوع'},
  'ai_title': {'en': 'Ask the assistant', 'ar': 'اسألي المساعد'},
  'ai_body': {'en': 'Simple answers about pregnancy, any time.', 'ar': 'إجابات بسيطة عن الحمل، في أي وقت.'},
  'ai_hint': {'en': 'Write your question here', 'ar': 'اكتبي سؤالك هنا'},
  'ai_send': {'en': 'Ask', 'ar': 'اسألي'},
  'ai_wait': {'en': 'Thinking...', 'ar': 'يفكر...'},
  'ai_free_left': {'en': 'Free questions left: {n}', 'ar': 'أسئلة مجانية متبقية: {n}'},
  'ai_watch_more': {'en': 'Watch a video, ask 1 more', 'ar': 'شاهدي فيديو واسألي مرة أخرى'},
  'ai_pro_more': {'en': 'Pro asks without waiting', 'ar': 'مع برو اسألي دون انتظار'},
  'ai_offline': {'en': 'No connection. Check the internet and try again.', 'ar': 'لا يوجد اتصال. تأكدي من الإنترنت وحاولي مرة أخرى.'},
  'ai_disclaimer': {'en': 'General information only. It does not replace your doctor.', 'ar': 'معلومات عامة فقط. لا تغني عن طبيبتك.'},
  'ai_hello': {'en': 'Hello. Ask me about your week, food, sleep, or visits.', 'ar': 'أهلًا بك. اسأليني عن أسبوعك أو الأكل أو النوم أو الزيارات.'},
  'names_title': {'en': 'Baby names', 'ar': 'أسماء الأطفال'},
  'names_body': {'en': 'Tap the heart to keep a name.', 'ar': 'اضغطي القلب لحفظ الاسم.'},
  'names_girls': {'en': 'Girls', 'ar': 'بنات'},
  'names_boys': {'en': 'Boys', 'ar': 'أولاد'},
  'names_saved': {'en': 'Saved names', 'ar': 'الأسماء المحفوظة'},
  'names_none': {'en': 'No saved names yet.', 'ar': 'لا أسماء محفوظة بعد.'},
  'pro_monthly': {'en': 'Monthly', 'ar': 'شهري'},
  'pro_yearly': {'en': 'Yearly', 'ar': 'سنوي'},
  'pro_lifetime': {'en': 'Lifetime', 'ar': 'مدى الحياة'},
  'pro_buy': {'en': 'Continue', 'ar': 'متابعة'},
  'pro_wait': {'en': 'Please wait...', 'ar': 'انتظري قليلًا...'},
  'pro_ai': {'en': 'Ask the assistant any time', 'ar': 'اسألي المساعد في أي وقت'},
  'pro_all_weeks': {'en': 'Kick history and appointment sheet', 'ar': 'سجل الحركات وورقة الموعد'},
  'pro_names': {'en': 'All baby names', 'ar': 'كل أسماء الأطفال'},
  'pro_discount_title': {'en': 'A special price for you', 'ar': 'سعر خاص لك'},
  'pro_discount_body': {'en': 'Same Pro, lower price. One time only.', 'ar': 'نفس برو بسعر أقل. مرة واحدة فقط.'},
  'pro_fine': {'en': 'Payment goes through the store. Cancel any time in store settings.', 'ar': 'الدفع عبر المتجر. ألغي في أي وقت من إعدادات المتجر.'},
  'terms': {'en': 'Terms', 'ar': 'الشروط'},
  'privacy': {'en': 'Privacy', 'ar': 'الخصوصية'},
  'onb_lang_title': {'en': 'Choose your language', 'ar': 'اختاري لغتك'},
  'onb_date_title': {'en': 'When is your due date?', 'ar': 'متى موعد ولادتك؟'},
  'onb_date_body': {'en': 'Pick the date your doctor gave you. You can change it later.', 'ar': 'اختاري الموعد الذي قالته طبيبتك. يمكنك تغييره لاحقًا.'},
  'onb_lmp_title': {'en': 'Or first day of last period', 'ar': 'أو أول يوم لآخر دورة'},
  'onb_pick': {'en': 'Pick a date', 'ar': 'اختاري تاريخًا'},
  'onb_name_title': {'en': 'Baby name (optional)', 'ar': 'اسم الطفل (اختياري)'},
  'onb_name_body': {'en': 'Only for you. It stays on this phone.', 'ar': 'لك فقط. يبقى على هذا الهاتف.'},
  'onb_welcome_title': {'en': 'Your pregnancy, day by day', 'ar': 'حملك، يومًا بيوم'},
  'onb_welcome_body': {'en': 'Every week in simple words. No account. Works offline.', 'ar': 'كل أسبوع بكلمات بسيطة. بلا حساب. يعمل دون إنترنت.'},
  'onb_safe_title': {'en': 'Safe and private', 'ar': 'آمن وخاص'},
  'onb_safe_body': {'en': 'Your log stays on your phone. This app gives general information and does not replace your doctor.', 'ar': 'سجلك يبقى على هاتفك. التطبيق يعطي معلومات عامة ولا يغني عن طبيبتك.'},
  'rewarded_title': {'en': 'Free extra', 'ar': 'إضافة مجانية'},
  'rewarded_body': {'en': 'Watch a short video and ask the assistant 1 more time.', 'ar': 'شاهدي فيديو قصيرًا واسألي المساعد مرة أخرى.'},
  'rewarded_watch': {'en': 'Watch video', 'ar': 'شاهدي الفيديو'},
  'free_count': {'en': '{free} free of {total}', 'ar': '{free} مجاني من {total}'},
  'rate_title': {'en': 'Rate the app', 'ar': 'قيّمي التطبيق'},
  'rate_body': {'en': 'Your rating helps other mothers find us.', 'ar': 'تقييمك يساعد أمهات أخريات على إيجادنا.'},
  'contact_email': {'en': 'Email support', 'ar': 'راسلينا بالبريد'},
  'contact_whatsapp': {'en': 'WhatsApp', 'ar': 'واتساب'},
  'privacy_options': {'en': 'Ad privacy choices', 'ar': 'خيارات خصوصية الإعلانات'},
  'tools_title': {'en': 'All tools', 'ar': 'كل الأدوات'},
  'weeks_title': {'en': 'Week by week', 'ar': 'أسبوعًا بعد أسبوع'},
  'current_week': {'en': 'You are here', 'ar': 'أنت هنا'},
  'trimester_word': {'en': 'Trimester', 'ar': 'الثلث'},
  'contraction_title': {'en': 'Contractions', 'ar': 'الطلق'},
  'foods_title': {'en': 'Food guide', 'ar': 'دليل الأكل'},
  // 2.0.1 simplicity pass: now-first Today, short cards, clear free/Pro.
  'exit_notice': {'en': 'Press back again to exit', 'ar': 'اضغط مرة ثانية للخروج'},
  'for_you_now': {'en': 'For you now', 'ar': 'لك الآن'},
  'baby_now': {'en': 'Your baby this week', 'ar': 'طفلك هذا الأسبوع'},
  'body_now': {'en': 'Your body this week', 'ar': 'جسمك هذا الأسبوع'},
  'do_now': {'en': 'One thing to do', 'ar': 'شيء واحد لفعله'},
  'this_week_free': {'en': 'All weeks are free', 'ar': 'كل الأسابيع مجانية'},
  'free_label': {'en': 'Free', 'ar': 'مجاني'},
  'show_less': {'en': 'Show less', 'ar': 'عرض أقل'},
  'guide_hint': {'en': 'Pick a topic. Short answers, one by one.', 'ar': 'اختاري موضوعًا. إجابات قصيرة، واحدة واحدة.'},
  'search_cards': {'en': 'Search this week', 'ar': 'ابحثي في هذا الأسبوع'},
  'filter_all': {'en': 'All', 'ar': 'الكل'},
  'prev_week': {'en': 'Previous week', 'ar': 'الأسبوع السابق'},
  'next_week': {'en': 'Next week', 'ar': 'الأسبوع التالي'},
  'tools_track': {'en': 'Track', 'ar': 'تابعي'},
  'tools_learn': {'en': 'Learn', 'ar': 'تعرّفي'},
  'tools_more': {'en': 'More', 'ar': 'المزيد'},
  'free_title': {'en': 'Free for everyone', 'ar': 'مجاني للجميع'},
  'free_body': {
    'en': 'All weeks and the guide. All tools and your log. 3 assistant questions. 14 girl names and 14 boy names.',
    'ar': 'كل الأسابيع والدليل. كل الأدوات وسجلك. 3 أسئلة للمساعد. 14 اسم بنت و14 اسم ولد.',
  },
  'pro_adds_title': {'en': 'Pro adds', 'ar': 'برو تضيف'},
  'pro_adds_body': {
    'en': 'No ads. Assistant any time. All 80 names. Kick history and the appointment sheet.',
    'ar': 'بلا إعلانات. المساعد في أي وقت. كل الأسماء 80. سجل الحركات وورقة الموعد.',
  },
  'names_free_note': {
    'en': '14 of 40 names are free in each list. A video opens 10 more. Pro opens all.',
    'ar': '14 من 40 اسمًا مجانية في كل قائمة. الفيديو يفتح 10 أخرى. برو تفتح الكل.',
  },
  'stage_checklist': {'en': 'Your visits and tests', 'ar': 'زياراتك وفحوصاتك'},
  'stage_kicks': {'en': 'Count baby movements', 'ar': 'عدّي حركات طفلك'},
  'stage_contractions': {'en': 'Time contractions', 'ar': 'وقّتي الطلق'},
  'log_hint': {'en': 'One entry a day is enough.', 'ar': 'تسجيلة واحدة في اليوم تكفي.'},
};

/// The voice of the app comes from the spec, not from a startup call, so a
/// screen rendered in isolation (a capture, a test) cannot fall back to the
/// masculine chrome. An app that says ابدئي in a paragraph and ابدأ on the
/// button reads as two authors.
String t(String key, String lang) {
  if (lang == 'ar' && spec.feminine) {
    final gendered = uiStrings['${key}_f'];
    if (gendered != null) return gendered['ar'] ?? key;
  }
  final row = appStrings[key] ?? uiStrings[key];
  if (row == null) return key;
  return row[lang] ?? row['en'] ?? key;
}
