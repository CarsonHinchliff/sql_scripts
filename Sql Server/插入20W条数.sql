--If object_id('Employee') Is Not Null
--    Drop Table Employee
--If object_id('Department') Is Not Null
--    Drop Table Department
--Go
--Create Table Department
--(
--    ID int Identity(1,1) Not Null,
--    Name nvarchar(50) Not Null,
--    Constraint PK_Department Primary Key(ID Asc)
--)
--Go
--Create Table Employee
--(
--    ID int Identity(1,1) Not Null,
--    DepartmentID int Not Null,
--    Name nvarchar(50) Not Null,
--    Constraint PK_Employee Primary Key(ID Asc),
--    Constraint FK_Employee_DepartmentID Foreign Key(DepartmentID) References Department(ID)
--)
--Create Nonclustered Index IX_Employee_DepartmentID On Employee(DepartmentID Asc)
GO
;With
t0 As(Select ID=1 Union All Select ID=1),
t1 As(Select a.ID From t0 As a,t0 As b),
t2 As(Select a.ID From t1 As a,t1 As b),
t3 As(Select a.ID From t2 As a,t2 As b),
t4 As(Select a.ID From t3 As a,t3 As b),
t5 As(Select a.ID From t4 As a,t4 As b),
t6 As(Select ID=Row_number() Over( Order By a.ID) From t5 As a,t5 As b)
Insert Into Department (Name)
    Select N'Dept'+Rtrim(ID) 
        From t6 
        Where ID<=500000
 
;With
t0 As(Select ID=1 Union All Select ID=1),
t1 As(Select a.ID From t0 As a,t0 As b),
t2 As(Select a.ID From t1 As a,t1 As b),
t3 As(Select a.ID From t2 As a,t2 As b),
t4 As(Select a.ID From t3 As a,t3 As b),
t5 As(Select a.ID From t4 As a,t4 As b),
t6 As(Select ID=Row_number() Over( Order By a.ID) From t5 As a,t5 As b)
Insert Into Employee (DepartmentID,Name)
    Select ID%500000+1,N'Emp'+Rtrim(ID)
        From t6 
        Where ID<=2000000
 
Go