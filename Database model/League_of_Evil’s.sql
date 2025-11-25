/* Using The Academy of Villainous Opportunity interview 
and extract the requirements to create a data base */
 
-- First step is creating databes named League of Evil’s .
CREATE DATABASE IF NOT EXISTS League_of_Evil’s ;
USE League_of_Evil’s;
CREATE TABLE students (
    Student_ID       INT AUTO_INCREMENT PRIMARY KEY,
    First_Name       VARCHAR(100) NOT NULL,
    Last_Name        VARCHAR(100) NOT NULL,
    Boarding_Status  BOOLEAN NOT NULL DEFAULT FALSE,
    Fee_amount       DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    Fee_status       ENUM('paid', 'unpaid', 'partial') NOT NULL DEFAULT 'unpaid',
    Receives_bursary BOOLEAN NOT NULL DEFAULT FALSE,
    Grant_ID         INT,
    CONSTRAINT fk_students_grant
        FOREIGN KEY (Grant_ID) REFERENCES grants(Grant_ID)
        ON DELETE SET NULL
);

-- Create grants table:
CREATE TABLE grants (
    Grant_ID     INT AUTO_INCREMENT PRIMARY KEY,
    Grant_Name   VARCHAR(150) NOT NULL,
    description  TEXT
);

-- Create Staff table:
CREATE TABLE staff (
    Staff_ID   INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(150) NOT NULL,
    role       VARCHAR(150) NOT NULL,
    department VARCHAR(150)
);

-- Create activities table:
CREATE TABLE activities (
    Activity_ID   INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(150) NOT NULL,
    description   TEXT,
    Supervisor_ID INT,
    CONSTRAINT fk_activity_supervisor
        FOREIGN KEY (Supervisor_ID) REFERENCES staff(Staff_ID)
        ON DELETE SET NULL
);

-- Creating a student activities participation table ( many to many )
CREATE TABLE student_activities (
    Student_ID  INT NOT NULL,
    Activity_ID INT NOT NULL,
    PRIMARY KEY (Student_ID, Activity_ID),
    CONSTRAINT fk_sa_student
        FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID)
        ON DELETE CASCADE,
    CONSTRAINT fk_sa_activity
        FOREIGN KEY (Activity_ID) REFERENCES Activities(Activity_ID)
        ON DELETE CASCADE -- delete restriction cascade
);
 
 -- Create a facility TABLE:
 CREATE TABLE facilities (
    Facility_ID INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(150) NOT NULL,
    type        VARCHAR(100),
    description TEXT
);

-- Creating a activiti facility table mapping > many to many
CREATE TABLE activity_facility (
    Activity_ID INT NOT NULL,
    Facility_ID INT NOT NULL,
    PRIMARY KEY (Activity_ID, Facility_ID),
    CONSTRAINT fk_af_activity
        FOREIGN KEY (Activity_ID) REFERENCES activities(Activity_ID)
        ON DELETE CASCADE,
    CONSTRAINT fk_af_facility
        FOREIGN KEY (Facility_ID) REFERENCES facilities(Facility_ID)
        ON DELETE CASCADE -- delete restriction cascade
);







