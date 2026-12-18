![CRM Revenue Leakage Audit cover](assets/cover.png)

# CRM Revenue Leakage Audit

Your pipeline report says the quarter is covered.
Thirty open deals have no next step, so nobody owns what happens next.
That gap is where revenue leaks: not lost to a competitor, lost to silence.

A 15-minute audit kit for sales and RevOps teams. Export your open deals, run three checks, and get a red/amber/green list you can act on the same day.

## Who this is for

- Head of Sales or RevOps who does not trust the forecast.
- Founder or sales manager running Salesforce, HubSpot, Zoho, Dynamics 365, or Odoo.
- Product or operations manager asked: "Why did we miss, when the pipeline looked full?"

## Use it in 15 minutes

1. Export open deals from your CRM (fields in [field-mapping.md](field-mapping.md)). Minutes 0-5.
2. Load the export into any SQL tool, or run the sample first: `python3 run_audit.py`. Minutes 5-10.
3. Read the three outputs: no next step, stale deals, aging by stage. Minutes 10-13.
4. Fill [templates/report-rag.md](templates/report-rag.md). Assign one owner and one date per red deal. Minutes 13-15.

No account. No upload. Your data stays on your machine.

## The assumed example (labelled, not a benchmark)

The sample file holds **100 invented deals**. Exactly **30 have no next step**. Amounts, owners, and dates are assumed for teaching. They prove the queries run. They say nothing about your market.

Run it and you should see:

| Check | Sample result |
|---|---|
| Open deals | 100 |
| No next step | 30 |
| Stale: no activity in 14+ days | counted by query 02 |
| Aging buckets 0-30 / 31-60 / 61-90 / 90+ days | counted by query 03 |

Your numbers will differ. That is the point: replace the sample with your export, keep the definitions.

## Definitions first

- **No next step:** open deal where `next_step` is empty or `next_step_date` is empty or past.
- **Stale:** open deal with no recorded activity for 14 days or more, as of the audit date.
- **Aging:** days from `created_date` to the audit date, for open deals only, bucketed 0-30, 31-60, 61-90, 90+.
- **Value at risk:** sum of `amount` for flagged deals. It is exposure, not a loss forecast. Multiply by your own win rate if you want an expected value, and label that rate as yours.

Definitions before queries. A number without a denominator is an opinion.

## Why this matters (sourced, not invented)

- Salesforce's State of Sales research reports sellers spend about 30% of their week actually selling, with manual data entry eating the rest. Source: [Salesforce State of Sales](https://www.salesforce.com/resources/research-reports/state-of-sales/).
- Validity's CRM data-quality research found 37% of surveyed CRM users said poor data quality cost them revenue. Source: [Validity, State of CRM Data Management](https://validity.com/resource-center/the-state-of-crm-data-management/).
- Late payment turns booked revenue into a cash problem, a pattern Atradius tracks for UAE B2B trade. Source: [Atradius Payment Practices Barometer, UAE](https://atradius.ae/dam/jcr:d9c2f6a6-8dd0-4f1a-acf3-32a806ca3afa/payment-practices-barometer-uae-2026-en.pdf).

These are other teams' numbers, cited so you can check them. Your audit replaces them with yours.

## What is inside

| File | What it does |
|---|---|
| [checklist.md](checklist.md) | The audit checklist, stage by stage |
| [field-mapping.md](field-mapping.md) | Export fields for Salesforce, HubSpot, Zoho, Dynamics 365, Odoo |
| [sql/01_no_next_step.sql](sql/01_no_next_step.sql) | Open deals with no owned next step |
| [sql/02_stale_deals.sql](sql/02_stale_deals.sql) | No activity in 14+ days |
| [sql/03_aging_buckets.sql](sql/03_aging_buckets.sql) | Age buckets and value per bucket |
| [sample/deals_sample.csv](sample/deals_sample.csv) | 100 assumed deals, 30 with no next step |
| [run_audit.py](run_audit.py) | Runs all three queries on the sample with SQLite |
| [templates/report-rag.md](templates/report-rag.md) | One-page red/amber/green report |

## Rules that keep the audit honest

1. Open deals only. Closed-won and closed-lost hide the leak.
2. One audit date for every query. Moving dates move results.
3. Never sum an ID. Never average a percentage without its denominator.
4. Flagged value is exposure. Do not call it lost revenue.
5. Every red deal leaves the meeting with an owner and a date, or it leaves the pipeline.

## بالعربي

تقرير البايبلاين بيقول إن الربع متغطي.
بس 30 صفقة مفتوحة من غير خطوة جاية، يعني محدش مسؤول عن اللي هيحصل بعد كده.
هنا الإيراد بيتسرب: مش خسارة قدام منافس، خسارة في الصمت.

دي أداة تدقيق 15 دقيقة لفرق المبيعات وRevOps في السعودية والعراق وليبيا ودبي، وبالإنجليزي لألمانيا وكندا وأمريكا.
صدّر صفقاتك المفتوحة، شغّل 3 فحوصات: من غير خطوة جاية، راكدة من 14 يوم، وعمر الصفقة.
المثال اللي في الملف 100 صفقة مفترضة للتعليم، منها 30 من غير خطوة جاية، ومش رقم سوق.
بياناتك بتفضل على جهازك، مفيش رفع ومفيش حساب.

ابدأ بـ[قائمة الفحص](checklist.md)، واختم بتقرير أحمر وأصفر وأخضر: كل صفقة حمراء لها مسؤول وتاريخ، أو تخرج من البايبلاين.

## About the author

Muhammad Youssef Abd El-Fatah, Associate Product Manager.
Ten years across banking, telecom, sales operations, and product.
CRM systems worked in: Salesforce, HubSpot, Zoho, Microsoft Dynamics 365, Odoo.
LinkedIn: https://www.linkedin.com/in/abdel-fatah/

Send me your stage list and I will tell you which three fields to export first.
