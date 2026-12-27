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
