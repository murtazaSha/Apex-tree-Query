CREATE TABLE EMP (
    EmployeeID   INT PRIMARY KEY,  
    Name         VARCHAR(100) NOT NULL,
    Email        VARCHAR(150),
    Title        VARCHAR(100),
    Department   VARCHAR(100),
    ManagerID    INT NULL 
);


-- Top-level employee (no manager)
INSERT INTO Emp (Employeeid,Name, Email, Title, Department, ManagerID)
VALUES (1,'Alice Khan', 'alice.khan@company.com', 'CEO', 'Executive', NULL);

-- Employees reporting to Alice (EmployeeID = 1)
INSERT INTO Emp (Employeeid,Name, Email, Title, Department, ManagerID)
VALUES (2,'Bilal Ahmed', 'bilal.ahmed@company.com', 'VP Sales', 'Sales', 1);

INSERT INTO Emp (Employeeid,Name, Email, Title, Department, ManagerID)
VALUES (3,'Nadia Farooq', 'nadia.farooq@company.com', 'VP Engineering', 'Engineering', 1);

-- Employees reporting to Bilal (EmployeeID = 2)
INSERT INTO Emp (Employeeid,Name, Email, Title, Department, ManagerID)
VALUES (4,'Sara Malik', 'sara.malik@company.com', 'Sales Rep', 'Sales', 2);

INSERT INTO Emp (Employeeid,Name, Email, Title, Department, ManagerID)
VALUES (5,'Usman Tariq', 'usman.tariq@company.com', 'Sales Rep', 'Sales', 2);

-- Employees reporting to Nadia (EmployeeID = 3)
INSERT INTO Emp (Employeeid,Name, Email, Title, Department, ManagerID)
VALUES (6,'Hina Riaz', 'hina.riaz@company.com', 'Software Engineer', 'Engineering', 3);


------------------ Tree Query-------------------
select case when connect_by_isleaf = 1 then 0
            when level = 1             then 1
            else                           -1
       end as status, 
       level, 
       "NAME" as title, 
       null as icon, 
       "EMPLOYEEID" as value, 
       null as tooltip, 
       apex_util.prepare_url(
    'f?p=' || :app_id || ':29:' || :app_session || ':T:::P29_EMPLOYEEID:' || EMPLOYEEID ) as link 
from "#OWNER#"."EMP"
start with "MANAGERID" is null
connect by prior "EMPLOYEEID" = "MANAGERID"
order siblings by "NAME"