import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/config/app_config.dart';
import '../../core/l10n/digits.dart';
import '../../core/l10n/strings.dart';
import '../../core/monetize/billing.dart';
import '../../core/monetize/paywall.dart';
import '../../core/monetize/rewarded_ad.dart';
import '../../core/state/app_state.dart';
import '../signature/gestation.dart';

/// AI assistant: general information in simple words, never diagnosis.
/// Free: 3 questions to start, then a rewarded video gives 1 more.
/// Pro: ask any time. The model lives on Muhammad's Cloudflare Worker;
/// no key ships in the app.
class AiPage extends StatefulWidget {
  const AiPage({super.key, required this.state});
  final AppState state;

  @override
  State<AiPage> createState() => _AiPageState();
}

class _Msg {
  const _Msg(this.text, this.mine, {this.urgent = false});
  final String text;
  final bool mine;
  final bool urgent;
}

class _AiPageState extends State<AiPage> {
  static const _freeKey = 'ai_free_left';
  final _controller = TextEditingController();
  final _scroll = ScrollController();
  final List<_Msg> _messages = [];
  int _freeLeft = 3;
  bool _busy = false;

  String get lang => widget.state.lang;
  bool get _pro => Billing.isPro.value;

  @override
  void initState() {
    super.initState();
    _messages.add(_Msg(t('ai_hello', lang), false));
    SharedPreferences.getInstance().then((prefs) {
      if (!mounted) return;
      setState(() => _freeLeft = prefs.getInt(_freeKey) ?? 3);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _setFree(int value) async {
    _freeLeft = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_freeKey, value);
    if (mounted) setState(() {});
  }

  int? get _week {
    final due = widget.state.dateFlag(kDueDateKey);
    if (due == null) return null;
    return (weeksPregnant(dueDate: due, now: DateTime.now()) + 1).clamp(1, 42);
  }

  Future<void> _ask() async {
    final question = _controller.text.trim();
    if (question.isEmpty || _busy) return;
    if (!_pro && _freeLeft <= 0) return;
    setState(() {
      _busy = true;
      _messages.add(_Msg(question, true));
      _controller.clear();
    });
    _jump();
    String answer;
    var urgent = false;
    try {
      final client = HttpClient()
        ..connectionTimeout = const Duration(seconds: 20);
      final request = await client.postUrl(Uri.parse(AppConfig.aiEndpoint));
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode({
        'question': question,
        'lang': lang,
        'week': _week,
      }));
      final response =
          await request.close().timeout(const Duration(seconds: 45));
      final raw = await response.transform(utf8.decoder).join();
      client.close();
      final decoded = jsonDecode(raw) as Map<String, Object?>;
      if (decoded['ok'] == true && decoded['answer'] is String) {
        answer = decoded['answer'] as String;
        urgent = decoded['urgent'] == true;
      } else {
        answer = t('ai_offline', lang);
      }
    } catch (_) {
      answer = t('ai_offline', lang);
    }
    if (!_pro && answer != t('ai_offline', lang)) {
      await _setFree(_freeLeft - 1);
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _messages.add(_Msg(answer, false, urgent: urgent));
    });
    _jump();
  }

  void _jump() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.jumpTo(_scroll.position.maxScrollExtent);
      }
    });
  }

  Future<void> _watchMore() async {
    final earned = await RewardedAds.show();
    if (earned && mounted) await _setFree(_freeLeft + 1);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final canAsk = _pro || _freeLeft > 0;
    return Scaffold(
      appBar: AppBar(title: Text(t('ai_title', lang))),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
            color: theme.colorScheme.primary.withValues(alpha: 0.08),
            child: Text(
              _pro
                  ? t('ai_disclaimer', lang)
                  : '${t('ai_free_left', lang).replaceAll('{n}', lat(_freeLeft))} · ${t('ai_disclaimer', lang)}',
              style: theme.textTheme.bodyMedium,
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_busy ? 1 : 0),
              itemBuilder: (context, i) {
                if (i == _messages.length) {
                  return Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(t('ai_wait', lang),
                          style: theme.textTheme.bodyLarge),
                    ),
                  );
                }
                final msg = _messages[i];
                return Align(
                  alignment: msg.mine
                      ? AlignmentDirectional.centerEnd
                      : AlignmentDirectional.centerStart,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    constraints: BoxConstraints(
                        maxWidth: MediaQuery.sizeOf(context).width * 0.85),
                    decoration: BoxDecoration(
                      color: msg.urgent
                          ? theme.colorScheme.error.withValues(alpha: 0.12)
                          : msg.mine
                              ? theme.colorScheme.primary
                              : theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      msg.text,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: msg.mine && !msg.urgent ? Colors.white : null,
                        height: 1.45,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (!canAsk)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FilledButton.icon(
                    onPressed: _watchMore,
                    icon: const Icon(Icons.play_circle_outline),
                    label: Text(t('ai_watch_more', lang)),
                    style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(54)),
                  ),
                  TextButton(
                    onPressed: () => showPaywall(context, lang: lang),
                    child: Text(t('ai_pro_more', lang)),
                  ),
                ],
              ),
            ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      enabled: canAsk && !_busy,
                      minLines: 1,
                      maxLines: 3,
                      style: theme.textTheme.bodyLarge,
                      decoration: InputDecoration(
                        hintText: t('ai_hint', lang),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 14),
                      ),
                      onSubmitted: (_) => _ask(),
                    ),
                  ),
                  const SizedBox(width: 10),
                  FilledButton(
                    onPressed: canAsk && !_busy ? _ask : null,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(72, 54),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24)),
                    ),
                    child: Text(t('ai_send', lang)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
