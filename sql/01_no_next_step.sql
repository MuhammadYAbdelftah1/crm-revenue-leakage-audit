-- 01: Open deals with no owned next step, as of :as_of (YYYY-MM-DD).
-- Definition: next_step empty OR next_step_date empty OR next_step_date before :as_of.
SELECT
    deal_id,
    deal_name,
    owner,
    stage,
    amount,
    currency,
    next_step,
    next_step_date,
    CAST(julianday(:as_of) - julianday(created_date) AS INTEGER) AS age_days
FROM deals
WHERE stage NOT IN ('Closed Won', 'Closed Lost')
  AND (next_step IS NULL OR TRIM(next_step) = ''
       OR next_step_date IS NULL OR TRIM(next_step_date) = ''
       OR next_step_date < :as_of)
ORDER BY amount DESC;
