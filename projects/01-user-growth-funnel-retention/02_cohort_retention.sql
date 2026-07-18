
WITH sessions AS (
  SELECT DISTINCT u.user_id,u.register_date,DATE(e.event_time) AS active_date
  FROM users u JOIN events e ON u.user_id=e.user_id
  WHERE e.event_name IN ('session','core_action','purchase')
), cohort AS (
  SELECT register_date,
         COUNT(DISTINCT user_id) AS cohort_users,
         COUNT(DISTINCT CASE WHEN julianday(active_date)-julianday(register_date)=1 THEN user_id END) AS d1_users,
         COUNT(DISTINCT CASE WHEN julianday(active_date)-julianday(register_date)=7 THEN user_id END) AS d7_users,
         COUNT(DISTINCT CASE WHEN julianday(active_date)-julianday(register_date)=30 THEN user_id END) AS d30_users
  FROM sessions
  GROUP BY register_date
)
SELECT register_date,cohort_users,d1_users,
       ROUND(1.0*d1_users/cohort_users,4) AS d1_retention,
       d7_users,ROUND(1.0*d7_users/cohort_users,4) AS d7_retention,
       d30_users,ROUND(1.0*d30_users/cohort_users,4) AS d30_retention
FROM cohort ORDER BY register_date;
