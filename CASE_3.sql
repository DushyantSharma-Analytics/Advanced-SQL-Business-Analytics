USE titancdb;



# TASK 1  How can we identify the next passenger (in terms of passenger ID) for each passenger within the same class?
SELECT Passenger_No, pclass, LEAD(Passenger_No) OVER ( PARTITION BY pclass ORDER BY Passenger_No ) AS Next_Passenger_ID FROM `titanic - titanic`;

# TASK 2  How can we compare the fare paid by each passenger with the fare paid by the previous passenger within the same class?
SELECT Passenger_No, pclass, fare, LAG(fare) OVER ( PARTITION BY pclass ORDER BY Passenger_No ) AS Previous_Fare FROM `titanic - titanic`;

# TASK 3  How can we rank passengers based on the fare they paid within each class?
SELECT Passenger_No, pclass, fare, RANK() OVER ( PARTITION BY pclass ORDER BY fare DESC ) AS Fare_Rank_In_Class FROM `titanic - titanic`;

# TASK 4  How can we densely rank passengers based on their age within each class?
SELECT Passenger_No, pclass, age, DENSE_RANK() OVER ( PARTITION BY pclass ORDER BY age DESC ) AS Age_Dense_Rank_In_Class FROM `titanic - titanic`;

# TASK 5 How can we assign row numbers to passengers based on the town they embarked from?
SELECT Passenger_No, embark_town, ROW_NUMBER() OVER ( PARTITION BY embark_town ORDER BY Passenger_No ) AS Row_Num_By_Embark_Town FROM `titanic - titanic`;

# TASK 6 How can we identify the next female passenger (in terms of passenger ID) for each female passenger within the same class?
SELECT Passenger_No, pclass, LEAD(Passenger_No) OVER ( PARTITION BY pclass ORDER BY Passenger_No ) AS Next_Female_Passenger_ID FROM `titanic - titanic` WHERE sex = 'female';

# TASK 7  How can we compare the age of each male passenger with the age of the previous male passenger within the same class?
SELECT Passenger_No, pclass, age, LAG(age) OVER ( PARTITION BY pclass ORDER BY Passenger_No ) AS Previous_Male_Age FROM `titanic - titanic` WHERE sex = 'male';

# TASK 8 How can we rank female passengers based on the fare they paid within each class?
SELECT Passenger_No, pclass, fare, RANK() OVER ( PARTITION BY pclass ORDER BY fare DESC ) AS Female_Fare_Rank FROM `titanic - titanic` WHERE sex = 'female';

# TASK 9 How can we densely rank passengers who survived based on their age within each class?
SELECT Passenger_No, pclass, age, DENSE_RANK() OVER ( PARTITION BY pclass ORDER BY age DESC ) AS Survived_Age_Dense_Rank FROM `titanic - titanic` WHERE survived = 1; 

# TASK 10 How can we assign row numbers to passengers who embarked from 'Southampton'?
 SELECT Passenger_No, embark_town, ROW_NUMBER() OVER ( ORDER BY Passenger_No ) AS Row_Num_Southampton FROM `titanic - titanic` WHERE embark_town = 'Southampton'; 
 
 
