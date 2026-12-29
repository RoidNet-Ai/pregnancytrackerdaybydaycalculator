# Content organization — competitor study and chosen IA (2026-12-29)

Owner correction: written content opened as a long newspaper wall.
Study the best competitors and reorganize the whole app on best
practice. Tools tab was fine; the defect was content presentation.

## What the top competitors do (public web study, 2026-12-29)

- Flo: home is a visual week hero (baby illustration, "18 weeks",
  Details), then "My daily insights · Today" cards — log symptoms,
  "Your baby at 18 weeks" with a size-comparison visual, "Your body
  at 18 weeks", symptoms — then "What to expect at 18 weeks".
  Content was rebuilt from articles into short personalized
  "stories": weekly baby updates, weekly body changes, daily tips.
  Lesson: digestible cards timed to her week, not articles.
- What to Expect: week-by-week tracker (baby development, changing
  body), themed baby-size comparisons, visual countdown, daily
  tips tailored to stage, personalized checklist, journal.
  Lesson: size visual + countdown + one daily tip + checklist.
- BabyCenter: day-by-day calendar, fetal images each week, weekly
  checklists and reminders, food ideas, tools (names, due-date
  calculator) behind doors, articles searchable.
  Lesson: calendar/now first, depth searchable behind doors.

## Chosen IA for this app

- Today (now-first): organized hero (Week X · Day Y, one-line
  subtitle, progress + percent, due date / days left / baby size
  in a tidy grid, one "Open this week" button opening the current
  week only) → "For you now": baby this week, your body, one thing
  to do (next step) as short cards → one stage tool (visits early,
  kick counter from week 20, contraction timer from week 36) →
  assistant → rewarded entry → safety door. No 6-tool grid, no
  names/guides/postpartum scattered on home.
- Week page: short colored cards (baby / what you may feel / your
  body / size visual / tip), each a few lines with "Read more"
  expanding in place; tickable steps; previous/next week buttons;
  "week in full" door.
- Week in full: search + group filter chips (baby, body,
  appointments, ask, avoid, when to call, every week) with counts;
  short cards only, expand in place. No index + 80 full cards dump.
- Guide: topic doors with counts; search jumps to matching short
  answers; a topic is short answer cards expanding in place.
- Weeks tab: tidy list only, current week marked, free labeled;
  tap opens that one week page.
- Tools: labeled groups Track / Learn / Calculators / After birth /
  More; one door per feature; no duplicates of Weeks/Log tabs.
- My log: one primary add button, summary door, history grouped
  by month.
- Every long text (week fields, week cards, guide answers, shared
  sets, 3am cards, postpartum cards) renders through ShortText:
  first short chunk, "Read more" opens the rest in small spaced
  paragraphs. Safety (red flags) stays fully visible.
  Nothing deleted; density became depth behind simple doors.

## Free vs Pro (exact, from code, made truthful 2026-12-29)

Before: paywall claimed "Every week and guide, open" although weeks
and guide were already free for everyone — misleading.

Now, stated in-app on the paywall (AR+EN):
- Free: all 42 pregnancy weeks + week cards + guide + foods +
  checklist + all tools + log + postpartum; 3 assistant questions
  (rewarded video = +1); baby names 14 of 40 girls and 14 of 40
  boys (35% each; rewarded video = +10 more, shared counter).
- Pro: no ads (banner/interstitial/app-open/native/rewarded),
  assistant any time, all 80 names, kick-session history,
  appointment sheet. Paywall close → discount offer → home.
- Fail-closed: billing failure keeps free open, Pro locked.
