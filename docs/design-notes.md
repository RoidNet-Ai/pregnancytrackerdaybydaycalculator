# Design notes

## The rule that governs every screen

**Abundance of content does not prevent simplicity of reading, simplicity of
colours, and simplicity of presentation. Both hold at once and neither gives
way.** The encyclopedia gets big; every screen stays quiet. One primary colour,
comfortable reading, nothing crowded.

Content grows behind the surface, not on it. A section that holds forty entries
shows a list of forty, not forty cards on one screen. An article of three
thousand words is a page that reads like a page, not a card with a scroll
inside it. Depth is what is wanted; density is what was complained about.

Anyone who reads "more content" as licence to fill a screen has read it wrong.

## Reading, in the order that matters

1. **Spacing carries meaning.** Three gaps only, from `lib/core/theme/spacing.dart`:
   `gapS` 10 inside a group, `gapM` 18 between items, `gapL` 34 between
   sections. `SectionLabel` carries the large gap above and the small one below,
   so a section's rhythm is not re-typed on every screen. If two gaps are close
   enough that you cannot say which is which at a glance, they are the same gap
   and the rhythm is gone.
2. **Three registers on a card, not four.** A title, one subordinate line, and
   the body. Two facts about the same thing share the subordinate line rather
   than stacking a style each.
3. **Contrast, not colour.** Two inks: `onSurface` for what is read, a
   clearly darker `onSurfaceVariant` for what supports it, on a tinted page with
   white cards. Adding a colour to fix a hierarchy problem is the mistake the
   owner guessed at when he could not name what was wrong.
4. **A page has margins.** Body leading 1.68 Latin, 1.8 Arabic. Page margin 24,
   card padding 20. Text does not start almost at the glass, and a line inside a
   card is not asked to run edge to edge.
5. **Arabic is its own scale.** Arabic at the same point size reads smaller and
   tighter, so it gets more size and more leading than Latin
   (`buildTheme(spec, lang:)`), not one scale shared between two scripts.
6. **Never shrink to fit, never cut a word.** A label that needs two lines gets
   two lines. A card that gets too tall is answered by having fewer cards.

## The one block exempt from the card rule

The disclaimer at the foot of the week page is five lines with four
instructions in it, and by the card rule it should be split into four cards. It
is not, and it must not be.

The rule exists so a reader meets one idea at a time. This block is the one
place in the app where length is the point: it is the sentence that keeps the
app honest about not being a medical device, and splitting it into cards turns
a single safety statement into four separate things a reader can skip one of.
It also carries a legal shape - a record and a reminder, not a medical device,
it does not diagnose, it cannot tell you whether you or your baby are well,
always follow your midwife, GP or maternity unit and call the same day when
something changes - which reads as one sentence or not at all.

So: do not shorten it, do not split it into cards, do not move it behind a
link, do not fold it into a sheet. It is the only block in the app exempt from
the card rule, the exemption is the owner's decision of 27 December 2026, and a
later pass that "fixes" it is a regression.

The card rule applies to everything else, including a size block: a heading, a
sentence and a caveat is three registers for two facts, so the size block has
no heading and its sentence and caveat sit tight together beside the drawing.

## Writing the Arabic

The Arabic is written from the fact, not from the English sentence. That
distinction is the whole method and it was learned the hard way: the first
version of week 21's cards was correct Arabic built by rendering each English
sentence, and the owner read it and said it was hard to understand. A rendered
sentence keeps the English sentence's shape however good the grammar is, which
is the same defect as machine translation with better grammar.

So, for every card: read the source page's fact again, decide what a person
would say to a pregnant woman sitting in front of her, write that in Arabic,
and only then put the English beside it to check that the same facts survived.
Those are two different processes and only the second produces Arabic that
reads like Arabic.

Two habits come out of that and they carry every card:

1. **A waw-joined second clause is usually two sentences.** Arabic tolerates
   long coordination; a reader does not. "…وساقاه ممدودتان" became its own
   sentence because it is its own thought.
2. **A passive becomes someone doing something.** "يقاس ممدوداً لا منحنياً" is
   a sentence about a measurement; "نقيسه من أعلى رأسه إلى كعبه" is a person
   explaining one. Where the English is passive and abstract, the Arabic names
   who acts.

Common words only. مشيمة and رحم are right because they are the words her
midwife uses; a word the reader has to pause over is the wrong word, however
correct. Name the thing she would actually buy or ask for: "جهاز لسماع نبض
الجنين في البيت", not "جهاز نبض منزلياً", which is an English adverb order in
Arabic letters.

The test is reading it aloud. If it would not be said to a pregnant woman
sitting in the room, it is rewritten.
