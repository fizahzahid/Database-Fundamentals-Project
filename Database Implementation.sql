/* (Database Fundamentals, Assignment Part D, Spring 2024) */
/* First author's name: Fizah Zahid (25356318) */
/* First author's email: fizah.zahid@STUDENT.UTS.EDU.AU */
/* Second author's name: Roha Sohaib (25330554) */
/* Second author's email: roha.sohaib@STUDENT.UTS.EDU.AU */
/* script name: GooglePlay.SQL */
/* purpose: Builds PostgreSQL tables for Google Play, managing user transactions for various applications */
/* date: 27 October 2024 */
/* The URL for the website related to this database is https://play.google.com/store/games?hl=en */

/*================================================================================================= */

/*================================================================================================= */
/* Create and insert into the tables below */

/* Create Users table with primary key (UserID) */
CREATE TABLE Users (
    UserID INT NOT NULL,
    F_Name VARCHAR(50) NOT NULL,
    L_Name VARCHAR(50) NOT NULL,
    PhoneNumber VARCHAR(20),
    Address VARCHAR(100),
    CONSTRAINT Users_PK PRIMARY KEY (UserID)                
);

/* Create App table with primary key and constraints */
CREATE TABLE App (
    AppID INT NOT NULL,
    AppName VARCHAR(50) NOT NULL,
    DeveloperID INT NOT NULL,
    Price DECIMAL(6,2),
    Version VARCHAR(20) NOT NULL,
    Description TEXT,
    CONSTRAINT App_PK PRIMARY KEY (AppID),                     
    CONSTRAINT App_CHK_Price CHECK (Price >= 0)                
);

/* Create Transactions table as the associative entity */
CREATE TABLE Transactions (
    TransactionID INT NOT NULL,
    UserID INT NOT NULL,
    AppID INT NOT NULL,
    PaymentMethod VARCHAR(20) NOT NULL,
    Amount DECIMAL(6,2) NOT NULL,
    DateOfPurchase DATE NOT NULL,
    SubscriptionDetails VARCHAR(50),
    CONSTRAINT Transactions_PK PRIMARY KEY (TransactionID),     
    CONSTRAINT Transactions_FK_User FOREIGN KEY (UserID)        
        REFERENCES Users(UserID) ON DELETE CASCADE,
    CONSTRAINT Transactions_FK_App FOREIGN KEY (AppID)          
        REFERENCES App(AppID) ON DELETE SET NULL,              
    CONSTRAINT Transactions_CHK_Amount CHECK (Amount >= 0)      
);

/* Insert data into Users table */
INSERT INTO Users (UserID, F_Name, L_Name, PhoneNumber, Address)
VALUES (1098, 'John', 'Abruzzi', '123-456-7890', '123 Lock St, City, 2179'),
       (2873, 'Mike', 'Scofield', '234-567-8901', '456 Lyle St, City, 3212'),
       (4762, 'Theodore', 'Foster', '345-678-9012', '789 Menangle St, City, 2158'),
       (5941, 'Sarah', 'Tancredi', '456-789-0123', '101 Stapleton St, City, 2234'),
       (2145, 'Lincoln', 'Morgan', '567-890-1234', '202 Rockwood St, City, 2432');

/* Insert data into App table */
INSERT INTO App (AppID, AppName, DeveloperID, Price, Version, Description)
VALUES (1468, 'Fit4lyfe', 100, 0.99, '1.0', 'A fitness tracking app that features workout plans'),
       (2571, 'BudgetBudgie', 101, 1.99, '2.0', 'An app that helps keep record of personal finances'),
       (3731, 'CampusScene', 102, 2.99, '1.1', 'An app for new students to help navigate campuses'),
       (2797, 'DrawIt', 103, 4.99, '3.0', 'A simple creative application to create drawings and sketches'),
       (6849, 'WatchFlix', 104, 0.00, '1.0', 'A streaming app for latest movies and tv shows');

/* Insert data into Transactions table with valid UserID and AppID references */
INSERT INTO Transactions (TransactionID, UserID, AppID, PaymentMethod, Amount, DateOfPurchase, SubscriptionDetails)
VALUES (487, 1098, 1468, 'Credit Card', 0.99, '2024-01-01', 'Monthly'),
       (315, 2873, 2571, 'Debit Card', 1.99, '2024-02-01', 'Yearly'),
       (545, 4762, 3731, 'Credit Card', 2.99, '2024-03-01', 'Monthly'),
       (421, 5941, 2797, 'PayPal', 4.99, '2024-04-01', 'Monthly'),
       (873, 2145, 6849, 'Credit Card', 0.00, '2024-05-01', 'One-time');

/*================================================================================================= */
/* Select * from TableName Statements */
/* Note: Please write the “select * from TableName” statements in one line. */

/* 2.b.1: Question: Get all the information of all users stored in the database. */
/* 2.b.1: SELECT statement: */ SELECT * FROM Users;

/* 2.b.2: Question: Get all the information of all applications stored in the database. */
/* 2.b.2: SELECT statement: */ SELECT * FROM App;

/* 2.b.3: Question: Get all the information of all transactions stored in the database. */
/* 2.b.3: SELECT statement: */ SELECT * FROM Transactions;

/*================================================================================================= */
/* 3.a: Question: Get the total amount spent by each user who has spent more than $2. */
/* 3.a: SELECT statement using Group by: */ 
SELECT UserID, SUM(Amount) AS TotalSpent FROM Transactions GROUP BY UserID HAVING SUM(Amount) > 2;

/* 3.b: Question: Get the first and last names of users, the app names, and amounts spent on transactions. */
/* 3.b: SELECT statement using Inner Join: */ 
SELECT Users.F_Name, Users.L_Name, App.AppName, Transactions.Amount
FROM Users
INNER JOIN Transactions ON Users.UserID = Transactions.UserID
INNER JOIN App ON Transactions.AppID = App.AppID;

/* 3.c: Question: Get the names of users who have purchased apps priced over $2. */
/* 3.c: SELECT statement using Sub Query: */ 
SELECT F_Name, L_Name 
FROM Users 
WHERE UserID IN (
    SELECT UserID FROM Transactions WHERE AppID IN (
        SELECT AppID FROM App WHERE Price > 2
    )
);
