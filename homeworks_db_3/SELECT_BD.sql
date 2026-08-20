--исполнители в жанрах
SELECT 
    s.name AS genre_name,
    COUNT(sa.artist_id) AS artist_count
FROM style s
LEFT JOIN style_artist sa ON s.style_id = sa.style_id
GROUP BY s.style_id, s.name
ORDER BY artist_count DESC;

--треки 2019-2020
SELECT 
    COUNT(t.track_id) AS track_count
FROM track t
JOIN album a ON t.album_id = a.album_id
WHERE a.release_year BETWEEN 2019 AND 2020;

--средняя продолжительность
SELECT 
    a.name AS album_name,
    AVG(t.duration) AS avg_duration_seconds,
    ROUND(AVG(t.duration) / 60, 2) AS avg_duration_minutes
FROM album a
JOIN track t ON a.album_id = t.album_id
GROUP BY a.album_id, a.name
ORDER BY avg_duration_seconds DESC;

--исполнители без альбома
SELECT 
    art.name AS artist_name
FROM artist art
WHERE art.artist_id NOT IN (
    SELECT DISTINCT aa.artist_id
    FROM album_artist aa
    JOIN album a ON aa.album_id = a.album_id
    WHERE a.release_year = 2020
)
ORDER BY art.name;

--сборник по исполнителю
SELECT DISTINCT
    c.name AS collection_name,
    c.release_year
FROM collection c
JOIN collection_track ct ON c.collection_id = ct.collection_id
JOIN track t ON ct.track_id = t.track_id
JOIN album a ON t.album_id = a.album_id
JOIN album_artist aa ON a.album_id = aa.album_id
JOIN artist art ON aa.artist_id = art.artist_id
WHERE art.artist_id = 1
ORDER BY c.release_year;
