-- 1. Количество исполнителей в каждом жанре
SELECT g.name AS genre_name, COUNT(ag.artist_id) AS artists_count
FROM Genres g
LEFT JOIN ArtistsGenres ag ON g.id = ag.genre_id
GROUP BY g.id, g.name
ORDER BY artists_count DESC;

-- 2. Количество треков, вошедших в альбомы 2019–2020 годов
SELECT COUNT(t.id) AS tracks_count
FROM Tracks t
JOIN Albums a ON t.album_id = a.id
WHERE a.year BETWEEN 2019 AND 2020;

-- 3. Средняя продолжительность треков по каждому альбому
SELECT a.title AS album_title, 
       ROUND(AVG(t.duration), 2) AS avg_duration_seconds,
       ROUND(AVG(t.duration)/60, 2) AS avg_duration_minutes
FROM Albums a
JOIN Tracks t ON a.id = t.album_id
GROUP BY a.id, a.title
ORDER BY avg_duration_seconds DESC;

-- 4. Все исполнители, которые не выпустили альбомы в 2020 году
SELECT ar.name AS artist_name
FROM Artists ar
WHERE ar.id NOT IN (
    SELECT DISTINCT aa.artist_id
    FROM ArtistsAlbums aa
    JOIN Albums al ON aa.album_id = al.id
    WHERE al.year = 2020
)
ORDER BY ar.name;

-- 5. Названия сборников, в которых присутствует конкретный исполнитель (Queen)
SELECT DISTINCT c.title AS compilation_title
FROM Compilations c
JOIN TracksCompilations tc ON c.id = tc.compilation_id
JOIN Tracks t ON tc.track_id = t.id
JOIN Albums a ON t.album_id = a.id
JOIN ArtistsAlbums aa ON a.id = aa.album_id
JOIN Artists ar ON aa.artist_id = ar.id
WHERE ar.name = 'Queen'
ORDER BY c.title;