const express = require("express");
const sqlite3 = require("sqlite3").verbose();

const app = express();
const PORT = 3000;
const db = new sqlite3.Database("leads.db");

const QUERY = `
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
    ) AS conv_rate_pct, ROUND(COALESCE(AVG(CASE WHEN c.duration_seconds > 0 THEN c.duration_seconds END) / 60.0, 0), 2) AS avg_call_min
    FROM leads l
    LEFT JOIN calls c on l.id = c.lead_id
    GROUP BY l.salesperson
    ORDER BY conv_rate_pct DESC;
`;

app.get("/", (req, res) => {
    db.all(QUERY, [], (err, rows) => {
        if (err) return res.status(500).send(err.message);

        const headers = rows.length ? Object.keys(rows[0]) : [];
        const headerHtml = headers.map((h) => `<th>${h}</th>`).join("");
        const bodyHtml = rows
            .map((row) => `<tr>${headers.map((h) => `<td>${row[h]}</td>`).join("")}</tr>`)
            .join("");

        res.send(`<!DOCTYPE html>
            <html>
            <head>
                <meta charset="UTF-8">
                <title>Daily Salesperson Report</title>
            </head>
            <body>
                <h1>Daily Salesperson Report</h1>
                <table border="1" cellpadding="8" cellspacing="0">
                    <thead><tr>${headerHtml}</tr></thead>
                    <tbody>${bodyHtml}</tbody>
                </table>
            </body>
            </html>`);

    });
});

app.listen(PORT, () => {
    console.log(`Running at http://localhost:${PORT}`);
});