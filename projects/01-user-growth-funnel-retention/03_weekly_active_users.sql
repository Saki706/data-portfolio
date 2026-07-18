
WITH RECURSIVE weeks(week_start) AS (
  SELECT DATE('2026-01-01','weekday 1','-7 days')
  UNION ALL SELECT DATE(week_start,'+7 days') FROM weeks WHERE week_start<'2026-03-30'
)
SELECT w.week_start,
       COUNT(DISTINCT e.user_id) AS wau
FROM weeks w LEFT JOIN events e
  ON DATE(e.event_time)>=w.week_start AND DATE(e.event_time)<DATE(w.week_start,'+7 days')
GROUP BY w.week_start ORDER BY w.week_start;
