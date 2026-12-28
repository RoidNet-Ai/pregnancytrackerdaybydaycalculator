# Competitor Study — Pregnancy Tracker Rebuild

App: `com.roidnet.pregnancytrackerdaybydaycalculator`
Store name: Pregnancy Tracker & Bump Baby / Arabic name given in brief.
Current state given in brief: 10K+ installs, 3.4 rating. Arabic + English, step-by-step simple UX, rich week-by-week content, tracking only, no medical diagnosis claims. Monetization: generous free tier, ads (5 formats), Pro paywall + discount offer.

Date of this study: 2026-12-28. Sources are dated in the source list. Prices and ratings change by country and storefront; every number below is tied to its source and date. Anything not verified is marked **unverified**.

## 1. Executive verdict

1. The global giants (What to Expect, BabyCenter, Ovia, The Bump) are free and ad/data funded. We cannot win by charging for basic week-by-week content. We win on: full Arabic RTL content (the giants are English-first with no or thin Arabic), no account wall, offline use, calm step-by-step UX, honest pricing, and privacy (no tracking, no data sale).
2. The Arabic market is large and already proven: the top Arabic pregnancy calculator has 5,000,000+ Play installs and about 198,000 ratings at 4.6. Arabic users do pay: one Arabic app lists a $67.00/year gold plan on Apple, another lists $9.99/year. The gap between those two is our pricing space.
3. The number 1 complaint everywhere, Arabic and global, is ads and upgrade prompts blocking basic use. The number 2 complaint is paywall traps: confusing overlapping prices, weekly plans, free-trial charges, and features that used to be free moving behind Premium.
4. Recommended Pro price: **$4.99/month, $24.99/year, $49.99 lifetime**. Discount offer on paywall close: **$14.99/year, $34.99 lifetime**. Reasoning in section 6.

## 2. Arabic-market competitors

### 2.1 Table

| App | Developer / package | Installs (Play) | Rating | Monetization | Notes |
|---|---|---|---|---|---|
| Hasibat al-Haml - Mutaba'at al-Haml (pregnancy calculator / tracker) | Atahdak.com, `cc.hayah.pregnancycalc`, Saudi Arabia | 5,000,000+ band; trackers estimate 7.3M total installs, about 60K/month | 4.6, about 198,665 ratings (Play, Dec 2026); 4.72 in Saudi storefront | Free, contains ads, **no in-app purchases seen** — there is no paid way to remove ads | Since Dec 2014. Hijri + Gregorian calendar, due date, weekly info, reminders, community. Top Free Health & Fitness ranks in Algeria, Saudi Arabia and others |
| Al-Malika: Hasibat al-Haml wa al-Dawra (The Queen: pregnancy + period calculator) | Madar Software, `com.madarsoft.queen` | 5,000,000+ band; 5,651,434 exact count saved 2026-12-23; about 72K installs in prior 30 days | 4.6, 46,532 ratings (Play, 2026-12-23); Apple 4.6 / 270 ratings in one storefront, 4.4 / 1.1K in another | Free with ads + IAP. Apple lists **AlMalika Gold Annual Plan $67.00**. Paid version removes ads | Period + ovulation + pregnancy in one app, Hijri dates, community forum, paid doctor consultations mentioned in reviews (about 50 AED per one review). Ranked #3 Top Free Health & Fitness in Egypt on 2026-12-23 |
| Hasiba wa Mutaba'at al-Haml MammyApp | Mammy.app, `com.felsekka`, Egypt | 1,000,000+ band; trackers estimate 1.3M installs, about 6.4K/month | 4.66, 17,560 ratings (AppBrain, Sep 2026) | Free, **no ads listed, no IAP listed**; money comes from an in-app shopping section for mother/baby products | Week-by-week detail, daily tips, birth articles, shopping. Data safety label in one crawl: personal info and photos collected, data not encrypted in transit |
| HamilGuide: Pregnancy Tracker | Hamil Guide, `com.dalil.elhwamelss` | 100,000+ band; trackers estimate 310K installs | 4.25, about 1,314 ratings (Nov-Dec 2026) | Free, contains ads; IAP **unverified** | Calculator with 3 methods (LMP, due date, conception date). 4 languages: Arabic, English, French, Kurdish. Dark mode. Explicit "education and personal tracking only, not medical advice" note |
| Daleel al-Hamel (Pregnancy Guide) | Mohamed Kenawy, Apple | Installs **unverified** (Apple does not publish) | Rating **unverified** in sources found | Free with ads + IAP: **Premium $9.99/year, $5.99/6 months** (Apple listing, Dec 2026) | Claims offline use, week-by-week, daily info, 1200+ baby names, community chat and voice calls. Low price anchor for Arabic market |
| Hasibat al-Haml bil-Asabee' wal-Ashhur (by weeks and months) | Mobdi3, `com.hasibahaml.pro` | 115,897 installs measured 2026-12-04 | 563 ratings; rating value in source was inconsistent, treat as **unverified** | **Unverified** | Arabic baby names with meanings; Hijri calculator listed as "coming soon" — a promised feature not yet shipped |
| SuperMama "Tis'at Ashhur" (Nine Months) | SuperMama (Arabic parenting platform) | **Unverified** — no current store numbers found; platform page last updated 2024-09-05 | **Unverified** | **Unverified** | Arabic content brand with week-by-week tracking. Its strength is Arabic editorial content, which global apps lack |
| Momsline (Arabic UI) | Arthur Ivanov, Apple | **Unverified** | **Unverified** | **Unverified** | Warning example: Arabic interface but weekly articles and community currently in English only, per its own listing (Dec 2026). Thin Arabic is a real, visible defect in this market |

