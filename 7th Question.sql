-- Top 10 rock bands by total track count.
SELECT artist.name, COUNT(track.track_id) AS number_of_songs
FROM artist
JOIN albm ON artist.artist_id = albm.artist_id
JOIN track ON albm.album_id = track.album_id
JOIN genre ON track.genre_id = genre.genre_id
WHERE genre.name = 'Rock'
GROUP BY artist.artist_id
ORDER BY number_of_songs DESC
LIMIT 10;