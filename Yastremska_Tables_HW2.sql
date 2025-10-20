DROP DATABASE IF EXISTS music_db;
CREATE DATABASE music_db CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE music_db;

SET FOREIGN_KEY_CHECKS = 0;

-- Artists table
CREATE TABLE artists (
  artist_id INT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  country VARCHAR(50),
  debut_year YEAR,
  created_at DATETIME
) ENGINE=InnoDB;

-- Songs table
CREATE TABLE songs (
  song_id INT PRIMARY KEY,
  artist_id INT NOT NULL,
  title VARCHAR(150),
  genre VARCHAR(50),
  duration_seconds INT,
  released DATE,
  popularity_score INT,
  created_at DATETIME,
  FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
) ENGINE=InnoDB;

CREATE TABLE song_plays (
  play_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  song_id INT NOT NULL,
  user_id INT,
  country VARCHAR(50),
  play_duration_seconds INT,
  played_at DATETIME,
  FOREIGN KEY (song_id) REFERENCES songs(song_id)
) ENGINE=InnoDB;

