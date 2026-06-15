USE bookmyshow_db;

INSERT INTO theatre (theatre_name, city)
VALUES
('PVR Nexus', 'Hyderabad');

INSERT INTO screen (theatre_id, screen_name)
VALUES
(1, 'Screen 1'),
(1, 'Screen 2'),
(1, 'Screen 3');

INSERT INTO movie (movie_name, language, certificate, duration_minutes)
VALUES
('Dasara', 'Telugu', 'UA', 156),
('Kisi Ka Bhai Kisi Ki Jaan', 'Hindi', 'UA', 145),
('Tu Jhoothi Main Makkaar', 'Hindi', 'UA', 150),
('Avatar: The Way of Water', 'English', 'UA', 192);

INSERT INTO movie_show
(movie_id, screen_id, show_date, show_time)
VALUES
(1, 1, '2026-06-15', '12:15:00'),
(2, 2, '2026-06-15', '13:00:00'),
(2, 2, '2026-06-15', '16:10:00'),
(2, 2, '2026-06-15', '18:20:00'),
(3, 3, '2026-06-15', '13:15:00'),
(4, 1, '2026-06-15', '13:20:00');