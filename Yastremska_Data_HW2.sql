INSERT INTO artists (artist_id, name, country, debut_year, created_at)
SELECT
  n AS artist_id,
  CONCAT('Artist ', n) AS name,
  ELT((n % 10) + 1, 'US','UK','CA','DE','FR','AU','JP','BR','IN') AS country,
  1970 + (n % 50) AS debut_year,
  NOW() - INTERVAL (n % 2000) DAY AS created_at
FROM seq;

SELECT COUNT(*) AS artists_count FROM artists;

INSERT INTO songs (song_id, artist_id, title, genre, duration_seconds, released, popularity_score, created_at)
SELECT
  n AS song_id,
  n AS artist_id, 
  CONCAT('Song ', n) AS title,
  ELT((n % 8) + 1, 'pop','rock','hiphop','electronic','jazz','classical','folk','country') AS genre,
  120 + (n % 300) AS duration_seconds,
  DATE_SUB(CURDATE(), INTERVAL (n % 1825) DAY) AS released,  -- last 5 years
  (n % 100) AS popularity_score,
  NOW() - INTERVAL (n % 1000) DAY AS created_at
FROM seq;

SELECT COUNT(*) AS songs_count FROM songs;

-- Insert song plays
INSERT INTO song_plays (song_id, user_id, country, play_duration_seconds, played_at)
SELECT
    ((n % 1000000) + 1) AS song_id,  -- ensure all songs have plays
    ((n % 500000) + 1) AS user_id,
    ELT((n % 10) + 1,'US','UK','CA','DE','FR','AU','JP','BR','IN') AS country,
    60 + (n % 240) AS play_duration_seconds,
    NOW() - INTERVAL (n % 5000) MINUTE AS played_at
FROM seq2;

SELECT COUNT(*) AS plays_count FROM song_plays;