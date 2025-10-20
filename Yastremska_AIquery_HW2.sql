SELECT 
    s.title,
    a.name AS artist_name,
    s.genre,
    COUNT(sp.play_id) AS total_plays,
    ROUND(AVG(sp.play_duration_seconds),1) AS avg_playtime
FROM artists a, songs s, song_plays sp
WHERE s.artist_id = a.artist_id
  AND sp.song_id = s.song_id
  AND s.genre IN ('pop','rock','hiphop')
  AND sp.country = 'US'
  AND s.released > DATE_SUB(CURDATE(), INTERVAL 5 YEAR)
GROUP BY s.song_id, s.title, a.name, s.genre
HAVING total_plays > 1
ORDER BY total_plays DESC
LIMIT 10;
