#!/usr/bin/env python3
"""Regenerate lib/data/app_spec.dart from content/weeks.json.

The week content is data. This script is the only thing that writes the weeks
list in lib/data/app_spec.dart, and it writes nothing else: the food library,
the red flags, the checklist and the rest of the file are authored by hand and
are preserved byte for byte.

Why it exists: the plan's 54 week entries were being assembled by hand, and on
26 December that assembly silently put a recovery week's text on a pregnancy
week, because the recovery weeks reuse the numbers 1 to 12 after week 42. A
generator cannot make that mistake - it writes the list in file order, and
phase comes from the data rather than from a number.

Run it after any edit to content/weeks.json:

    python3 tools/gen.py

It is idempotent: running it twice produces the same bytes, and running it on a
tree that is already current changes nothing. The check in
RoidNet-Ai/roidnet-workflows runs exactly that and diffs the result, so a
content file that has drifted from the committed Dart is a red run rather than
a surprise for whoever edits next.

Exit codes: 0 written or already current, 1 the data is not usable.
"""
import json
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, 'content', 'weeks.json')
TARGET = os.path.join(ROOT, 'lib', 'data', 'app_spec.dart')

# The order the fields appear in each Week(...) literal. The generator owns the
# order so a content edit never reorders the file.
FIELDS = (
    'titleEn', 'titleAr',
    'sizeEn', 'sizeAr',
    'developmentEn', 'developmentAr',
    'symptomsEn', 'symptomsAr',
    'bodyEn', 'bodyAr',
    'tipEn', 'tipAr',
)
PHASES = ('pregnancy', 'afterBirth')


def quote(text):
    """A Dart single-quoted string. Backslash first, then the quote itself."""
    return "'" + text.replace('\\', '\\\\').replace("'", "\\'") + "'"


def render_week(week, index):
    phase = week.get('phase')
    if phase not in PHASES:
        raise SystemExit('week at position %d has phase %r, expected one of %s'
                         % (index + 1, phase, ', '.join(PHASES)))
    number = week.get('weekNumber')
    if not isinstance(number, int):
        raise SystemExit('week at position %d has no integer weekNumber' % (index + 1))

    lines = ['    Week(', '      phase: WeekPhase.%s,' % phase,
             '      weekNumber: %d,' % number]
    for field in FIELDS:
        value = week.get(field)
        if value is None:
            continue
        if not isinstance(value, str):
            raise SystemExit('week %d field %s is not a string' % (number, field))
        if value.strip() == '':
            continue
        lines.append('      %s: %s,' % (field, quote(value)))
    steps = week.get('steps') or []
    if steps:
        lines.append('      steps: [')
        for step in steps:
            if not isinstance(step, dict) or 'en' not in step or 'ar' not in step:
                raise SystemExit('week %d has a step without en and ar' % number)
            # A step says something she should do, so it carries the page it came
            # from. The model has no field for it - a step is a pair of strings -
            # so the source is written above the step where anyone editing the
            # content can see it, and the data keeps it as a field.
            source = step.get('source')
            if source:
                if not source.startswith('https://'):
                    raise SystemExit('week %d has a step with a source that is not a URL' % number)
                lines.append('        // source: %s' % source)
            lines.append('        PlanStep(%s, %s),' % (quote(step['en']), quote(step['ar'])))
        lines.append('      ],')
    lines.append('    ),')
    return '\n'.join(lines) + '\n'


def render(weeks):
    return '  weeks: [\n' + ''.join(render_week(w, i) for i, w in enumerate(weeks)) + '  ],\n'


def main():
    with open(DATA, encoding='utf-8') as handle:
        payload = json.load(handle)
    weeks = payload.get('weeks')
    if not isinstance(weeks, list) or not weeks:
        raise SystemExit('content/weeks.json has no weeks')

    # The two halves of the plan, and the order they appear in. A recovery week
    # before the last pregnancy week would appear in the middle of a pregnancy.
    pregnancy = [w for w in weeks if w.get('phase') == 'pregnancy']
    recovery = [w for w in weeks if w.get('phase') == 'afterBirth']
    if len(pregnancy) + len(recovery) != len(weeks):
        raise SystemExit('a week has a phase that is neither pregnancy nor afterBirth')
    if weeks[:len(pregnancy)] != pregnancy:
        raise SystemExit('the pregnancy weeks are not first in content/weeks.json')
    if [w.get('weekNumber') for w in pregnancy] != list(range(1, len(pregnancy) + 1)):
        raise SystemExit('the pregnancy weeks are not numbered 1 to %d in order' % len(pregnancy))
    if [w.get('weekNumber') for w in recovery] != list(range(1, len(recovery) + 1)):
        raise SystemExit('the recovery weeks are not numbered 1 to %d in order' % len(recovery))

    with open(TARGET, encoding='utf-8') as handle:
        source = handle.read()
    start = source.index('  weeks: [')
    end = source.index('\n  ],\n', start) + len('\n  ],\n')
    # Everything outside the weeks list is hand-written and untouched.
    updated = source[:start] + render(weeks) + source[end:]

    if updated == source:
        print('app_spec.dart is already current (%d weeks, %d pregnancy, %d recovery)'
              % (len(weeks), len(pregnancy), len(recovery)))
        return 0
    with open(TARGET, 'w', encoding='utf-8') as handle:
        handle.write(updated)
    print('wrote lib/data/app_spec.dart: %d weeks, %d pregnancy, %d recovery'
          % (len(weeks), len(pregnancy), len(recovery)))
    return 0


if __name__ == '__main__':
    sys.exit(main())
