import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../region/country.dart';

import '../../data/app_spec.dart';
import '../../spec.dart';

class LogEntry {
  LogEntry({required this.date, required this.values, this.note = ''});

  final DateTime date;
  final Map<String, Object?> values;
  final String note;

  Map<String, Object?> toJson() => {
        'date': date.toIso8601String(),
        'values': values,
        'note': note,
      };

  static LogEntry fromJson(Map<String, Object?> json) => LogEntry(
        date: DateTime.parse(json['date'] as String),
        values: Map<String, Object?>.from(json['values'] as Map? ?? const {}),
        note: json['note'] as String? ?? '',
      );
}

/// One completed kick-count session: when it ended, and how long it took.
///
/// Stored as one string per session so the history is a plain string list in
/// shared_preferences and a corrupted entry can be dropped on its own rather
/// than taking the whole record with it.
class KickSession {
  const KickSession({required this.endedAt, required this.minutes});

  final DateTime endedAt;
  final int minutes;

  String encode() => '${endedAt.millisecondsSinceEpoch}|$minutes';

  static KickSession? decode(String raw) {
    final parts = raw.split('|');
    if (parts.length != 2) return null;
    final ms = int.tryParse(parts[0]);
    final minutes = int.tryParse(parts[1]);
    if (ms == null || minutes == null) return null;
    return KickSession(
      endedAt: DateTime.fromMillisecondsSinceEpoch(ms),
      minutes: minutes,
    );
  }
}

class AppState extends ChangeNotifier {
  static const _localeKey = 'locale';
  static const _entriesKey = 'entries';
  static const _stepsKey = 'steps';
  static const _onboardedKey = 'onboarded';
  static const _flagsKey = 'flags';
  static const _exampleKey = 'example_cleared';
  static const _kicksKey = 'kick_sessions';
  static const _checksKey = 'checklist_done';
  static const _countryKey = 'country';

  /// How many sessions are kept. A kick count is a record of the last few
  /// weeks, not an archive: fifty sessions is months of counting, and beyond
  /// that the oldest one is not worth the storage it takes.
  static const int kickHistoryLimit = 50;

  SharedPreferences? _prefs;
  String _locale = 'en';

  /// Where she is giving birth, as an ISO country code. It decides the
  /// emergency number, the words for the people who care for her, and the
  /// number for an urgent-but-not-emergency call. See core/region/country.dart.
  String _country = kFallbackCountry;
  List<LogEntry> _entries = [];
  Set<String> _doneSteps = {};
  bool _onboarded = false;
  Map<String, String> _flags = {};
  bool _exampleCleared = false;
  List<KickSession> _kicks = [];
  Set<String> _checks = {};

  String get localeCode => _locale;

  String get country => _country;
  bool get isUnitedKingdom => _country == kFallbackCountry;
  Locale get locale => Locale(_locale);
  String get lang => _locale;
  List<LogEntry> get entries => List.unmodifiable(_entries);
  List<KickSession> get kickSessions => List.unmodifiable(_kicks);

  /// The appointments and tests that have been ticked off, by item id.
  Set<String> get checkedItems => Set.unmodifiable(_checks);
  bool isChecked(String id) => _checks.contains(id);
  Set<String> get doneSteps => Set.unmodifiable(_doneSteps);
  bool get onboarded => _onboarded;

  /// True when nothing has been logged yet and the person has not cleared the
  /// sample: the signature screens then draw a labelled example so the first
  /// thing anyone sees is the screen working, not an empty box.
  bool get showExample => _entries.isEmpty && !_exampleCleared;

  List<LogEntry> get displayEntries => showExample ? exampleEntries() : entries;

  int get displayDoneSteps =>
      showExample ? (spec.stepCount ~/ 4) : _doneSteps.length;

