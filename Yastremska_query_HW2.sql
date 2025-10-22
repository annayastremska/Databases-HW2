DROP INDEX idx_songplays_country_song ON song_plays;
DROP INDEX idx_songs_artistid ON songs;
DROP INDEX idx_songs_genre_released ON songs;

CREATE INDEX idx_songplays_country_song ON song_plays(country, song_id); -- to quickly find rows with songs that are listened to in the US
CREATE INDEX idx_songs_genre_released ON songs(
    released, 
    genre, 
    song_id, 
    title, 
    artist_id
); -- matching genre and release date (covering index)
CREATE INDEX idx_songs_artistid ON songs(artist_id); -- to quickly find all songs for a given artist

-- indexes help to avoid full table scan

SET @min_date = DATE_SUB(CURDATE(), INTERVAL 5 YEAR);

WITH filtered_songs AS (
    SELECT song_id, title, genre, artist_id
    FROM songs USE INDEX (idx_songs_genre_released)
    WHERE genre IN ('pop','rock','hiphop')
      AND released > @min_date
), -- includes only songs in 3 genres that were released in the last 5 years 
filtered_plays AS ( 
    SELECT song_id, play_id, play_duration_seconds
    FROM song_plays USE INDEX (idx_songplays_country_song)
    WHERE country = 'US'
) -- includes only plays from the US

-- both CTEs reduce the number of rows to scan in the future

SELECT 
    fs.title AS song_title, -- title of the song (filtered)
    a.name AS artist_name,
    fs.genre AS song_genre,
    COUNT(fp.play_id) AS total_plays, -- number of times US songs have been played
    ROUND(AVG(fp.play_duration_seconds),1) AS avg_playtime -- average playtime of US songs
FROM filtered_plays fp
INNER JOIN filtered_songs fs ON fp.song_id = fs.song_id
INNER JOIN artists a USE INDEX (PRIMARY) ON fs.artist_id = a.artist_id
GROUP BY fs.song_id, fs.title, a.name, fs.genre
HAVING total_plays > 1 -- filters out songs with 1 or fewer plays
ORDER BY total_plays DESC
LIMIT 10; -- returns top 10 songs by playtime

