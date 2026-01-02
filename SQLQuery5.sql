CREATE DATABASE DemoApp
USE DemoApp
CREATE TABLE People
(
Id INT IDENTITY(1,1) PRIMARY KEY,
[Name] NVARCHAR(50) NOT NULL,
[Surname] NVARCHAR(50) NOT NULL,
PhoneNumber NVARCHAR(20),
Email NVARCHAR(30),
Age INT,
Gender NVARCHAR(20),
HasCitizenship BIT NOT NULL
)
CREATE TABLE Countries 
(
Id INT IDENTITY(1,1) PRIMARY KEY,
Name NVARCHAR(30) NOT NULL,
Area DECIMAL(18,2) NOT NULL
)

CREATE TABLE Cities 
(
Id INT IDENTITY(1,1) PRIMARY KEY,
Name NVARCHAR(30) NOT NULL,
Area DECIMAL(18,2) NOT NULL
)
ALTER TABLE Cities
ADD CountryId INT NOT NULL;

ALTER TABLE Cities
ADD FOREIGN KEY (CountryId) REFERENCES Countries(Id);

INSERT INTO Countries (Name, Area)
VALUES 
('Azerbaijan', 86600.00),
('Vatican City', 20000.12);
INSERT INTO Countries (Name, Area)
VALUES ('Austria', 75218.23);

INSERT INTO Cities (Name, Area, CountryId)  
VALUES
('Baku', 2130.00, 1),     
('Ganja', 110.00, 1),     
('Vatican', 20000.12, 2),    
('Vienna', 310.70, 2);   
SELECT * FROM Countries;
 DELETE FROM Countries
WHERE Id = 4;
SELECT * FROM Cities;
UPDATE Cities
SET CountryId = 3
WHERE Name = 'Vienna';

ALTER TABLE People
ADD CityId INT;
ALTER TABLE People
ADD FOREIGN KEY (CityId) REFERENCES Cities(Id);
INSERT INTO People (Name, Surname, PhoneNumber, Email, Age, Gender, HasCitizenship, CityId)
VALUES
('Ali',  'Mammadov', '+994501112233', 'ali@example.com',   28, 'Male',   1, 1),
('Leyla','Hasanova', '+994552223344', 'leyla@example.com', 24, 'Female', 1, 2),
('Marco','Rossi',    '+390612345678', 'marco@example.com', 35, 'Male',   0, 3),
('Anna', 'Muller',   '+436601234567', 'anna@example.com',  27, 'Female', 1, 4);

SELECT
    p.*,
    c.Name  AS City,
    co.Name AS Country
FROM People p
JOIN Cities c ON p.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id;
