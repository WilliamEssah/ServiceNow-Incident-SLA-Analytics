-- 1. Total Tickets
USE wessahdb;
SELECT COUNT(*) AS total_tickets FROM incident_summary;

-- 2. SLA Compliance Breakdown
USE wessahdb;
SELECT
    made_sla,
    COUNT(*) AS ticket_count
FROM incident_summary
GROUP BY made_sla;

-- 3. Resolution Time by Priority
USE wessahdb;
SELECT
    priority,
    COUNT(*) AS ticket_count,
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours
FROM incident_summary
WHERE resolution_hours IS NOT NULL
GROUP BY priority
ORDER BY avg_resolution_hours DESC;

-- 4. Reassignment and Reopen Metrics
USE wessahdb;
SELECT
    ROUND(AVG(reassignment_count), 2) AS avg_reassignments,
    MAX(reassignment_count) AS max_reassignments,
    ROUND(AVG(reopen_count), 2) AS avg_reopens,
    MAX(reopen_count) AS max_reopens
FROM incident_summary;

-- 5. Top 10 Categories by Volume and Average Resolution Hours
USE wessahdb;
SELECT
    category,
    COUNT(*) AS ticket_count,
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours
FROM incident_summary
WHERE category IS NOT NULL
GROUP BY category
ORDER BY ticket_count DESC
LIMIT 10;