SELECT
    l.salesperson,
    COUNT(DISTINCT l.id) AS leads_received,
    COUNT(DISTINCT c.lead_id) AS leads_called,
    COUNT(DISTINCT CASE WHEN LOWER(l.stage) LIKE '%won%' THEN l.id END) AS leads_converted,
    ROUND(
        CASE 
            WHEN COUNT(DISTINCT c.lead_id) = 0 THEN 0.0
            ELSE COUNT(DISTINCT CASE WHEN LOWER(l.stage) LIKE '%won%' THEN l.id END) * 100.0
                / COUNT(DISTINCT c.lead_id)
            END,
            2
    ) AS conv_rate_pct
    FROM leads l
    LEFT JOIN calls c on l.id = c.lead_id
    GROUP BY l.salesperson
    ORDER BY conv_rate_pct DESC;