SELECT COUNT(*) AS episodes_with_topics
FROM episodes
WHERE season = 1
AND topic IS NOT NULL;
