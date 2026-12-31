SELECT english_title AS title, entropy
FROM views
WHERE artist = 'Hokusai'
ORDER BY entropy DESC
LIMIT 5;
