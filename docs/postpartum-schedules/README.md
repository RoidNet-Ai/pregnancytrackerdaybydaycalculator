# Country schedules: what shipping one takes

The postpartum track carries one schedule: England's, from the NHS. Every other
country gets an honest note and the person to ask, because a wrong heel-prick or
vaccination date is worse than no date at all.

This folder is how a country stops being a note and becomes a schedule. One
document per country, no code. The next run reads the document, not a search
engine, and starts from evidence that has already been checked once.

## The bar for shipping a country

A country is ready when all six of these are true, and the document records the
evidence for each:

1. **The publisher.** The ministry or national health service that owns the
   schedule, with the exact URL of the page that publishes it. Not a hospital
   leaflet, not a parenting site, not a summary in a news article.
2. **The current version, read on a date.** The schedule as published, with the
   date it was read and the version or effective date printed on the document
   itself. A PDF whose footer says 2019 is a 2019 schedule until a newer one is
   found.
3. **The vaccination table, as a table.** Ages down the side or across the top,
   antigen by antigen, in the publisher's own words, including the doses that
   are conditional (risk groups, girls only, catch-up).
4. **The appointments, separately.** Vaccinations are not the whole of a baby's
   first months. The well-child reviews, the newborn examination, the blood
   spot or heel prick equivalent, the hearing screen, and the maternal postnatal
   check each have their own schedule and their own publisher. A country with a
   vaccination table and no appointment schedule is half a country.
5. **A second source that agrees.** A regional health authority, a paediatric
   society, or the same ministry's own clinical guidance. Where two official
   sources disagree, the document says so and the app ships neither until the
   disagreement is settled.
6. **Someone who reads the language, and the owner.** A speaker of the country's
   language checks the names of the vaccines and the ages as they are written in
   the app's Arabic and English, and the owner signs off the schedule as a whole.
   This is the step that catches a correct table read by someone who does not
   know that "4. ay sonu" means the end of the fourth month, not the fourth
   week.

## What the app does with a shipped country

- The country is chosen, never assumed. `pp_country` holds the answer.
- The screen says which country's schedule it is, in that country's own name.
- Vaccination ages are held in days from the birth date, and the appointment
  windows as a range of days, because that is how the publishers write them.
- The postpartum source test requires a source and a checked date on every
  vaccination and appointment, and `pp_baby.dart` carries one source per
  country, so a country cannot ship with the English source attached.

## Where each country stands (27 December 2026)

| Country | State | Document |
| --- | --- | --- |
| England | Shipped. NHS pages read 27 Dec 2026. | in the app, `pp_baby.dart` |
| Türkiye | Not shipped. Primary table found and read; appointments and language check outstanding. | [turkiye.md](turkiye.md) |
| Saudi Arabia | Not shipped. National table found; the copy read is dated 2019 and needs the current version. | [saudi-arabia.md](saudi-arabia.md) |
| United Arab Emirates | Not shipped. Federal programme plus three emirate-level publishers; the app must choose one and name it. | [united-arab-emirates.md](united-arab-emirates.md) |
