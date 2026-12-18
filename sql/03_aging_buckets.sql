-- 03: Aging buckets for open deals, as of :as_of. Value is exposure, not loss.
SELECT
    CASE
        WHEN julianday(:as_of) - julianday(created_date) <= 30 THEN '0-30'
        WHEN julianday(:as_of) - julianday(created_date) <= 60 THEN '31-60'
        WHEN julianday(:as_of) - julianday(created_date) <= 90 THEN '61-90'
        ELSE '90+'
    END AS age_bucket,
    COUNT(*) AS deals,
    SUM(amount) AS value_at_risk,
    SUM(CASE WHEN next_step IS NULL OR TRIM(next_step) = ''
              OR next_step_date IS NULL OR TRIM(next_step_date) = ''
              OR next_step_date < :as_of THEN 1 ELSE 0 END) AS no_next_step
FROM deals
WHERE stage NOT IN ('Closed Won', 'Closed Lost')
GROUP BY age_bucket
ORDER BY MIN(julianday(:as_of) - julianday(created_date));