Also relevant: a Hijri pregnancy calculator by an individual developer (about 54.5K downloads, 4.63 from 1.6K ratings, checked 2026-12-18) supports EDD from Gregorian or Hijri dates, ultrasound, and IVF — proof that Hijri + IVF/ultrasound dating is expected by Arabic users, not a nice extra.

### 2.2 Repeated negative-review complaints, Arabic apps

Evidence from Play/App Store reviews and 1-3 star review analyses, Dec 2026:

1. **Excessive, intrusive ads — the top complaint in every Arabic app checked.**
   - Hasibat al-Haml (Atahdak): "The app is useful and has good features, but the user experience is affected by excessive ads. It would be much better if there were an option to purchase the app or subscribe to a premium version to remove advertisements." (Play review, 2026-01-24). There is still no paid ad-removal option — an open gap we can fill.
   - Al-Malika: 1-3 star analysis (55 recent reviews, updated 2026-12-24) groups complaints as excessive intrusive ads, crashes/freezes, inaccurate cycle information. Store reviews in Arabic say the same: ads are annoying, app is slow and freezes when editing data (Play, 2026-10-11); "ads are many, it freezes a lot, everything is unclear" (Apple review, undated in crawl).
2. **Updates breaking dates and losing data.**
   - Hasibat al-Haml: "The latest update is really bad. It messed up the dates and pregnancy weeks." (Play, 2026-10-09).
   - Al-Malika: after an update the app would not open and the user lost her last-period date when she needed it (Apple review); another review summary reports 5 months of recorded data deleted suddenly after a year of use; another says dates she had saved were deleted.
   - Al-Malika date-picker bug: user could not select 21 November because the last selectable day shown was 11 November (Play, 2026-12-02).
3. **Crashes, freezing, slowness after updates** — repeated for Al-Malika on both stores; developer replies ask users to email support.
4. **Free-trial / subscription surprise charge.** One Al-Malika review summary: accepted a 3-day free trial offer, then an annual subscription amount was withdrawn without clear consent; support ignored the complaint. This is exactly the paywall-trap pattern users fear.
5. **Paid consultation quality.** One Al-Malika review: paid about 50 AED for a doctor consultation, got a superficial answer, follow-up ignored. Lesson: do not sell medical consultation; tracking-only positioning avoids this.
6. **Notification control.** Al-Malika user asked how to stop pregnancy/marriage notifications while keeping period notifications (Play, 2026-12-12) — users want per-topic notification switches.
7. **Shopping lag** in MammyApp (older review, 2022): scrolling products lags. Minor, but shows commerce inside a tracker hurts the core experience.
8. **Login blocking.** Hasibat al-Haml comment: on Samsung S26 the login button sits under the phone navigation bar and the user cannot log in (AppBrain comment crawl, 2026). Account walls plus layout bugs lock users out of their own data.

### 2.3 What Arabic competitors do well (do not underestimate)

- Hijri calendar support (Atahdak, Al-Malika) — expected in Saudi/Gulf market.
- Community/forum in Arabic (Atahdak, Al-Malika, Daleel al-Hamel) — global apps have no Arabic community.
- Period + ovulation + pregnancy continuity (Al-Malika) keeps users before and after pregnancy.
- Simple Arabic language and cultural fit (SuperMama, MammyApp).
- Very large install bases and 4.6 ratings: these are not weak apps; a rebuild at 3.4 rating must beat them on experience, not just match features.

## 3. Global competitors

### 3.1 Price ladder (USD, checked Dec 2026 unless noted)

| App | Free tier | Paid tier | Rating (source, date) |
|---|---|---|---|
| What to Expect | Free, ad-supported, no paid tier found | None | 4.9, 382,362 ratings (App Store count in Dec 2026 review roundup) |
| BabyCenter | Free, ad-supported, no IAP rows on US Apple page (captured 2026-09-13) | None | US Apple 4.9 / 296,000; Play 4.9 / about 1.52M (2026-09-13) |
| Ovia Pregnancy | Free consumer app; employer/health-plan channel pays | None for consumers | 4.8 / 91K (App Store, Dec 2026 roundup) |
| The Bump | Free | None | **Unverified** here |
| HiMommy | Free basic; contraction counter and checklists are Premium | $2.99/month; $29.99/year; overlapping 12-month prices listed | 4.8 / 5,600 (Dec 2026) |
| Pregnancy+ (Philips) | Free with ads; week guides, due-date calc, weight log, names free; kick counter, contraction timer, hospital bag, birth plan are Premium or $3.99 tools bundle | $5.99/month; $34.99/year (also $29.99 annual row listed); $3.59/week row also listed | US Apple 4.8 / 76,000; Play 4.8 / about 3.67M reviews (2026-09-13) |
| Sprout Pregnancy | Free basic; full 3D and journal export Premium | $12.99/month; $49.99/year (also $59.99 yearly row seen) | 4.7 / 25K (Dec 2026) |
| Flo | Core cycle tracking free; pregnancy detail and insights Premium | About $47.99-$59.99/year in brief sources; one Dec 2026 roundup lists $59.99/year; App Store lists 10 purchases from $1.99 to $59.99 without clear durations | 4.6-4.7 (store-dependent, Dec 2026) |
| Glow Nurture | Free basic | $29.99/3 months; $59.99/year after trial on listing, $69.99/year on Glow pricing page in Dec 2026 roundup; **$79.99 lifetime** on listing | 4.8 / 30K (Dec 2026) |

