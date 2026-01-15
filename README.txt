# PROJECT-3: Advanced Queries (Joins & Window Functions)

**Datasets:** Music Store (Tracks/Genres), Titanic

###  Key SQL Commands Used
* `INNER JOIN`: Combining matching rows from two tables.
* `LEFT JOIN`: Finding unmatched records (e.g., Empty Genres).
* `RANK()`: Ranking items within a group.
* `LEAD()`: Accessing the next row's value.
* `PARTITION BY`: Dividing data into groups for window functions.

###  Assignment Tasks & Queries

1.  **List Tracks with Genre Names (Inner Join)**
    ```sql
    SELECT T.Name AS Track, G.Name AS Genre
    FROM Track T
    INNER JOIN Genre G ON T.GenreId = G.GenreId;
    ```
2.  **Find Genres with No Tracks (Left Join)**
    ```sql
    SELECT G.Name
    FROM Genre G
    LEFT JOIN Track T ON G.GenreId = T.GenreId
    WHERE T.TrackId IS NULL;
    ```
3.  **Rank Passengers by Fare within Class (Window Function)**
    ```sql
    SELECT Passenger_No, Pclass, Fare,
    RANK() OVER (PARTITION BY Pclass ORDER BY Fare DESC) AS Fare_Rank
    FROM titanic;
    ```
4.  **Compare with Next Passenger (Lead)**
    ```sql
    SELECT Passenger_No, Pclass,
    LEAD(Passenger_No) OVER (PARTITION BY Pclass ORDER BY Passenger_No) AS Next_ID
    FROM titanic;
    ```