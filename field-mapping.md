# Field mapping: export these fields

One row per open deal. Rename columns to the audit names before running the SQL.

| Audit field | Salesforce (Opportunity) | HubSpot (Deal) | Zoho CRM (Deal) | Dynamics 365 (Opportunity) | Odoo (CRM Lead/Opportunity) |
|---|---|---|---|---|---|
| deal_id | Id | Record ID | Deal Id | Opportunity Id | ID |
| deal_name | Name | Deal name | Deal Name | Topic | Opportunity |
| owner | Owner Name | Deal owner | Deal Owner | Owner | Salesperson |
| stage | StageName | Deal stage | Stage | Sales Stage / Status Reason | Stage |
| amount | Amount | Amount | Amount | Est. Revenue | Expected Revenue |
| currency | CurrencyIsoCode | Currency | Currency | Currency | Currency |
| created_date | CreatedDate | Create date | Created Time | Created On | Created on |
| last_activity_date | LastActivityDate | Last activity date | Last Activity Time | Modified On (proxy, label it) | Last Updated on (proxy, label it) |
| next_step | NextStep | Next step (custom if missing) | Next Step (custom if missing) | Next step (custom if missing) | Next Activity summary |
| next_step_date | Next step date (custom) | Next activity date | Next activity date | Next activity due | Next Activity Date |
| close_date | CloseDate | Close date | Closing Date | Est. Close Date | Expected Closing |
| probability | Probability | Deal probability | Probability (%) | Probability | Probability |

## Honest gaps

- If your CRM has no next-step field, that is finding number one. Add a text field and a date field before the next audit.
- Dynamics 365 and Odoo activity dates above are proxies. A modified record is not a customer touch. Label the proxy in your report.
- Field names vary by edition and customization. Check your admin export screen; this table is a starting map, not a guarantee.
