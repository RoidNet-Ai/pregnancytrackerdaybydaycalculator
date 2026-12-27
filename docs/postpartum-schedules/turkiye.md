# Türkiye

**State: not shipped.** The vaccination table has been read from the ministry's
own document. The appointment schedule and the language check are outstanding.

## 1. The publisher

T.C. Sağlık Bakanlığı, Halk Sağlığı Genel Müdürlüğü (Ministry of Health, General
Directorate of Public Health).

- Schedule page: https://asi.saglik.gov.tr/bagisiklama-programi-ve-asi-takvimi/asi-takvimi.html
  (read 27 Dec 2026; the page states routine vaccination against 13 diseases:
  diphtheria, pertussis, tetanus, polio, hepatitis B, hepatitis A, Hib,
  tuberculosis, measles, mumps, rubella, varicella and pneumococcus, and links
  the 2026 schedule).
- The 2026 card: https://hsgm.saglik.gov.tr/depo/birimler/asi-ile-onlenebilir-hastaliklar-db/dokumanlar/asi_karti_2026.pdf
  (read 27 Dec 2026; the card says "1 Eylül 2026 tarihi itibarıyla
  güncellenmiştir" — updated as of 1 September 2026).
- Also found and not yet read: the 2025 national schedule PDF
  (https://asi.saglik.gov.tr/depo/2025/asi_takvimi/asi_takvimi_2025.pdf) and the
  ministry circular on updating the schedule
  (https://hsgm.saglik.gov.tr/depo/Mevzuat/GN_Yazi_Gorusler/Asi_Takviminin_Guncellenmesi.pdf).

## 2. The vaccination table, as published in the 2026 card

Ages are the publisher's own column headings: end of the second month, end of
the fourth, and so on. `RAPEL` is a booster; `I`, `II`, `III` are doses.

| Vaccine | Birth | End of 2nd month | End of 4th | End of 6th | End of 9th | End of 12th | End of 18th | End of 24th | 48th month | 13 years |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Hep-B (hepatitis B) | I | | | | | | | | | |
| BCG (tuberculosis) | | I | | | | | | | | |
| KPA (pneumococcal) | | I | II | | | RAPEL | | | | |
| DaBT-İPA-Hib-HepB (5-in-1 with hepatitis B) | | I | II | III | | | RAPEL | | | |
| OPA (oral polio) | | | | I | | | II | | | |
| Suçiçeği (varicella) | | | | | | I | | II | | |
| KKK (measles, mumps, rubella) | | | | | EKDOZ (extra dose) | I | | | II | |
| Hep-A (hepatitis A) | | | | | | | I | II | | |
| DaBT-İPA (4-in-1 booster) | | | | | | | | | RAPEL | |
| Td (tetanus, diphtheria) | | | | | | | | | | RAPEL |

## 3. What is still missing

- **The appointment schedule.** The ministry's child follow-up protocol
  (Bebek ve Çocuk İzlem Protokolü, 0–6 years) is the document that carries the
  well-child visits, the newborn examination and the developmental reviews. It
  has not been read. Without it Türkiye would ship a vaccination list and no
  appointments, which is half a country.
- **The newborn screening side.** The heel-prick equivalent (topuk kanı), the
  hearing screen and the newborn examination each have their own ministry
  programme page. None read yet.
- **The maternal check.** The postpartum review of the mother, and where it
  sits in the 40-day custom that gives this app its shape, is not in the
  vaccination card.
- **The language check.** Turkish month names in the publisher's headings
  ("2. ay sonu") are month-ends, not week counts. An Arabic or English rendering
  must say "end of the second month", not "2 months", or a parent will present
  the baby a fortnight early and be sent home.
- **Conditional doses.** The 2026 card read here carries no risk-group or
  girls-only lines for childhood; if the current version adds any, they need
  their own rows rather than being folded into the routine table.

## 4. What shipping it would take

Read the follow-up protocol and the screening programme pages on the ministry
site; put the appointments into `PpAppointment` windows in days, and the
vaccines into `PpVaccine` ages in days counted from the birth date; add one
`Source` in `postpartum_sources.dart` naming the ministry in Turkish and Arabic;
have a Turkish speaker check every age and every vaccine name against the card;
and have the owner approve the schedule as Türkiye's. Then the selector gains a
third choice and the screen says "Türkiye Cumhuriyeti Sağlık Bakanlığı" on it.
