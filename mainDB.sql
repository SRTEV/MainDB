CREATE DATABASE IF NOT EXISTS diplom;
USE diplom;

CREATE TABLE Role (
    ID int NOT NULL AUTO_INCREMENT, 
    Role_name varchar(50) NOT NULL UNIQUE, 
    PRIMARY KEY (ID)
);

CREATE TABLE Card (
    ID int NOT NULL AUTO_INCREMENT, 
    card_number varchar(255) UNIQUE, 
    expiry_date date, 
    CVV_code varchar(4), 
    PRIMARY KEY (ID)
);

CREATE TABLE Vehicle_Type (
    ID int NOT NULL AUTO_INCREMENT, 
    Name varchar(255) NOT NULL, 
    PRIMARY KEY (ID)
);

CREATE TABLE Vehicle_Status (
    ID int NOT NULL AUTO_INCREMENT, 
    Name varchar(255) NOT NULL, 
    PRIMARY KEY (ID)
);

CREATE TABLE `User` (
    ID int NOT NULL AUTO_INCREMENT, 
    Name varchar(255) NOT NULL, 
    Password_hash varchar(255) NOT NULL, 
    Email varchar(255) NOT NULL UNIQUE, 
    Created_at timestamp NOT NULL, 
    Updated_at timestamp NULL, 
    Reset_link varchar(500) UNIQUE, 
    Deleted tinyint(1), 
    Oustanding_balances decimal(15, 2) DEFAULT 0 NOT NULL, 
    Is_Blocked tinyint(1), 
    Blocked_reason text, 
    RoleID int NOT NULL, 
    CardID int, 
    PRIMARY KEY (ID),
    FOREIGN KEY (RoleID) REFERENCES Role(ID),
    FOREIGN KEY (CardID) REFERENCES Card(ID)
);

CREATE TABLE Vehicle (
    ID int NOT NULL AUTO_INCREMENT, 
    Battery_level tinyint, 
    Position_X decimal(9, 6), 
    Position_Y decimal(9, 6), 
    QR_code varchar(255) UNIQUE, 
    Last_activity timestamp, 
    Battery_capacity int, 
    Electricity_consumption int, 
    Scan_time timestamp, 
    Model varchar(255), 
    Deleted tinyint(1), 
    In_Zone BOOLEAN, -- Додана нова колонка
    Vehicle_TypeID int NOT NULL, 
    Vehicle_StatusID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (Vehicle_TypeID) REFERENCES Vehicle_Type(ID),
    FOREIGN KEY (Vehicle_StatusID) REFERENCES Vehicle_Status(ID)
);

CREATE TABLE Rental_Plan (
    ID int NOT NULL AUTO_INCREMENT, 
    `Plan` varchar(255) NOT NULL, 
    Price decimal(15, 2) NOT NULL, 
    Time int, 
    Description varchar(15), 
    Vehicle_TypeID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (Vehicle_TypeID) REFERENCES Vehicle_Type(ID)
);

CREATE TABLE Rental (
    ID int NOT NULL AUTO_INCREMENT, 
    Start_time timestamp NOT NULL, 
    End_time timestamp NULL, 
    Distance decimal(7, 2) DEFAULT 0, 
    Distance_Start int NOT NULL, 
    Distance_end int, 
    UserID int NOT NULL, 
    VehicleID int NOT NULL UNIQUE, 
    Rental_PlanID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (UserID) REFERENCES `User`(ID),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(ID),
    FOREIGN KEY (Rental_PlanID) REFERENCES Rental_Plan(ID)
);

CREATE TABLE Route_History (
    ID int NOT NULL AUTO_INCREMENT,
    VehicleID int NOT NULL,
    RentalID int, 
    Position_X decimal(9, 6) NOT NULL,
    Position_Y decimal(9, 6) NOT NULL,
    Battery_level tinyint,
    Speed decimal(6, 2) DEFAULT 0,
    Recorded_at timestamp DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(ID),
    FOREIGN KEY (RentalID) REFERENCES Rental(ID)
);

CREATE TABLE Payment (
    ID int NOT NULL AUTO_INCREMENT, 
    Status varchar(255) NOT NULL, 
    Amount decimal(15, 2) DEFAULT 0 NOT NULL, 
    Created_At timestamp NOT NULL, 
    RentalID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (RentalID) REFERENCES Rental(ID)
);

CREATE TABLE Competition (
    ID int NOT NULL AUTO_INCREMENT, 
    Start_date date NOT NULL, 
    End_date date NOT NULL, 
    Description varchar(255) NOT NULL, 
    Goal_value int, 
    Vehicle_TypeID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (Vehicle_TypeID) REFERENCES Vehicle_Type(ID)
);

CREATE TABLE Users_result (
    ID int NOT NULL AUTO_INCREMENT, 
    `Rank` int, 
    Score int, 
    Reward_amount int NOT NULL, 
    UserID int NOT NULL UNIQUE, 
    PaymentID int UNIQUE, 
    CompetitionID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (UserID) REFERENCES `User`(ID),
    FOREIGN KEY (PaymentID) REFERENCES Payment(ID),
    FOREIGN KEY (CompetitionID) REFERENCES Competition(ID)
);

CREATE TABLE Goal_type (
    ID int NOT NULL AUTO_INCREMENT, 
    Name varchar(255) UNIQUE, 
    CompetitionID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (CompetitionID) REFERENCES Competition(ID)
);

CREATE TABLE Reward_type (
    ID int NOT NULL AUTO_INCREMENT, 
    Name varchar(255) NOT NULL, 
    Unit varchar(50) NOT NULL UNIQUE, 
    CompetitionID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (CompetitionID) REFERENCES Competition(ID)
);

CREATE TABLE Notifications (
    ID int NOT NULL AUTO_INCREMENT, 
    Text varchar(500) NOT NULL, 
    Status varchar(255) NOT NULL, 
    UserID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (UserID) REFERENCES `User`(ID)
);

CREATE TABLE Report (
    ID int NOT NULL AUTO_INCREMENT, 
    Email varchar(255) NOT NULL, 
    Type varchar(255) NOT NULL, 
    Text varchar(500) NOT NULL, 
    Created_At timestamp NOT NULL, 
    Status varchar(255), 
    UserID int, 
    VehicleID int, 
    PRIMARY KEY (ID),
    FOREIGN KEY (UserID) REFERENCES `User`(ID),
    FOREIGN KEY (VehicleID) REFERENCES Vehicle(ID)
);

CREATE TABLE Report_response (
    ID int NOT NULL AUTO_INCREMENT, 
    Text varchar(500) NOT NULL, 
    Response_to varchar(255) NOT NULL, 
    ReportID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (ReportID) REFERENCES Report(ID)
);

CREATE TABLE Zone (
    ID int NOT NULL AUTO_INCREMENT, 
    Name varchar(255) NOT NULL, 
    Coordinates TEXT, 
    -- Поле Is_Restricted_area успішно видалено
    Created_at timestamp NOT NULL, 
    Updated_at timestamp NULL, 
    Vehicle_TypeID int NOT NULL, 
    PRIMARY KEY (ID),
    FOREIGN KEY (Vehicle_TypeID) REFERENCES Vehicle_Type(ID)
);
