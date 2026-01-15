CREATE DATABASE IF NOT EXISTS MusicDB;
USE MusicDB;

# TASK 1
SELECT T.Name AS TrackName, G.Name AS GenreName FROM Track AS T INNER JOIN Genre AS G ON T.GenreId = G.GenreId;

# TASK 2
SELECT T.Name AS TrackName, G.Name AS GenreName FROM Track AS T LEFT JOIN Genre AS G ON T.GenreId = G.GenreId;

# TASK 3
SELECT G.Name AS GenreName, T.Name AS TrackName FROM Track AS T RIGHT JOIN Genre AS G ON T.GenreId = G.GenreId;

# TASK 4
SELECT T.Name AS TrackName, G.Name AS GenreName FROM Track AS T CROSS JOIN Genre AS G;

# TASK 5
SELECT Name AS TrackName FROM Track WHERE Milliseconds > 300000 UNION SELECT Name AS TrackName FROM Track WHERE UnitPrice > 0.99;

# TASK 6 
SELECT Name AS TrackName FROM Track WHERE Milliseconds > 300000 UNION ALL SELECT Name AS TrackName FROM Track WHERE UnitPrice > 0.99;

# TASK 7
SELECT T.Name AS TrackName FROM Track AS T INNER JOIN Genre AS G ON T.GenreId = G.GenreId WHERE G.Name = 'Rock';

# TASK 8
SELECT G.Name AS GenreName, COUNT(T.TrackId) AS NumberOfTracks FROM Genre AS G LEFT JOIN Track AS T ON G.GenreId = T.GenreId GROUP BY G.Name;

# TASK 9
SELECT G.Name AS GenreName FROM Genre AS G LEFT JOIN Track AS T ON G.GenreId = T.GenreId WHERE T.TrackId IS NULL;

# TASK 10
SELECT
    T.Name AS TrackName,
    NoTrackGenres.GenreName
FROM
    Track AS T
CROSS JOIN
    (
        
        SELECT G.Name AS GenreName
        FROM Genre AS G
        LEFT JOIN Track AS T ON G.GenreId = T.GenreId
        WHERE T.TrackId IS NULL
    ) AS NoTrackGenres;