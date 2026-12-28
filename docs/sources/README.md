# Source packs, weeks 25 to 42

Read on 2026-12-27. One file per week, plus the source URL audit. Each pack is source material for a card writer: a fact, the exact page it came from, the day it was read, and one line on the card it could become and who it is for. Where an entry gives a number, a phone number or a threshold, the source's own sentence is quoted under the Source line.

| Week | File | Entries | Spine |
|---|---|---|---|
| 25 | week-25.md | 58 | employer deadline, 25-week appointment, swelling and pre-eclampsia |
| 26 | week-26.md | 44 | clumsiness and balance, restless legs, Maternity Allowance |
| 27 | week-27.md | 65 | last week of the second trimester, the sleep rule, fit-to-fly |
| 28 | week-28.md | 44 | third trimester begins, RSV at 28 weeks, anti-D |
| 29 | week-29.md | 38 | the baby's own sleep and wake pattern, the sex-prediction myths |
| 30 | week-30.md | 30 | vivid dreams, side-lying for naps, the newborn list |
| 31 | week-31.md | 31 | position checks, breech at 31, the feeding question |
| 32 | week-32.md | 32 | vitamin K, cephalic presentation, palpitations |
| 33 | week-33.md | 29 | the hospital bag, group B strep, the fontanelles |
| 34 | week-34.md | 30 | lightening, the four maternity leave rules, no nursery needed |
| 35 | week-35.md | 26 | colostrum, the bra fitting, the pain relief options |
| 36 | week-36.md | 39 | ECV and the three breech options with the RCOG's numbers, labour timings, VBAC |
| 37 | week-37.md | 25 | full term, twins, the bump dropping |
| 38 | week-38.md | 24 | the last measurements, elective caesarean at 39, home birth |
| 39 | week-39.md | 26 | the show, the nine do-not-ignore signs |
| 40 | week-40.md | 25 | 60 seconds every 5 minutes, night versus daytime contractions |
| 41 | week-41.md | 42 | the risks from 41 named and now numbered from NICE NG207, induction as a choice, how induction works |
| 42 | week-42.md | 39 | no week page exists; built from the overdue, induction, ACOG and NG207 pages |

**Total: 647 entries.**

## Beyond the weeks

`postnatal-resourcing.md` is not a week pack and is not counted above. It re-sources the sixteen postnatal cards that cited `https://www.nhs.uk/pregnancy/labour-and-birth/after-the-birth/` (now a 404), claim by claim, with the live page, the quoted sentence and a verdict of carried, carried in part or no home.

The counts in the table and the total are counted from the files by `build-index.py`, never typed. Run `python3 docs/sources/build-index.py` after adding or removing an entry to rewrite them, or `python3 docs/sources/build-index.py --check` to fail when the README has drifted from the packs.

## What is still unread, and where a writer must not guess

These are places where a card would need a page this work has not read. They are listed so the gap is visible rather than filled with something plausible.

- **The RCOG Green-top guidelines 20a and 20b** behind the breech leaflet. The leaflet is read and its figures are in week 36; the guidelines are not, so no card should go past the leaflet.
- **The rest of the NHS week 39 "7 things you might not expect" and week 40 "8 tips for your labour".** Only the first two and first three were read.
- **The rest of the NHS week 35 pain relief list** past the epidural (water, TENS and anything after them).
- **Group B strep testing and antibiotics in labour.** The NHS and Tommy's pages read here describe what GBS is; neither describes the test or the treatment in the sections read.
- **Statutory Maternity Pay rules.** Only Maternity Allowance (GOV.UK) and the NHS leave-start rules were read.
- **The 43-week figures** in NG207's appendix A. Past the range any card covers.

## The app gaps these packs found

Not a research output, a list for whoever writes the cards. Every one of these is a subject the sources treat as important in the third trimester and the app currently has nothing on.

RSV vaccine at 28 weeks; anti-D at 28 weeks; vitamin K within 24 hours; feeding (including the woman who cannot breastfeed); pain relief in labour; induction and the 41-to-42-week decision; week 42 itself; ECV and the three breech options; VBAC; home birth; twins; group B strep; the show; the 60-seconds-every-5-minutes call rule; the nine do-not-ignore signs; the four maternity leave rules; Maternity Allowance; carpal tunnel; restless legs; colostrum; palpitations and the breathlessness red flags; the "no room left to kick" correction; the due date as a range rather than a date.

The source URL audit is in `url-audit.md`: 136 distinct URLs, 688 citations, and what each one does today.
