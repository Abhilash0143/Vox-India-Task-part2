WITH cleaned AS (
    SELECT 
        id,
        name,
        phone,
        REPLACE(REPLACE(REPLACE(TRIM(phone), '+91', ''), ' ',''), '-', '') AS clean_phone
    FROM leads
    WHERE phone IS NOT NULL AND TRIM(phone) != ''
)
SELECT
    a.clean_phone,
    a.id AS id_1, a.name AS name_1,
    b.id AS id_2, b.name AS name_2
FROM cleaned a
JOIN cleaned b
ON a.clean_phone = b.clean_phone
AND a.id < b.id
AND LOWER(TRIM(a.name)) != LOWER(TRIM(b.name))
ORDER BY a.clean_phone;