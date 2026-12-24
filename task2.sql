SELECT
    l.source,
    CASE
        WHEN LOWER(TRIM(l.city)) IN ('bangalore', 'bengaluru') THEN 'Bengaluru'
        WHEN LOWER(TRIM(l.city)) IN ('Bombay', 'mumbai') THEN 'Mumbai'
        WHEN LOWER(TRIM(l.city)) IN ('Madras', 'Chennai') THEN 'Chennai'
        WHEN LOWER(TRIM(l.city)) IN ('Mysore', 'Mysuru') THEN 'Mysuru'
        WHEN LOWER(TRIM(l.city)) IN ('Mangalore', 'mangaluru') THEN 'Mangaluru'
        WHEN LOWER(TRIM(l.city)) IN ('new delhi', 'Delhi') THEN 'New Delhi'
        WHEN LOWER(TRIM(l.city)) IN ('belgaum', 'Belagavi') THEN 'Belagavi'
        WHEN LOWER(TRIM(l.city)) IN ('Visakhapatnam', 'Vizag') THEN 'Visakhapatnam'
        WHEN LOWER(TRIM(l.city)) IN ('Calcutta', 'Kolkata') THEN 'Kolkata'
        WHEN l.city IS NULL OR TRIM(L.CITY) = '' THEN 'Unknown'
        ELSE UPPER(SUBSTR(TRIM(l.city), 1, 1)) || LOWER(SUBSTR(TRIM(l.city), 2))
        END AS clean_city,
        COUNT(*) AS never_called
        FROM leads l 
        LEFT JOIN calls c ON l.id = c.lead_id
        WHERE c.id IS NULL
        GROUP BY l.source, clean_city
        ORDER BY never_called DESC;