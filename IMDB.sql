CREATE DATABASE Imdb;
USE Imdb

CREATE TABLE title_rating (
    title VARCHAR(255) PRIMARY KEY,
    rating DECIMAL(3,1)
);

CREATE TABLE movies_rest (
    title VARCHAR(255),
    director VARCHAR(255),
    release_year VARCHAR(10),
    runtime VARCHAR(50),
    genre VARCHAR(255),
    metascore INT,
    gross VARCHAR(50),
    
    CONSTRAINT fk_title
        FOREIGN KEY (title)
        REFERENCES title_rating(title)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

SELECT * FROM title_rating;

SELECT * FROM movies_rest;

SELECT *
FROM title_rating tr
JOIN movies_rest mr
ON tr.title = mr.title;

SELECT 
    mr.genre,
    AVG(tr.rating) AS avg_rating
FROM title_rating tr
JOIN movies_rest mr 
    ON tr.title = mr.title
GROUP BY mr.genre
ORDER BY avg_rating DESC;

SELECT 
    director,
    COUNT(*) AS movie_count
FROM movies_rest
GROUP BY director
ORDER BY movie_count DESC;



SELECT 
    release_year,
    COUNT(*) AS total_movies
FROM movies_rest
GROUP BY release_year
ORDER BY release_year;

