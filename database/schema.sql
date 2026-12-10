-- Blood Bank Management System database schema (MySQL)
CREATE DATABASE IF NOT EXISTS bbms;
USE bbms;

CREATE TABLE IF NOT EXISTS donor (
    donorId     INT PRIMARY KEY,
    name        VARCHAR(100),
    fatherName  VARCHAR(100),
    motherName  VARCHAR(100),
    DOB         VARCHAR(20),
    MobileNo    VARCHAR(20),
    gender      VARCHAR(10),
    email       VARCHAR(100),
    bloodGroup  VARCHAR(10),
    city        VARCHAR(100),
    address     VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS stock (
    bloodGroup  VARCHAR(10) PRIMARY KEY,
    units       INT NOT NULL DEFAULT 0
);

INSERT IGNORE INTO stock (bloodGroup, units) VALUES
    ('A+', 0), ('A-', 0), ('B+', 0), ('B-', 0),
    ('O+', 0), ('O-', 0), ('AB+', 0), ('AB-', 0);
