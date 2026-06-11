mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| department         |
| digitalbookshelf   |
| employes           |
| expense_tracker    |
| information_schema |
| mydatabase         |
| mysql              |
| performance_schema |
| studentdb          |
| sys                |
+--------------------+
10 rows in set (0.20 sec)

mysql> create database CineStream;
Query OK, 1 row affected (0.03 sec)

mysql> use CineStream;
Database changed
mysql> create table Movie ( Movie_ID INT AUTO_INCREMENT PRIMARY KEY,
    -> Title VARCHAR(100) NOT NULL,
    -> Genre VARCHAR(50) NOT NULL,
    -> Release_Year INT,
    -> Rental_Rate DECIMAL(5,2));
Query OK, 0 rows affected (0.12 sec)

mysql> CREATE TABLE Users (User_ID INT AUTO_INCREMENT PRIMARY KEY,
    -> UserName VARCHAR(50) UNIQUE NOT NULL,
    -> Email VARCHAR(100) UNIQUE NOT NULL,
    -> Join_Date DATE,
    -> Status VARCHAR(10) CHECK (status IN ('Active', 'Inactive')));
Query OK, 0 rows affected (0.06 sec)

mysql> CREATE TABLE WatchLog (
    -> Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    -> User_ID INT,
    -> Movie_ID INT,
    -> Watch_Date DATETIME,
    -> Duration_Minutes INT,
    -> FOREIGN KEY (User_ID) REFERENCES Users(User_ID),
    -> FOREIGN KEY (Movie_ID) REFERENCES Movie(Movie_ID));
Query OK, 0 rows affected (0.07 sec)

mysql> DESC Movie;
+--------------+--------------+------+-----+---------+----------------+
| Field        | Type         | Null | Key | Default | Extra          |
+--------------+--------------+------+-----+---------+----------------+
| Movie_ID     | int          | NO   | PRI | NULL    | auto_increment |
| Title        | varchar(100) | NO   |     | NULL    |                |
| Genre        | varchar(50)  | NO   |     | NULL    |                |
| Release_Year | int          | YES  |     | NULL    |                |
| Rental_Rate  | decimal(5,2) | YES  |     | NULL    |                |
+--------------+--------------+------+-----+---------+----------------+
5 rows in set (0.03 sec)

