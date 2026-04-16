create database spss_app
use spss_app;

CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(100) NOT NULL,
    UserPassword VARCHAR(255) NOT NULL,
    Role VARCHAR(50) DEFAULT 'user'
);

CREATE TABLE Datasets (
    DatasetID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    Name VARCHAR(255),
    Createdate DATETIME DEFAULT GETDATE(),

    constraint fk_userid_datasets foreign key(UserID) references Users (UserID) 
);

CREATE TABLE Variables (
    VariableID INT IDENTITY(1,1) PRIMARY KEY,
    DatasetID INT NOT NULL,
    Name NVARCHAR(255),
    Type NVARCHAR(50),      
    Measure NVARCHAR(50),  

     constraint fk_datasetid_datasets foreign key(DatasetID) references Datasets (DatasetID) 
);

CREATE TABLE DataValues (
    ValueID INT IDENTITY(1,1) PRIMARY KEY,
    DatasetID INT NOT NULL,
    VariableID INT NOT NULL,
    RowIndex INT,
    Value VARCHAR(255),

     constraint fk_Datsetid_datasets foreign key(DatasetID) references Datasets (DatasetID),
    constraint fk_VariableID_DataValues foreign key (VariableID) references Variables (VariableID)
);

CREATE TABLE Analysis (
    AnalysisID INT IDENTITY(1,1) PRIMARY KEY,
    DatasetID INT NOT NULL,
    Type VARCHAR(100),   
    Status VARCHAR(50) DEFAULT 'pending',
    CreatedAt DATETIME DEFAULT GETDATE(),

    constraint fk_datasetid_dataset foreign key(DatasetID) references Datasets (DatasetID)
);

CREATE TABLE Results (
    ResultID INT IDENTITY(1,1) PRIMARY KEY,
    AnalysisID INT NOT NULL,
    OutputText VARCHAR(MAX),
    OutputValue FLOAT,
    CreatedAt DATETIME DEFAULT GETDATE(),

  constraint fk_Results_AnalysisID foreign key(AnalysisID) references Analysis(AnalysisID)
);