Note the confusion itself: Pregnancy+, Sprout, HiMommy and Flo all show multiple overlapping prices for the same period. Reviewers and guides repeatedly warn "check which plan you are buying". One clean price per period is a differentiator.

### 3.2 Repeated negative-review complaints, global apps

1. **Upgrade prompts and ads blocking basic use — Flo is the worst case.** Analysis of 250 written US App Store reviews from 2026-12-02 to 2026-12-19: 121 gave 1-2 stars, and at least 70 of those 121 complain about pop-ups, ads or being pushed to subscribe. One reviewer had to click through several offers while a nurse waited for her last-cycle date. Others report offer screens with no close button, forcing app restart. Healthline summary (2026-09-18): most repeated complaint is features once free moved behind Premium plus frequent subscription prompts.
2. **Paywall after data entry / tools locked.** Sprout: roughly $60 subscription only surfaces after entering all your data. Pregnancy+: kick counter and contraction timer behind Premium; one review aggregator lists "paywall after 14 weeks" as a complaint. HiMommy: after an update almost everything went behind a subscription while content repeats free apps, with constant payment prompts.
3. **Ads even after paying.** Glow Nurture reviewers report ads showing after buying Premium. This destroys trust in paying at all.
4. **Irrelevant and inappropriate ads.** What to Expect users report alcohol ads in a pregnancy app and irrelevant ads generally (Dec 2026 roundup). BabyCenter: ad density described as highest in category by reviewer count in a 1-3 star analysis (early 2026); Play reviews in May 2026 criticised ad pop-ups. Ad density reportedly rises in the third trimester, when users are most tired.
5. **Wrong dates / due-date math.** Pregnancy+ top complaints include inaccurate due date and week calculations. What to Expect due-date math complaints in reviews. Flo pregnancy mode: no IVF entry options (transfer date, 3-day vs 5-day embryo) even though free Apple Health has them (App Store review, 2026 crawl).
6. **Privacy and data sharing.** Flo shared health data with Facebook/Google/others 2016-2019; FTC settlement 2021; $8M Flo settlement in 2025 (Google $48M), both denied allegations; Mozilla testing in July 2026 found no health data going to ad partners, score 7/10. What to Expect and BabyCenter (Ziff Davis): App Store labels list data used to track you; Mozilla flagged both; policy permits selling/transferring online data to advertisers and buying broker data. Surfshark comparison May 2026: 80% of 10 pregnancy/baby apps shared data with third parties; BabyCenter declared the most, 16 kinds of data, all shared. Ovia: Labcorp-owned, employer channel, policy permits selling de-identified data; heaviest negative volume on employer-privacy angle in 1-3 star analysis. Account deletion friction: a What to Expect reviewer had to email the company and fill a form to delete an account; marketing emails from unknown companies could not be stopped.
7. **Account walls.** BabyCenter account required; Ovia email + password account; What to Expect "you pay with your email address, marketing starts quickly". Forced sign-up wall rated high severity in a 59-woman survey case study.
8. **Pregnancy loss handling.** Research on 166 pregnancy apps (University of Michigan, 2021): 72% did not account for loss at all, 18% allowed reporting with no support, 10% linked out. Pregnancy+ featured reviews criticise loss-to-new-pregnancy flow (developer says profile may need wiping) and restore-purchase failures (2020-2025). Consumer Reports noted differing miscarriage handling and mostly disappointing privacy/security across What to Expect, Ovia, BabyCenter, Pregnancy+ (2024 evaluation, cited 2026).
9. **Crashes / loading bugs / data loss.** Pregnancy+ reviews: freezing and crashing after updates, articles not loading. Glow Nurture: years of saved bump photos lost with no recovery; lifetime subscription not relinking for second baby, support unresponsive (App Store review). BabyCenter postpartum-mode bug after birth logged (Play, May 2026).
10. **Overwhelm and clutter.** Glow Nurture described as accumulating clutter; busy home screens and product/registry content in free giants; community forums can be hostile (What to Expect reviewer got cruelty when asking for support, Oct 2026 roundup).
11. **Thin or missing Arabic.** BabyCenter languages: English, German, Portuguese, Spanish (no Arabic). Ovia: English and Spanish. What to Expect: 3 languages in one comparison table, English-first. Pregnancy+ lists 14 languages and Flo 21-30+, but Arabic depth/RTL quality is **unverified**; the Arabic-first apps above exist precisely because globals do not serve Arabic well. Momsline example shows even "Arabic UI" apps ship English articles.
12. **Billing and support failures.** Flo: partner sharing charged both partners full price, refund refused after 3 contacts; trial deleted but charges continued months later. HiMommy: charges for things never signed up for. Glow: support does not respond.

