CREATE DATABASE IF NOT EXISTS bookmyshow_db;

USE bookmyshow_db;

CREATE TABLE theatre (
    theatre_id INT PRIMARY KEY AUTO_INCREMENT,
    theatre_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE screen (
    screen_id INT PRIMARY KEY AUTO_INCREMENT,
    theatre_id INT NOT NULL,
    screen_name VARCHAR(50) NOT NULL,
    FOREIGN KEY (theatre_id)
        REFERENCES theatre(theatre_id)
);

CREATE TABLE movie (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_name VARCHAR(100) NOT NULL,
    language VARCHAR(30) NOT NULL,
    certificate VARCHAR(10),
    duration_minutes INT NOT NULL
);

CREATE TABLE movie_show (
    show_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    screen_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    FOREIGN KEY (movie_id)
        REFERENCES movie(movie_id),
    FOREIGN KEY (screen_id)
        REFERENCES screen(screen_id)
);