SELECT COUNT(*) AS total_leads,
SUM(CASE WHEN phone IS NULL OR TRIM(phone) = '' THEN 1 ELSE 0 END) AS no_phone_leads
FROM leads;