## 4. Top 8 complaints to design against (ranked by repetition)

1. Ads / upgrade prompts blocking basic use (Flo, BabyCenter, Al-Malika, Atahdak, What to Expect).
2. Paywall traps: confusing overlapping prices, weekly plans, trial surprise charges, free features moved behind Premium (Flo, Pregnancy+, Sprout, HiMommy, Al-Malika trial review).
3. Wrong dates: due-date/week math errors, updates messing up dates, no IVF/ultrasound dating (Pregnancy+, What to Expect, Atahdak, Flo).
4. Data loss and crashes after updates (Al-Malika, Glow Nurture, Pregnancy+).
5. Privacy: tracking labels, data sale, employer sharing, marketing emails, hard account deletion (Flo, What to Expect, BabyCenter, Ovia).
6. Account wall before value (BabyCenter, Ovia, What to Expect; Arabic login-button bug).
7. Thin Arabic: no Arabic in giants; Arabic UI with English articles in smaller apps.
8. Loss-insensitive design: no graceful way to end a pregnancy, reminders keep coming (72% of 166 apps in 2021 study; Pregnancy+ restart friction).

## 5. Feature matrix

Legend: Yes = present in sources; Partial = limited or paywalled; No = absent in sources; ? = unverified, do not claim. "Ours" is the planned set from the brief.

| Feature | Ours (planned) | Atahdak (Arabic) | Al-Malika (Arabic) | MammyApp | What to Expect | BabyCenter | Ovia | Pregnancy+ | Flo | HiMommy |
|---|---|---|---|---|---|---|---|---|---|---|
| Week-by-week content, full Arabic RTL | Yes | Yes (Arabic) | Yes (Arabic) | Yes (Arabic) | No Arabic found | No Arabic | No Arabic | 14 languages, Arabic depth ? | 21-30+ languages, Arabic depth ? | 14 languages, Arabic ? |
| Week-by-week English | Yes | ? | ? | Partial | Yes | Yes | Yes | Yes | Yes | Yes |
| Colored simple blocks, one step per page | Yes | ? | No (clutter complaints) | ? | No (busy, ads) | No (busy) | Partial | Partial | No (pop-ups) | Partial (simple daily) |
| Due-date calc: LMP | Yes | Yes | Yes | Yes | Yes | Yes | Yes | Yes | Yes | Yes |
| Due-date calc: IVF | Yes | ? | ? | ? | ? | ? | ? | ? | No (review complaint) | ? |
| Due-date calc: ultrasound | Yes | ? | ? | ? | ? | ? | ? | ? | ? | ? |
| Hijri calendar dates | Recommended add (see below) | Yes | Yes | ? | No | No | No | No | ? | ? |
| Kick counter | Yes | ? | ? | ? | Yes | Yes | Yes | Partial (Premium) | ? | Yes (Premium for some tools) |
| Contraction timer | Yes | ? | ? | ? | ? | Yes | ? | Partial (Premium) | ? | Partial (Premium) |
| Weight / symptom / mood log, editable | Yes | ? | Partial (data-loss complaints) | ? | Yes | Yes | Yes (strong) | Weight log yes | Yes (Premium insights) | Journal yes |
| Appointments / reminders | Yes | Yes (alerts) | Partial | Daily tips | ? | ? | ? | ? | ? | ? |
| Checklists (hospital bag etc.) | Yes | ? | ? | Shopping instead | Registry | Registry | ? | Partial (Premium) | ? | Partial (Premium) |
| Food safety guide | Yes | ? | ? | ? | Articles | Articles | Articles | Articles | Articles | Dietary guidance Premium |
| Baby names | Yes | ? | ? | ? | Yes | Yes | ? | Yes (thousands) | ? | ? |
| Postpartum 12 weeks | Yes | ? | ? | Baby products | Yes (newborn log) | Yes | Yes | Partial | Partial | Yes (baby tracking) |
| AI assistant | Yes | No | Paid human consult (complaints) | No | Community answers | ? | Insights (boilerplate complaints) | ? | Health Assistant Premium | ? |
| Offline use | Yes | ? | ? | ? | ? | ? | ? | ? | ? | ? |
| No account needed | Yes | No (login seen) | ? | ? | No (email) | No (required) | No (email+password) | ? | Account-based | ? |
| Community | Not planned | Yes (Arabic) | Yes (Arabic forum) | ? | Yes (large, moderation complaints) | Yes (Birth Clubs) | ? | ? | ? | ? |
| Loss / end-pregnancy path | Recommended add | ? | ? | ? | ? | ? | Yes (Report a loss in profile) | Partial (wipe profile) | Articles, flow ? | ? |
| Twins mode | ? decide | ? | ? | ? | Yes | ? | ? | Limited (complaint) | ? | ? |