mysql> INSERT INTO Movie (Title, Genre, Release_Year, Rental_Rate) VALUES ('Dangal', 'Sports Drama', 2016, 4.99),('3 Idiots', 'Comedy Drama', 2009, 3.99),('Sholay', 'Action', 1975, 2.99),('Pathaan', 'Action Thriller', 2023, 5.99),('Bajrangi Bhaijaan', 'Drama', 2015, 4.49),('PK', 'Comedy Drama', 2014, 4.29),('Kabir Singh', 'Romance', 2019, 3.99),('Bhool Bhulaiyaa 2', 'Horror Comedy', 2022, 4.99),('Gully Boy', 'Musical Drama', 2019, 3.49),('War', 'Action Thriller', 2019, 5.49);
Query OK, 10 rows affected (0.03 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Movie;
+----------+-------------------+-----------------+--------------+-------------+
| Movie_ID | Title             | Genre           | Release_Year | Rental_Rate |
+----------+-------------------+-----------------+--------------+-------------+
|        1 | Dangal            | Sports Drama    |         2016 |        4.99 |
|        2 | 3 Idiots          | Comedy Drama    |         2009 |        3.99 |
|        3 | Sholay            | Action          |         1975 |        2.99 |
|        4 | Pathaan           | Action Thriller |         2023 |        5.99 |
|        5 | Bajrangi Bhaijaan | Drama           |         2015 |        4.49 |
|        6 | PK                | Comedy Drama    |         2014 |        4.29 |
|        7 | Kabir Singh       | Romance         |         2019 |        3.99 |
|        8 | Bhool Bhulaiyaa 2 | Horror Comedy   |         2022 |        4.99 |
|        9 | Gully Boy         | Musical Drama   |         2019 |        3.49 |
|       10 | War               | Action Thriller |         2019 |        5.49 |
+----------+-------------------+-----------------+--------------+-------------+
10 rowsINSERT INTO Users (UserName, Email, Join_Date, Status) VALUES ('rahul123', 'rahul@gmail.com', '2025-01-15', 'Active'),('priya456', 'priya@gmail.com', '2025-02-20', 'Active'),('amit789', 'amit@gmail.com', '2024-12-10', 'Inactive'),('neha101', 'neha@gmail.com', '2025-03-05', 'Active'),('vikas202', 'vikas@gmail.com', '2025-04-18', 'Inactive'),('pooja303', 'pooja@gmail.com', '2025-05-12', 'Active'),('arjun404', 'arjun@gmail.com', '2025-06-25', 'Active'),('simran505', 'simran@gmail.com', '2025-07-08', 'Active'),('rohit606', 'rohit@gmail.com', '2024-11-30', 'Inactive'),('kavya707', 'kavya@gmail.com', '2025-08-14', 'Active');
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Users;
+---------+-----------+------------------+------------+----------+
| User_ID | UserName  | Email            | Join_Date  | Status   |
+---------+-----------+------------------+------------+----------+
|       1 | rahul123  | rahul@gmail.com  | 2025-01-15 | Active   |
|       2 | priya456  | priya@gmail.com  | 2025-02-20 | Active   |
|       3 | amit789   | amit@gmail.com   | 2024-12-10 | Inactive |
|       4 | neha101   | neha@gmail.com   | 2025-03-05 | Active   |
|       5 | vikas202  | vikas@gmail.com  | 2025-04-18 | Inactive |
|       6 | pooja303  | pooja@gmail.com  | 2025-05-12 | Active   |
|       7 | arjun404  | arjun@gmail.com  | 2025-06-25 | Active   |
|       8 | simran505 | simran@gmail.com | 2025-07-08 | Active   |
|       9 | rohit606  | rohit@gmail.com  | 2024-11-30 | Inactive |
|      10 | kavya707  | kavya@gmail.com  | 2025-08-14 | Active   |
+---------+-----------+------------------+------------+----------+
10 rows in set (0.00 sec)

mysql> INSERT INTO WatchLog ( User_ID, Movie_ID, Watch_Date, Duration_Minutes) VALUES (1, 1, '2025-06-01 20:00:00', 161),(2, 2, '2025-06-02 19:30:00', 170),(3, 3, '2025-06-03 18:00:00', 204),(4, 4, '2025-06-04 21:15:00', 146),(5, 5, '2025-06-05 20:45:00', 163),(6, 6, '2025-06-06 19:00:00', 153),(7, 7, '2025-06-07 22:00:00', 173),(8, 8, '2025-06-08 17:30:00', 143),(9, 9, '2025-06-09 21:00:00', 154),(10, 10, '2025-06-10 20:00:00', 154);
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM WatchLog;
+--------+---------+----------+---------------------+------------------+
| Log_ID | User_ID | Movie_ID | Watch_Date          | Duration_Minutes |
+--------+---------+----------+---------------------+------------------+
|      1 |       1 |        1 | 2025-06-01 20:00:00 |              161 |
|      2 |       2 |        2 | 2025-06-02 19:30:00 |              170 |
|      3 |       3 |        3 | 2025-06-03 18:00:00 |              204 |
|      4 |       4 |        4 | 2025-06-04 21:15:00 |              146 |
|      5 |       5 |        5 | 2025-06-05 20:45:00 |              163 |
|      6 |       6 |        6 | 2025-06-06 19:00:00 |              153 |
|      7 |       7 |        7 | 2025-06-07 22:00:00 |              173 |
|      8 |       8 |        8 | 2025-06-08 17:30:00 |              143 |
|      9 |       9 |        9 | 2025-06-09 21:00:00 |              154 |
|     10 |      10 |       10 | 2025-06-10 20:00:00 |              154 |
+--------+---------+----------+---------------------+------------------+
10 rows in set (0.00 sec)
       SELECT *
    -> FROM Users
    -> WHERE join_date > '2025-01-01'
    -> AND status = 'Active';
+---------+-----------+------------------+------------+--------+
| User_ID | UserName  | Email            | Join_Date  | Status |
+---------+-----------+------------------+------------+--------+
|       1 | rahul123  | rahul@gmail.com  | 2025-01-15 | Active |
|       2 | priya456  | priya@gmail.com  | 2025-02-20 | Active |
|       4 | neha101   | neha@gmail.com   | 2025-03-05 | Active |
|       6 | pooja303  | pooja@gmail.com  | 2025-05-12 | Active |
|       7 | arjun404  | arjun@gmail.com  | 2025-06-25 | Active |
|       8 | simran505 | simran@gmail.com | 2025-07-08 | Active |
|      10 | kavya707  | kavya@gmail.com  | 2025-08-14 | Active |
+---------+-----------+------------------+------------+--------+
7 rows in set (0.01 sec)

mysql> UPDATE Users
    -> SET status = 'Active'
    -> WHERE username = 'rahul123';
Query OK, 0 rows affected (0.00 sec)
Rows matched: 1  Changed: 0  Warnings: 0

mysql> DELETE FROM Users
    -> WHERE status = 'Inactive'
    -> AND user_id NOT IN (
    ->     SELECT user_id
    ->     FROM WatchLog
    -> );
Query OK, 0 rows affected (0.01 sec)


mysql> SELECT
    ->     M.Genre AS Genre_Name,
    ->     COUNT(W.Log_ID) AS Total_Watch_Count
    -> FROM Movie M
    -> INNER JOIN WatchLog W
    -> ON M.Movie_ID = W.Movie_ID
    -> GROUP BY M.Genre
    -> ORDER BY Total_Watch_Count DESC;
+-----------------+-------------------+
| Genre_Name      | Total_Watch_Count |
+-----------------+-------------------+
| Comedy Drama    |                 2 |
| Action Thriller |                 2 |
| Sports Drama    |                 1 |
| Action          |                 1 |
| Drama           |                 1 |
| Romance         |                 1 |
| Horror Comedy   |                 1 |
| Musical Drama   |                 1 |
+-----------------+-------------------+
8 rows in set (0.01 sec)

mysql> SELECT * FROM Movie;
+----------+-------------------+-----------------+--------------+-------------+
| Movie_ID | Title             | Genre           | Release_Year | Rental_Rate |
+----------+-------------------+-----------------+--------------+-------------+
|        1 | Dangal            | Sports Drama    |         2016 |        4.99 |
|        2 | 3 Idiots          | Comedy Drama    |         2009 |        3.99 |
|        3 | Sholay            | Action          |         1975 |        2.99 |
|        4 | Pathaan           | Action Thriller |         2023 |        5.99 |
|        5 | Bajrangi Bhaijaan | Drama           |         2015 |        4.49 |
|        6 | PK                | Comedy Drama    |         2014 |        4.29 |
|        7 | Kabir Singh       | Romance         |         2019 |        3.99 |
|        8 | Bhool Bhulaiyaa 2 | Horror Comedy   |         2022 |        4.99 |
|        9 | Gully Boy         | Musical Drama   |         2019 |        3.49 |
|       10 | War               | Action Thriller |         2019 |        5.49 |
+----------+-------------------+-----------------+--------------+-------------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM Users;
+---------+-----------+------------------+------------+----------+
| User_ID | UserName  | Email            | Join_Date  | Status   |
+---------+-----------+------------------+------------+----------+
|       1 | rahul123  | rahul@gmail.com  | 2025-01-15 | Active   |
|       2 | priya456  | priya@gmail.com  | 2025-02-20 | Active   |
|       3 | amit789   | amit@gmail.com   | 2024-12-10 | Inactive |
|       4 | neha101   | neha@gmail.com   | 2025-03-05 | Active   |
|       5 | vikas202  | vikas@gmail.com  | 2025-04-18 | Inactive |
|       6 | pooja303  | pooja@gmail.com  | 2025-05-12 | Active   |
|       7 | arjun404  | arjun@gmail.com  | 2025-06-25 | Active   |
|       8 | simran505 | simran@gmail.com | 2025-07-08 | Active   |
|       9 | rohit606  | rohit@gmail.com  | 2024-11-30 | Inactive |
|      10 | kavya707  | kavya@gmail.com  | 2025-08-14 | Active   |
+---------+-----------+------------------+------------+----------+
10 rows in set (0.00 sec)

mysql> SELECT * FROM WatchLog;
+--------+---------+----------+---------------------+------------------+
| Log_ID | User_ID | Movie_ID | Watch_Date          | Duration_Minutes |
+--------+---------+----------+---------------------+------------------+
|      1 |       1 |        1 | 2025-06-01 20:00:00 |              161 |
|      2 |       2 |        2 | 2025-06-02 19:30:00 |              170 |
|      3 |       3 |        3 | 2025-06-03 18:00:00 |              204 |
|      4 |       4 |        4 | 2025-06-04 21:15:00 |              146 |
|      5 |       5 |        5 | 2025-06-05 20:45:00 |              163 |
|      6 |       6 |        6 | 2025-06-06 19:00:00 |              153 |
|      7 |       7 |        7 | 2025-06-07 22:00:00 |              173 |
|      8 |       8 |        8 | 2025-06-08 17:30:00 |              143 |
|      9 |       9 |        9 | 2025-06-09 21:00:00 |              154 |
|     10 |      10 |       10 | 2025-06-10 20:00:00 |              154 |
+--------+---------+----------+---------------------+------------------+
10 rows in set (0.00 sec)