  Future<void> dismissExample() async {
    _exampleCleared = true;
    await _prefs?.setBool(_exampleKey, true);
    notifyListeners();
  }

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    _locale = _prefs?.getString(_localeKey) ?? 'en';
    // First run: the device's region, not its language. A phone set to Arabic
    // in Turkey reports ar_TR, and taking the language alone would put her in
    // the wrong country. The UK is the fallback when the region is unknown,
    // because the content is written for the NHS.
    _country = _prefs?.getString(_countryKey) ??
        countryFromLocale(WidgetsBinding.instance.platformDispatcher.locale);
    final rawEntries = _prefs?.getString(_entriesKey);
    if (rawEntries != null && rawEntries.isNotEmpty) {
      final list = jsonDecode(rawEntries) as List<dynamic>;
      _entries = list
          .map((item) => LogEntry.fromJson(Map<String, Object?>.from(item as Map)))
          .toList()
        ..sort((a, b) => b.date.compareTo(a.date));
    }
    final rawSteps = _prefs?.getStringList(_stepsKey);
    _doneSteps = rawSteps == null ? <String>{} : rawSteps.toSet();
    _onboarded = _prefs?.getBool(_onboardedKey) ?? false;
    _exampleCleared = _prefs?.getBool(_exampleKey) ?? false;
    final rawKicks = _prefs?.getStringList(_kicksKey) ?? const <String>[];
    _kicks = rawKicks
        .map(KickSession.decode)
        .whereType<KickSession>()
        .toList();
    _checks = (_prefs?.getStringList(_checksKey) ?? const <String>[]).toSet();
    final rawFlags = _prefs?.getString(_flagsKey);
    if (rawFlags != null && rawFlags.isNotEmpty) {
      _flags = Map<String, String>.from(jsonDecode(rawFlags) as Map);
    }
  }

  String? flag(String key) => _flags[key];

  /// Which calendar the dates are shown in: 'greg' or 'hijri'.
  ///
  /// Gregorian is the default and prints nothing extra, because the phone
  /// already shows a Gregorian date. The Hijri line is opt-in, the way the app
  /// that came before this one offered it.
  String get calendar => _flags['calendar'] ?? 'greg';

  Future<void> setCalendar(String value) => setFlag('calendar', value);

  /// A date kept as an ISO day, used to work out which week of a programme the
  /// person is in without asking them to count.
  DateTime? dateFlag(String key) {
    final raw = _flags[key];
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw);
  }

  Future<void> setDateFlag(String key, DateTime date) async {
    _flags[key] = DateTime(date.year, date.month, date.day).toIso8601String();
    await _prefs?.setString(_flagsKey, jsonEncode(_flags));
    notifyListeners();
  }

  /// Removes a stored flag, so the screen that reads it goes back to asking
  /// for the value. Used when a birth date was entered by mistake.
  Future<void> clearFlag(String key) async {
    _flags.remove(key);
    await _prefs?.setString(_flagsKey, jsonEncode(_flags));
    notifyListeners();
  }

  Future<void> setFlag(String key, String value) async {
    _flags[key] = value;
    await _prefs?.setString(_flagsKey, jsonEncode(_flags));
    notifyListeners();
  }

  Future<void> setCountry(String code) async {
    _country = code;
    await _prefs?.setString(_countryKey, code);
    notifyListeners();
  }

  Future<void> setLocale(String code) async {
    _locale = code;
    await _prefs?.setString(_localeKey, code);
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    _onboarded = true;
    await _prefs?.setBool(_onboardedKey, true);
    notifyListeners();
  }

  Future<void> addEntry(LogEntry entry) async {
    _entries = [entry, ..._entries]..sort((a, b) => b.date.compareTo(a.date));
    await _persistEntries();
    notifyListeners();
  }

  Future<void> removeEntry(int index) async {
    if (index < 0 || index >= _entries.length) return;
    _entries.removeAt(index);
    await _persistEntries();
    notifyListeners();
  }

  Future<void> addKickSession(KickSession session) async {
    _kicks = [session, ..._kicks].take(kickHistoryLimit).toList();
    await _prefs?.setStringList(
        _kicksKey, _kicks.map((k) => k.encode()).toList());
    notifyListeners();
  }

  Future<void> toggleCheck(String id) async {
    if (_checks.contains(id)) {
      _checks.remove(id);
    } else {
      _checks.add(id);
    }
    await _prefs?.setStringList(_checksKey, _checks.toList());
    notifyListeners();
  }

  Future<void> toggleStep(String stepKey) async {
    if (_doneSteps.contains(stepKey)) {
      _doneSteps.remove(stepKey);
    } else {
      _doneSteps.add(stepKey);
    }
    await _prefs?.setStringList(_stepsKey, _doneSteps.toList());
    notifyListeners();
  }

  bool isStepDone(String stepKey) => _doneSteps.contains(stepKey);

  Future<void> resetAll() async {
    _entries = [];
    _doneSteps = {};
    await _prefs?.remove(_entriesKey);
    await _prefs?.remove(_stepsKey);
    _flags = {};
    await _prefs?.remove(_flagsKey);
    _kicks = [];
    await _prefs?.remove(_kicksKey);
    _checks = {};
    await _prefs?.remove(_checksKey);
    notifyListeners();
  }

  /// Plausible sample values for one entry, from the field's kind, with the
  /// keys the signature screens read filled in so the example looks like a
  /// real day rather than a row of zeros.
  Object? _sampleValue(LogField field, int index) {
    const byKey = <String, List<Object>>{
      'taken': [3, 2, 3],
      'missed': [0, 1, 0],
      'systolic': [134, 128, 131],
      'diastolic': [85, 82, 80],
      'pulse': [72, 74, 70],
      // A second reading sits a minute after the first, so the sample has to
      // be a real pair. Without this the example averages a real systolic with
      // a placeholder and shows a number nobody would believe.
      'systolic2': [131, 126, 129],
      'diastolic2': [83, 80, 79],
      'pulse2': [70, 72, 71],
      'pain_before': [5, 4, 4],
      'pain_after': [3, 3, 2],
      'mood': [7, 6, 8],
      'flushes': [4, 6, 3],
      'cigarettes': [0, 0, 0],
      'saved': [12, 13, 14],
      'loudness': [6, 5, 5],
      'distress': [4, 4, 3],
      'zones': ['Left toes, Right heel', 'Left sole', 'Right between toes'],
      'swelling': [2, 1, 1],
    };
    final fixed = byKey[field.key];
    if (fixed != null) return fixed[index % fixed.length];
    switch (field.kind) {
      case FieldKind.scale:
        return [4, 3, 5][index % 3];
      case FieldKind.number:
        // A number field gets a value inside its own range, not a placeholder
        // that reads as a measurement of something else.
        return ((field.min + field.max) / 2).round();
      case FieldKind.text:
        // No sample text. An English placeholder would be English content in an
        // Arabic app, and a translated one would be a sentence this app does not
        // own - the field belongs to the person.
        return '';
      case FieldKind.choice:
        return field.choices.isEmpty ? 'example' : field.choices.first.value;
    }
  }

  List<LogEntry> exampleEntries() {
    final now = DateTime.now();
    return List<LogEntry>.generate(3, (index) {
      final date = DateTime(now.year, now.month, now.day, 8 + index * 4)
          .subtract(Duration(days: index));
      return LogEntry(
        date: date,
        values: {
          for (final field in spec.logFields) field.key: _sampleValue(field, index),
        },
        note: '',
      );
    });
  }

  Future<void> _persistEntries() async {
    final encoded = jsonEncode(_entries.map((entry) => entry.toJson()).toList());
    await _prefs?.setString(_entriesKey, encoded);
  }
}