Gaps the matrix exposes:

- Nobody verified offers the full planned set in Arabic + English with no account and offline. That combination is the product.
- Hijri dates are not in the planned set but both top Arabic apps have them. Add Hijri display for due date and appointments; it is cheap and expected in Gulf market.
- A loss/end-pregnancy path is not in the planned set. Add it: one quiet setting, stops reminders and countdown, keeps or deletes data by user choice. 72% of apps ignore this; doing it well is a trust feature, and it protects rating.
- Community is the one big feature we do not plan. Arabic community is a real strength of Atahdak/Al-Malika. Do not build a forum at launch (moderation cost, hostile-forum complaints); beat them on calm tracking instead. Revisit later only with moderation plan.
- 3D baby models (Pregnancy+, Sprout, HiMommy, Glow) are not in the planned set. Colored blocks + good illustrations must carry visual quality; do not claim 3D parity in listings.

## 6. Pricing recommendation

### 6.1 Recommended prices (USD base, store-localized)

| Product | Price | Discount offer (paywall close) |
|---|---|---|
| Pro monthly | $4.99/month | No discount monthly (keep simple) |
| Pro yearly | **$24.99/year** | **$14.99/year** (40% off) |
| Pro lifetime | **$49.99** one-time | **$34.99** one-time (30% off) |

Rules that come with these prices:

- Exactly one price per period on the paywall. No weekly plan. No overlapping annual rows. This alone beats Pregnancy+/Sprout/HiMommy/Flo listings, which guides warn are confusing.
- Yearly is the hero plan: pregnancy (about 9 months) + postpartum 12 weeks fits inside one year. Say so plainly on the paywall: "One year covers pregnancy and the first 12 weeks after birth."
- Lifetime is for the next pregnancy: "Pay once, use again for your next baby." Glow charges $79.99 lifetime; ours at $49.99 is clearly better value without being cheap.
- Discount offer shows once on first paywall close, with the real discount products and prices, per standing rule. Closing it goes home. No countdown timers, no fake crossed-out prices beyond the real standard price.
- No free trial that converts silently. If a trial is offered, state the charge date and price on the same screen in large text. The Al-Malika and Flo trial-charge complaints show this is a rating killer.
- Free tier stays generous: full week-by-week AR+EN content, due-date calculator (all 3 methods), kick counter and contraction timer basics, logs. Pro removes ads and unlocks depth (full checklists, food safety full guide, AI assistant higher limits, postpartum full program, export). Never lock the kick counter or contraction timer basics — Pregnancy+ locking them is a named complaint, and these are safety-adjacent tools in late pregnancy.

### 6.2 Why not match the free giants at $0

- What to Expect, BabyCenter and Ovia are free because advertisers, registries, data buyers and employers pay. Their users pay with tracking labels, marketing email, registry promotion and ad density that rises in trimester 3. Our model is ads + optional Pro, no account, no data sale. The paywall copy should say exactly that: "No account. Your data stays on your phone. Pro removes ads."
- Arabic users already pay in this category: AlMalika Gold $67.00/year on Apple proves willingness to pay at the high end; Daleel al-Hamel $9.99/year proves a low-end anchor exists but with thinner trust (unverified rating/installs). $24.99/year sits between them: premium enough to signal quality, far below Al-Malika Gold and below every global paid yearly ($29.99 HiMommy is the cheapest global yearly found).

### 6.3 Why these numbers vs the ladder

- Yearly $24.99: undercuts HiMommy $29.99, Pregnancy+ $34.99, Sprout $49.99, Flo about $59.99, Glow $59.99-$69.99, AlMalika Gold $67.00. Best-value claim is honest: more Arabic depth than all of them, lower price than all paid rivals except the thin $9.99 Arabic anchor.
- Monthly $4.99: under Pregnancy+ $5.99, above HiMommy $2.99 (HiMommy monthly is a timer-only value; ours includes full AR+EN program). Monthly exists for late-pregnancy joiners (week 35+) who do not need a year.
- Lifetime $49.99: equals about 2 years of yearly; vs Glow $79.99 lifetime. Discount lifetime $34.99 equals one Pregnancy+ year — easy comparison in copy if needed, but do not name competitors in the app.
- Discount yearly $14.99: still above Daleel al-Hamel $9.99, so we never look like the cheapest thin app; it is a real 40% cut from $24.99, not a fake anchor.

### 6.4 Risks and checks before locking prices

- Store localization: Arabic-market purchasing power varies (Gulf vs Egypt/Levant/North Africa). Use store price tiers so Gulf prices hold value and Egypt/Pakistan-tier prices stay reachable. Verify final localized prices in both stores and RevenueCat match exactly.
- Ads revenue vs Pro conversion: with 5 ad formats, keep ad load below the complaint threshold (section 7.1). If interstitial/app-open frequency matches Flo/BabyCenter density, rating will follow theirs down. Our current 3.4 rating has no room for ad complaints.
- Do not price-test with weekly plans. Weekly $3.59 (Pregnancy+) annualizes to $186.68 and is named as a trap pattern.

