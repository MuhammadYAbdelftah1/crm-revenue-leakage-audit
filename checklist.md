# Audit checklist

Work top to bottom. Stop when a section fails: fix definitions before you trust numbers.

## 1. Definitions (2 minutes)

- [ ] Open stages listed by name. Closed-won and closed-lost excluded.
- [ ] Audit date written down. Every query uses the same date.
- [ ] "Next step" defined: a named action, an owner, and a date. "Follow up" is not a next step.
- [ ] Stale threshold chosen. Default here: 14 days without activity.
- [ ] Currency named. Mixed currencies converted before summing, or reported separately.

## 2. Export (3 minutes)

- [ ] Fields exported per [field-mapping.md](field-mapping.md).
- [ ] Row count matches the CRM open-deal count. Mismatch means a filter is lying.
- [ ] No duplicate deal IDs. Duplicates inflate every total.
- [ ] Amounts numeric, dates ISO (YYYY-MM-DD), empty cells truly empty.

## 3. Three checks (5 minutes)

- [ ] Query 01: deals with no next step, value at risk by owner.
- [ ] Query 02: stale deals, oldest silence first.
- [ ] Query 03: aging buckets, value per bucket.
- [ ] Spot-check 3 flagged deals inside the CRM. If the flag is wrong, fix the export, not the query.

## 4. Decide (5 minutes)

- [ ] Red: no next step AND stale. Owner and date assigned today, or deal closed as lost.
- [ ] Amber: one flag only. Next step dated within 7 days.
- [ ] Green: next step owned and dated, activity fresh.
- [ ] Report filled from [templates/report-rag.md](templates/report-rag.md) and sent to the pipeline owner.

## 5. Keep it clean

- [ ] Stage entry rules: a deal cannot enter a stage without its required fields.
- [ ] Weekly 15-minute rerun. Same definitions, same audit weekday.
- [ ] Forecast counts green deals at full probability, amber at half, red at zero. Label the rule as yours; it is a management choice, not a market fact.
