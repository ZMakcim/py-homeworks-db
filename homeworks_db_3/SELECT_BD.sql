-- 2.1
SELECT name, duration
FROM track
ORDER BY duration DESC
LIMIT 1;

-- 2.2
SELECT name, duration
FROM track
WHERE duration >= 210
ORDER BY duration DESC;

-- 2.3
SELECT name, release_year
FROM collection
WHERE release_year BETWEEN 2018 AND 2020
ORDER BY release_year;

-- 2.4
SELECT name
FROM artist
WHERE name NOT LIKE '% %'
ORDER BY name;

-- 2.5
SELECT name
FROM track
WHERE LOWER(name) LIKE '%my%' 
   OR LOWER(name) LIKE '%мой%';

-- 3.1
SELECT s.name, COUNT(sa.artist_id)
FROM style s
LEFT JOIN style_artist sa ON s.style_id = sa.style_id
GROUP BY s.name
ORDER BY COUNT(sa.artist_id) DESC;

-- 3.2
SELECT COUNT(t.track_id)
FROM track t
JOIN album a ON t.album_id = a.album_id
WHERE a.release_year BETWEEN 2019 AND 2020;

-- 3.3
SELECT a.name,
       AVG(t.duration)
FROM album a
LEFT JOIN track t ON a.album_id = t.album_id
GROUP BY a.name
ORDER BY AVG(t.duration) DESC;

-- 3.4
SELECT DISTINCT a.name
FROM artist a
WHERE a.artist_id NOT IN (
    SELECT aa.artist_id
    FROM album_artist aa
    JOIN album al ON aa.album_id = al.album_id
    WHERE al.release_year = 2020
)
ORDER BY a.name;

-- 3.5
SELECT DISTINCT c.name, c.release_year
FROM collection c
JOIN collection_track ct ON c.collection_id = ct.collection_id
JOIN track t ON ct.track_id = t.track_id
JOIN album a ON t.album_id = a.album_id
JOIN album_artist aa ON a.album_id = aa.album_id
JOIN artist art ON aa.artist_id = art.artist_id
WHERE art.name = 'Queen'  
ORDER BY c.release_year;