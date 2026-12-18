-- 02: Stale open deals: no recorded activity for 14+ days, as of :as_of.
SELECT
    deal_id,
    deal_name,
    owner,
    stage,
    amount,
    currency,
    last_activity_date,
    CAST(julianday(:as_of) - julianday(last_activity_date) AS INTEGER) AS days_silent
FROM deals
WHERE stage NOT IN ('Closed Won', 'Closed Lost')
  AND last_activity_date IS NOT NULL
  AND julianday(:as_of) - julianday(last_activity_date) >= 14
ORDER BY days_silent DESC, amount DESC;
