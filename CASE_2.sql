USE titancdb;

# TASK 1  1. How can we list passengers who paid a fare higher than the average fare?
SELECT first_name, last_name, fare FROM `titanic - titanic` WHERE fare > ( SELECT AVG(fare) FROM `titanic - titanic` );

# TASK 2  How can we find all passengers who travelled in the same class as 'Julia Patel'?
SELECT first_name, last_name, pclass FROM `titanic - titanic` WHERE pclass = ( SELECT pclass FROM `titanic - titanic` WHERE first_name = 'Julia' AND last_name = 'Patel' );

# TASK 3 Find passengers who embarked from the most common embarkation town?
SELECT first_name, last_name, embark_town FROM `titanic - titanic` WHERE embark_town = ( SELECT embark_town FROM `titanic - titanic` GROUP BY embark_town ORDER BY COUNT(embark_town) DESC LIMIT 1 );

# TASK 4  How can we list all survivors whose age is below the average age of all passengers?
SELECT first_name, last_name, age FROM `titanic - titanic` WHERE survived = 1 AND age < ( SELECT AVG(age) FROM `titanic - titanic` );

# TASK 5 How can we find the top 10 passengers who paid the highest fare?
SELECT first_name, last_name, fare FROM `titanic - titanic` ORDER BY fare DESC LIMIT 10;

# TASK 6 How can we list passengers who were in classes with above-average survival rates?
SELECT T.first_name, T.last_name, T.pclass FROM `titanic - titanic` AS T WHERE T.pclass IN ( SELECT pclass FROM `titanic - titanic` GROUP BY pclass HAVING AVG(survived) > (SELECT AVG(survived) FROM `titanic - titanic`) );

#  TASK 7 How can we find passengers who were on decks with the lowest average fare?
SELECT T.first_name, T.last_name, T.deck FROM `titanic - titanic` AS T WHERE T.deck = ( SELECT deck FROM `titanic - titanic` GROUP BY deck ORDER BY AVG(fare) ASC LIMIT 1);

# TASK 8 How can we list passengers whose fare was higher than the average fare of their travel class?
SELECT T1.first_name, T1.last_name, T1.fare, T1.pclass FROM `titanic - titanic` AS T1 WHERE T1.fare > ( SELECT AVG(T2.fare) FROM `titanic - titanic` AS T2 WHERE T2.pclass = T1.pclass );

# TASK 9 How can we find passengers whose age is exactly the average age of passengers from their embarked town?
SELECT T1.first_name, T1.last_name, T1.age, T1.embark_town FROM `titanic - titanic` AS T1 WHERE T1.age = ( SELECT AVG(T2.age) FROM `titanic - titanic` AS T2 WHERE T2.embark_town = T1.embark_town );

# TASK 10  How can we list passengers who travelled in the deck number that was most commonly used?
SELECT
    T.first_name,
    T.last_name,
    T.DECK_NUMBER
FROM
    `titanic - titanic` AS T
INNER JOIN
    (

        SELECT DECK_NUMBER
        FROM `titanic - titanic`
        WHERE DECK_NUMBER IS NOT NULL
        GROUP BY DECK_NUMBER
        ORDER BY COUNT(DECK_NUMBER) DESC
        LIMIT 1
    ) AS MostCommonDeck
ON
    T.DECK_NUMBER = MostCommonDeck.DECK_NUMBER;
    
    
  