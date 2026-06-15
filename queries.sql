USE bookmyshow_db;

SELECT
    t.theatre_name,
    m.movie_name,
    ms.show_date,
    ms.show_time,
    s.screen_name
FROM theatre t
INNER JOIN screen s
    ON t.theatre_id = s.theatre_id
INNER JOIN movie_show ms
    ON s.screen_id = ms.screen_id
INNER JOIN movie m
    ON ms.movie_id = m.movie_id
WHERE t.theatre_name = 'PVR Nexus'
  AND ms.show_date = '2026-06-15'
ORDER BY ms.show_time;