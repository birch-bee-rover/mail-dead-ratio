CREATE OR REPLACE VIEW mail_dead_tuple_ratio AS
SELECT
  relname AS table_name,
  n_dead_tup,
  ROUND(n_dead_tup::numeric / GREATEST(n_live_tup + n_dead_tup, 1), 4) AS dead_ratio
FROM pg_stat_user_tables
WHERE relname LIKE 'mail_%'
ORDER BY dead_ratio DESC, relname ASC;