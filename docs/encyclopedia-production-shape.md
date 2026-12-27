# The encyclopedia: what week 21 says about the other 53

Week 21 was written first because it is the shape every other week copies. This
is what that one week cost, measured rather than estimated, and what it implies
for the rest of the app.

## What one week is, measured

| | Week 21 |
|---|---|
| Cards of its own | 23 |
| Cards rendered (with the 15 standing) | 38 |
| Groups | the baby 7, your body 8, appointments and tests 7, what to ask 4, what to avoid 7, when to call 5 |
| English body words | 1,004 (26.4 a card) |
| English with headings | 1,194 |
| Arabic body words | 909 (20 a card) |
| Sources | 6 NHS pages, one per card, each read on 27 December 2026 |
| Bodies outside the NHS | none this week |

The card cap is 55 words and it is a test, not a preference: a card that runs
past it is two ideas sharing a heading, and the fix is to split it.

The numbers below were measured when week 21 still carried its own copies of the
15 standing cards; they now live in one file, so a week's own count is 15 lower
than the words per week suggest.

## What one week cost

About 35 minutes of working time: 10 minutes reading the six NHS pages, 25
minutes writing 76 card bodies (38 English, 38 Arabic). The page, the model and
the tests were 20 minutes on top and are one-off - week 22 inherits all of it.

So the marginal cost of a week is the research and the writing, and the writing
is the part that cannot be rushed, because the Arabic is composed rather than
translated and a stiff Arabic card is the same defect as a machine-translated
one.

## What that implies for the whole app

There are 54 week-pages: 42 pregnancy weeks and 12 after the birth.

- At 38 cards and 1,194 words a week: **2,052 cards, about 64,500 English
  words, about 18 hours of research and writing**, plus a review pass.
- The settled target is about 143,500 words in nine sections. That target is
  **not reachable at 38 cards a week** - it needs about **88 cards and 2,300
  words a week**, roughly 4,750 cards and about 70 hours of research and
  writing.

The gap is a decision, not a maths problem. 88 cards a week is reachable by
depth rather than padding: one card per symptom instead of one card per group
of symptoms, a card per appointment instead of one per test, a card per
question she actually asks at that week. It would make a week page about 88
cards long, which is a lot to scroll, and the answer to that is the index the
owner already ruled on for long sections: a list of the week's cards above
them, so nothing has to be scrolled past to be found.

## Where the sources will come from

NHS has a page for every pregnancy week, so the spine holds for weeks 4 to 42.
The gaps I expect, and what fills them:

- **NICE** where the NHS page defers on a decision or a threshold: induction,
  group B strep, gestational diabetes, pre-eclampsia monitoring, VBAC.
- **RCOG** where a condition needs the obstetric body's own guidance: pelvic
  girdle pain, reduced fetal movements, preterm rupture of membranes.
- **WHO** only where neither of the above answers a question a pregnant woman
  will ask, which I expect to be rare in a UK app.

Expected mix: the pregnancy weeks about 85 per cent NHS, 10 per cent NICE, 5
per cent RCOG. The 12 weeks after the birth are thinner - the NHS pages there
are not week by week - so expect about half NHS and the rest split between NICE
and RCOG. Every card names the body it used; none says "guidelines".

## What this does not include

The nine sections (105 items today), the 33 foods and the red flags are outside
the 54 weeks. At card size with a source on each, they add roughly 18,000 words
- 105 section cards at about 120 words, 33 food cards at about 90, and the red
flags expanded from 5 entries into about 20 cards.

So the honest total for the settled target is 54 weeks at 88 cards plus about
18,000 words of sections: about 143,000 words and 4,900 cards.

## Week 22, measured at the rich shape

| | Week 21 (first sample) | Week 22 (rich shape) |
|---|---|---|
| Cards of its own | 23 | 73 |
| Cards rendered on the page | 23 + 15 standing | 73 + 15 standing |
| English body words | 1,004 (26.4 a card) | 1,953 (22.2 a card) |
| Arabic body words | 741 | 1,490 |
| Groups | 7 / 8 / 7 / 4 / 7 / 5 | 9 baby / 38 body / 8 appointments / 5 ask / 5 avoid / 8 flags |
| Sources | 6 NHS pages | 17 NHS pages |

The rich shape is not longer cards, it is more of them: the average card got
shorter as the week got deeper, because one idea per card is what makes seventy
of them readable.

## The standing group

The 15 cards that must be true in every week she opens - alcohol, caffeine, the
cheeses, the raw meat, the raw fish, smoking, the three movement flags, the
doppler, a fall, pelvic pain, and the three "ask" cards about classes, pelvic
floor and telling work - now live once, in `lib/data/standing_cards.dart`. No
week file carries a copy; a test fails if one does.

The week page renders them at the foot under "Every week" / "في كل أسبوع", with
a line saying they hold whatever week you are in. They are not in the week's
group counts and not in its card count, so a reader who opens week 22 without
having read week 21 still meets them, and week 22 still reports 73 rather than
claiming the 88 it renders.
