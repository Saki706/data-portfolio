
WITH user_stage AS (
  SELECT u.user_id, u.channel,
         MAX(CASE WHEN e.event_name='register' THEN 1 ELSE 0 END) AS registered,
         MAX(CASE WHEN e.event_name='activate' THEN 1 ELSE 0 END) AS activated,
         MAX(CASE WHEN e.event_name='core_action' THEN 1 ELSE 0 END) AS core_action,
         MAX(CASE WHEN e.event_name='purchase' THEN 1 ELSE 0 END) AS purchased
  FROM users u LEFT JOIN events e ON u.user_id=e.user_id
  GROUP BY u.user_id,u.channel
)
SELECT channel,
       COUNT(*) AS registered_users,
       SUM(activated) AS activated_users,
       ROUND(1.0*SUM(activated)/COUNT(*),4) AS activation_rate,
       SUM(core_action) AS core_users,
       ROUND(1.0*SUM(core_action)/COUNT(*),4) AS core_rate,
       SUM(purchased) AS paying_users,
       ROUND(1.0*SUM(purchased)/COUNT(*),4) AS purchase_rate
FROM user_stage
GROUP BY channel
ORDER BY purchase_rate DESC;
