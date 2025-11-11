CREATE DATABASE Foy3
ON PRIMARY
(
    NAME = 'Foy3_Data',
    FILENAME = 'C:\Vtysdeneme\Foy3_Data.mdf', 
    SIZE = 8MB,
    MAXSIZE = UNLIMITED,
    FILEGROWTH = 64MB
)
LOG ON
(
    NAME = 'Foy3_Log',
    FILENAME = 'C:\Vtysdeneme\Foy3_Log.ldf', 
    SIZE = 8MB,
    MAXSIZE = 2048GB,
    FILEGROWTH = 64MB
);