## 7. Gap-by-gap: how we beat each complaint

### 7.1 Ads blocking basic use
- Banner above compact bottom bar, collapses when unfilled (standing rule). Interstitial only at natural breaks (after finishing a week page or checklist), never on app open into a tool, never during kick/contraction sessions. App-open ad only on return from background, capped per day, never in the first session. Native ads labeled "Ad" in lists. Rewarded entry visible before free limits run out.
- Hard caps to write into the build spec: no ad within 60 seconds of another full-screen ad; no full-screen ad in the first 3 sessions; close button always visible and large. Flo's no-close-button offers and BabyCenter pop-ups are the anti-pattern.
- Pro removes all ads, and that promise is tested on the release build (Glow's ads-after-paying complaint must be impossible: entitlement check before any ad request).

### 7.2 Paywall traps
- One price per period, no weekly plan, renewal price and date in large text, cancel path explained on the paywall itself.
- Paywall once after onboarding; closing shows the real discount offer once; closing that goes home (standing rule). No daily re-prompts. A quiet Pro entry stays in settings/home.
- Features that are free at launch stay free. Moving free features behind Premium is Flo/HiMommy's top complaint; do not repeat it in updates.

### 7.3 Wrong dates
- Three dating methods (LMP, IVF transfer date with embryo age, ultrasound date + gestational age at scan) with one clear "your due date comes from: ..." line the user can change. Flo lacks IVF entry; Arabic Hijri calculator proves demand.
- Show week as "Week 24 + 3 days" style everywhere consistently; unit-test date math across month/year boundaries and Hijri conversion.
- Never silently change dates in an update. Migration test: install old version, set dates, upgrade, verify identical week/due date (Atahdak update complaint).

### 7.4 Data loss and crashes
- All logs (weight/symptom/mood, appointments, checklists) stored locally, editable and deletable, with export/backup by user action. Upgrade-migration tests before every release.
- Offline-first: every core screen works with no connection (Daleel al-Hamel advertises offline; giants assume accounts/cloud).

### 7.5 Privacy
- No account, no email capture, no tracking label, non-personalized ads, data stays on device. Say it in simple words on onboarding and paywall. This directly beats Flo/WTE/BabyCenter/Ovia labels and the Surfshark 80%-share finding.
- Delete-all-data button in settings that works instantly in-app (no email-and-form deletion like What to Expect complaint).

### 7.6 Account wall
- Full app usable with zero sign-up. Optional backup only if the user asks for it. Layout test on gesture-navigation phones so no button hides under the nav bar (Atahdak Samsung complaint).

### 7.7 Thin Arabic
- Full Arabic RTL for every screen, article, checklist and notification — not Arabic UI with English articles (Momsline defect). Simple Arabic, Latin digits everywhere (standing rule). English equally complete, not a reduced copy.
- Hijri date display alongside Gregorian for due date/appointments.

### 7.8 Loss-insensitive design
- Quiet "End pregnancy" path in settings: stops countdown, reminders and week notifications immediately; offers keep-or-delete data; no ads or paywall on that path; simple supportive words, no medical claims. Beats the 72% of apps that ignore loss and Pregnancy+ wipe-profile friction.

### 7.9 Overwhelm and clutter
- One step per page, large bold fonts, colored blocks for long text (standing design rule). Home shows: this week, days left, one next action. No registry, no shopping feed, no formula promotion (BabyCenter/WTE complaints; MammyApp shopping lag).
- Per-topic notification switches (week updates, appointments, kick reminder) — Al-Malika users asked for exactly this control.

### 7.10 Billing and support
- Restore purchases button visible in settings and paywall; test restore on fresh install (Pregnancy+/Glow complaints).
- Support email button (English UI) / WhatsApp button (Arabic UI) per standing contact rule; answer billing questions with store refund path explained in simple words.

## 8. Positioning line (honest, listing-safe)

"Full pregnancy tracking in Arabic and English. Week by week, simple steps, no account, works offline. Free with ads; Pro removes ads and unlocks everything."

Do not claim: medical advice/diagnosis, 3D models, community, doctor consultation, or "number 1" status. Tracking and education only, with a clear not-a-substitute-for-your-doctor note (HamilGuide wording is a good model).

## 9. Sources (with dates)

Arabic market:
- AppBrain, Hasibat al-Haml - Mutaba'at al-Haml (cc.hayah.pregnancycalc): 4.63, 196,317 ratings, 7.3M installs estimate, contains ads, updated 2026-09-30 in crawl. https://Www.appbrain.com/app/%D8%AD%D8%A7%D8%B3%D8%A8%D8%A9-%D8%A7%D9%84%D8%AD%D9%85%D9%84-%D9%85%D8%AA%D8%A7%D8%A8%D8%B9%D8%A9-%D8%A7%D9%84%D8%AD%D9%85%D9%84/cc.hayah.pregnancycalc
- Google Play listing cc.hayah.pregnancycalc, updated 2026-12-14: 4.6, 196K reviews; reviews dated 2026-10-09 (dates messed up) and 2026-01-24 (excessive ads, wants paid option). https://play.google.com/store/apps/details?id=cc.hayah.pregnancycalc&hl=en&gl=us
- AppRankTrends cc.hayah.pregnancycalc (Saudi): 4.72, 198.7K ratings, contains ads, no in-app purchases, v3.0.8 2026-12-14. https://appranktrends.com/app/android/cc.hayah.pregnancycalc?country=sa
- ASO Lab cc.hayah.pregnancycalc: 5,000,000+ installs, 4.6, 198,680 ratings, 2026-12-07/08. https://getasolab.com/apps/cc.hayah.pregnancycalc
- ASO Lab Al-Malika (com.madarsoft.queen): 5,000,000+ installs, 5,651,434 exact, 4.6, 46,532 ratings, #3 Egypt Health & Fitness, 2026-12-23. https://getasolab.com/apps/com.madarsoft.queen
- Apple App Store Al-Malika: free + IAP, AlMalika Gold Annual Plan $67.00, 4.6/270 ratings in Bahrain storefront, reviews on ads, update data loss, crashes (crawled Dec 2026). https://apps.apple.com/bh/app/%D8%A7%D9%84%D9%85%D9%84%D9%83%D8%A9-%D8%AD%D8%A7%D8%B3%D8%A8%D8%A9-%D8%A7%D9%84%D8%AD%D9%85%D9%84-%D9%88-%D8%A7%D9%84%D8%AF%D9%88%D8%B1%D8%A9/id859154447
- Google Play Al-Malika (Arabic): 4.6, 46K reviews, updated 2026-12-10; reviews 2026-10-11 (slow, freezes, annoying ads), 2026-12-02 (date picker bug), 2026-12-12 (notification control request). https://play.google.com/store/apps/details?id=com.madarsoft.queen&hl=ar&pli=1
- Unstar Al-Malika 1-3 star analysis, updated 2026-12-24: 4.6, 46,592 ratings, 5,000,000+ installs; complaints = excessive intrusive ads, crashes/freezes, inaccurate cycle info. https://unstar.app/ar/app/com.madarsoft.queen/is-it-legit?country=en-US&platform=android
- MWM Al-Malika review summary (crawled Dec 2026): sudden data deletion, ads excessive, 3-day trial then annual charge complaint, paid consultation about 50 AED complaint. https://mwm.ai:443/apps/hsb-lhml-hsb-ldwrh-lmlkh/859154447
- AppBrain MammyApp (com.felsekka): 4.66, 17,560 ratings, 1.3M installs estimate, no ads, updated 2026-09-21. https://www.appbrain.com/app/%D8%AD%D8%A7%D8%B3%D8%A8%D8%A9-%D9%88%D9%85%D8%AA%D8%A7%D8%A8%D8%B9%D8%A9-%D8%A7%D9%84%D8%AD%D9%85%D9%84-mammyapp%E2%80%8E/com.felsekka
- Google Play MammyApp listing (crawl older, updated 2025-12-18 in one crawl): shopping section, daily alerts, data safety notes. https://play.google.com/store/apps/details?id=com.felsekka&hl=en_IN
- AppBrain HamilGuide (com.dalil.elhwamelss): 4.25, 1,314 ratings, 310K installs estimate, contains ads, updated 2026-11-24. https://www.appbrain.com/app/hamilguide-pregnancy-tracker/com.dalil.elhwamelss
- Google Play HamilGuide: 3 calculator methods, Arabic/English/French/Kurdish, tracking-only disclaimer, updated 2026-12-14. https://play.google.com/store/apps/details?id=com.dalil.elhwamelss
- Apple Daleel al-Hamel: offline claim, 1200+ names, Premium $9.99/year and $5.99/6 months (Dec 2026 crawl). https://apps.apple.com/mr/app/%D8%AF%D9%84%D9%8A%D9%84-%D8%A7%D9%84%D8%AD%D8%A7%D9%85%D9%84/id6784670237?l=ar
- AppMetis Hasibat al-Haml bil-Asabee' wal-Ashhur: 115,897 installs measured 2026-12-04. https://appmetis.com/apps/google-play/app--com.hasibahaml.pro
- AppDashboard Hijri Pregnancy Calculator: 54.5K downloads, 4.63/1.6K ratings, Gregorian/Hijri, ultrasound and IVF EDD, checked 2026-12-18. https://appdashboard.app/app/com.amr.hihripregnancy
- SuperMama Nine Months app page, updated 2024-09-05 (installs/rating unverified). https://www.supermama.me/posts/%D8%AA%D8%B7%D8%A8%D9%8A%D9%82-%D8%B3%D9%88%D8%A8%D8%B1%D9%85%D8%A7%D9%85%D8%A7-%D9%84%D9%85%D8%AA%D8%A7%D8%A8%D8%B9%D8%A9-%D8%A7%D9%84%D8%AD%D9%85%D9%84
- Apple Momsline Arabic listing (Dec 2026): Arabic UI, weekly articles/community currently English. https://apps.apple.com/eg/app/%D9%85%D8%AA%D8%A7%D8%A8%D8%B9%D8%A9-%D8%A7%D9%84%D8%AD%D9%85%D9%84-%D8%A3%D8%B3%D8%A8%D9%88%D8%B9-%D8%A7-%D8%A8%D8%A3%D8%B3%D8%A8%D9%88%D8%B9/id1518791565?l=ar

Global:
- WPlegible best pregnancy app roundup, prices checked Dec 2026: free giants, HiMommy $29.99/yr, Pregnancy+ $34.99/yr, Sprout $49.99/yr, Flo $59.99/yr, Glow $69.99/yr; WTE alcohol/irrelevant ads and due-date complaints; Glow ads after paying. https://www.wplegible.com/blog/best-pregnancy-app/
- LivingOutlook Pregnancy+ review, listings captured 2026-09-13: US IAP $5.99/mo, $34.99/$29.99 annual, $3.59/week, $3.99 tools; ratings; paywalled tools and loss-flow complaints. https://livingoutlook.com/womens-health/pregnancy-plus-review
- LivingOutlook Pregnancy+ vs BabyCenter, captured 2026-09-13: BabyCenter free, no IAP rows, US Apple 4.9/296K; ad pop-up and postpartum bug notes. https://livingoutlook.com/womens-health/pregnancy-plus-vs-babycenter
- AppBriefs Flo alternatives, Dec 2026: 250 US reviews 2026-12-02 to 2026-12-19, 121 at 1-2 stars, at least 70 complaining about pop-ups/ads/subscribe push; price confusion; FTC/settlement history; Mozilla July 2026 test. https://appbriefs.com/flo-alternatives/
- OmniFeed Flo review, checked 2026-11-24: Healthline 2026-09-18 summary of paywall complaints; Play reviewer 2026-06-17; privacy litigation summary. https://omnifeed.com/products/flo/
- Apple Flo reviews (crawled Dec 2026): IVF entry missing in pregnancy mode, partner double-charge, trial charge complaints, no-close-button offers. https://apps.apple.com/il/app/1038369065?see-all=reviews&platform=iphone
- Unstar 5 pregnancy apps 1-3 star analysis, early 2026: ad density rising in trimester 3, Ovia employer privacy, BabyCenter ad density highest by reviewer count, WTE registry promotion. https://unstar.app/blog/ovia-what-to-expect-babycenter-pregnancy-plus-glow-pregnancy-apps-ranked-2026
- AppBriefs pregnancy tracker apps, Dec 2026: WTE 4.9/382,362, BabyCenter 4.9/300,225, email/marketing and account-deletion complaints, Surfshark May 2026 data-sharing comparison, tracking labels checked 2026-12-14. https://appbriefs.com/pregnancy-tracker-apps/
- Ruva comparison, checked 2026-10-18: BabyCenter account required, languages English/German/Portuguese/Spanish; Ovia email+password, English/Spanish. https://myruva.co/compare
- ProbaBaby comparison, updated 2026-09-05: language counts (Ovia 5, WTE 3, BabyCenter 4, Flo 30+, Pregnancy+ 5 in that table; other sources list Pregnancy+ 14 and Flo 21 — counts differ by storefront, Arabic depth unverified). https://proba.baby/en/compare/best-pregnancy-apps
- Velavix contraction timer guide, Dec 2026: HiMommy $2.99/mo, Sprout $12.99/mo, Glow $29.99/3 months or $69.99/yr, overlapping yearly prices warning. https://velavix.com/blog/best-contraction-timer-apps/
- inApp pregnancy tracker complaints summary (crawled Dec 2026): Sprout paywall after data entry, HiMommy everything behind subscription, Glow ads after premium and lost bump photos. https://inapp.pro/en/rating/pregnancy-tracker
- Apple Glow Nurture listing: $29.99/3 months, $59.99/year, $79.99 lifetime, 4.8/30K; lifetime relink complaint. https://apps.apple.com/us/app/nurture-pregnancy-week-by-week/id882398397?platform=ipad
- Pregnancy loss research: 166 apps, 72% ignore loss, 18% report with no support, 10% link out (University of Michigan reporting, 2021). https://just-tech.ssrc.org/citation/symbolic-annihilation-through-design-pregnancy-loss-in-pregnancy-related-mobile-apps/
- Lumen loss guide, checked 2026-12-22: Ovia Report a loss path; same 166-app figures. https://lumenperiod.com/guides/pregnancy-app-after-miscarriage
- Privacy mapping (reviewed 2026-06-23): Flo/Ovia/WTE/BabyCenter data practices, Mozilla 2022 flags. Note: this is a competitor's own blog; used only where it cites primary labels/audits. https://trymycocoon.com/blog/pregnancy-app-privacy/

Brief-provided figures used as given (Dec 2026 sources in brief): What to Expect free 4.9, BabyCenter free, Ovia free, Pregnancy+ $5.99/mo $34.99/yr, Flo $47.99-$59.99/yr, Sprout $12.99/mo $49.99/yr, Glow Nurture $59.99-$69.99/yr, HiMommy $29.99/yr. Where this study found a second figure (for example Glow $59.99 listing vs $69.99 pricing page), both are shown.
