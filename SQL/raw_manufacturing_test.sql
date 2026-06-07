CREATE TABLE Machines (
    MachineID INT,
    MachineType VARCHAR(50),
    Location VARCHAR(50)
);

CREATE TABLE Production (
    OrderID INT,
    MachineID INT,
    ProductionDate VARCHAR(50),
    Output INT,
    Downtime INT
);

CREATE TABLE Quality (
    OrderID INT,
    Defects INT
);

CREATE TABLE Users (
    Email VARCHAR(100),
    Location VARCHAR(50)
);



INSERT INTO Machines VALUES
(1,'Cutter','Pune'),
(2,'Drill','Mumbai'),
(3,'Welder','Delhi'),
(4,'Press','Chennai'),
(5,NULL,'Bangalore'),
(6,'Lathe',NULL),
(7,'  Cutter  ','Pune'),
(8,'Welder','Hyderabad'),
(9,NULL,'Mumbai'),
(10,'Press','Delhi'),
(11,'Lathe','Pune'),
(12,'Cutter',NULL),
(13,'Drill','Chennai'),
(14,'Welder','Bangalore'),
(15,'Press','Hyderabad'),
(15,'Press','Hyderabad'), -- duplicate
(16,NULL,NULL),
(17,'Lathe','Pune'),
(18,'Drill','Mumbai'),
(19,'Cutter','Delhi'),
(20,'Welder','Chennai');


INSERT INTO Production VALUES
(1001,1,'2024-01-01',100,2),
(1002,2,'2024-01-02',150,3),
(1003,3,'invalid_date',200,1),
(1004,4,NULL,250,2),
(1005,5,'2024-01-05',NULL,4),
(1006,6,'2024-01-06',300,NULL),
(1007,7,'2024-01-07',-100,5),
(1008,8,'2024-01-08',400,-2),
(1009,999,'2024-01-09',200,1),
(1010,10,'2030-01-01',500,0),

(1011,11,'2024-02-01',120,2),
(1012,12,'2024-02-02',180,1),
(1013,13,'2024-02-03',220,3),
(1014,14,'2024-02-04',250,4),
(1015,15,'2024-02-05',300,2),
(1016,16,'2024-02-06',NULL,1),
(1017,17,'invalid_date',150,2),
(1018,18,NULL,200,3),
(1019,19,'2024-02-09',-50,2),
(1020,20,'2024-02-10',450,-1),

(1021,1,'2024-03-01',100,2),
(1022,2,'2024-03-02',150,3),
(1023,3,'2024-03-03',200,1),
(1024,4,'2024-03-04',250,2),
(1025,5,'2024-03-05',300,4),
(1026,6,'2024-03-06',350,1),
(1027,7,'2024-03-07',400,2),
(1028,8,'2024-03-08',450,3),
(1029,9,'2024-03-09',500,1),
(1030,10,'2024-03-10',550,0),

(1030,10,'2024-03-10',550,0), -- duplicate
(1031,NULL,'2024-03-11',600,2),
(1032,999,NULL,NULL,NULL),
(1033,12,'future_date',700,2);


INSERT INTO Quality VALUES
(1001,2),
(1002,1),
(1003,NULL),
(1004,4),
(1005,-1),
(1006,3),
(1007,NULL),
(1008,2),
(1009,5),
(1010,20),

(1011,2),
(1012,1),
(1013,3),
(1014,NULL),
(1015,2),
(1016,-2),
(1017,1),
(1018,NULL),
(1019,5),
(1020,15),

(1021,2),
(1022,1),
(1023,3),
(1024,4),
(1025,NULL),
(1026,2),
(1027,1),
(1028,-5),
(1029,2),
(1030,0),

(9999,10), -- orphan
(8888,NULL);


INSERT INTO Users VALUES
('manager_pune@company.com','Pune'),
('manager_mumbai@company.com','Mumbai'),
('manager_delhi@company.com','Delhi'),
('manager_chennai@company.com','Chennai'),
('manager_bangalore@company.com','Bangalore'),
('manager_hyderabad@company.com','Hyderabad'),
('director_india@company.com','ALL');


SELECT name, type_desc
FROM sys.server_principals
WHERE name = 'pbi_users';

SELECT name, is_disabled
FROM sys.sql_logins
WHERE name = 'pbi_users';


ALTER ROLE db_datareader ADD MEMBER pbi_users;
ALTER ROLE db_datawriter ADD MEMBER pbi_users;

EXECUTE AS LOGIN = 'pbi_users';
SELECT SYSTEM_USER;
REVERT;


