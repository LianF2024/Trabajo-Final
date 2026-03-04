create database Personal_Nomina1
USE Personal_nomina;
GO

-- Tabla Employees con emp_no autoincremental y clave primaria
CREATE TABLE Employees (
    emp_no INT IDENTITY(1,1) PRIMARY KEY,
    ci CHAR(10) NOT NULL UNIQUE,
    birth_date DATE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender CHAR(1) NOT NULL,
    hire_date DATE NOT NULL,
    correo VARCHAR(100) NULL UNIQUE,
    status VARCHAR(20) NOT NULL
);
GO


-- TABLA: Departments
CREATE TABLE Departments (
    dept_no INT IDENTITY(1,1) NOT NULL,
    dept_name VARCHAR(50) NOT NULL,
    CONSTRAINT PK_Departments PRIMARY KEY (dept_no)
);
go
--TABLA: Dept_Manager
  
CREATE TABLE Dept_Manager (
    emp_no INT NOT NULL,
    dept_no INT NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NOT NULL,
    PRIMARY KEY (emp_no, dept_no),
    FOREIGN KEY (emp_no) REFERENCES Employees(emp_no),
    FOREIGN KEY (dept_no) REFERENCES Departments(dept_no)
);

--TABLA: Dept_Emp
   
CREATE TABLE Dept_Emp (
    emp_no INT NOT NULL,
    dept_no INT NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NULL,
    PRIMARY KEY (emp_no, dept_no),
    FOREIGN KEY (emp_no) REFERENCES Employees(emp_no),
    FOREIGN KEY (dept_no) REFERENCES Departments(dept_no)
);

*/****************************************************************************************
******************************************************************************************/

   --TABLA: Salaries
  
CREATE TABLE Salaries (
    emp_no INT NOT NULL,
    salary BIGINT NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NULL,
    PRIMARY KEY (emp_no, from_date),
    FOREIGN KEY (emp_no) REFERENCES Employees(emp_no)
);


-- Tabla Users con Id_User autoincremental y emp_no como clave foránea opcional
CREATE TABLE Users (
    Id_User INT IDENTITY(1,1) PRIMARY KEY,
    Usuario VARCHAR(50) NOT NULL UNIQUE,
    Clave VARCHAR(100) NOT NULL,
    emp_no INT NULL,
    CONSTRAINT FK_Users_Employees FOREIGN KEY (emp_no) REFERENCES Employees(emp_no)
);
GO

 --TABLA: Titles
  
CREATE TABLE Titles (
    emp_no INT NOT NULL,
    title VARCHAR(50) NOT NULL,
    from_date DATE NOT NULL,
    to_date DATE NULL,
    PRIMARY KEY (emp_no, title, from_date),
    FOREIGN KEY (emp_no) REFERENCES Employees(emp_no)
);

CREATE TABLE Log_Auditoria_Salarios (
    id INT IDENTITY(1,1) PRIMARY KEY,       -- identificador único autoincremental
    usuario VARCHAR(50) NOT NULL,           -- quién realizó la acción
    fechaActualizacion DATE NOT NULL,       -- fecha del cambio
    DetalleCambio VARCHAR(250) NOT NULL,    -- descripción del cambio
    salario BIGINT NOT NULL,                -- salario afectado
    emp_no INT NOT NULL,                    -- referencia al empleado
    CONSTRAINT FK_LogAuditoria_Employees FOREIGN KEY (emp_no) REFERENCES Employees(emp_no)
);


----------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------

--INGRESO DE DATOS A LAS DIFERENTES TABLAS
----------------------------------------------------------------------------------------------
----------------------------------------------------------------------------------------------
INSERT INTO Employees (ci, birth_date, first_name, last_name, gender, hire_date, correo, status)
VALUES
('1717365001','1985-06-15','Napoleon','Borbor','M','2020-01-01','napoleon.borbor@granja.com','ACTIVO'),
('1717365002','1990-02-20','Maria','Lopez','F','2021-03-01','maria.lopez@granja.com','ACTIVO'),
('1717365003','1988-07-10','Carlos','Perez','M','2022-05-15','carlos.perez@granja.com','ACTIVO'),
('1717365004','1992-11-05','Ana','Martinez','F','2021-07-01','ana.martinez@granja.com','ACTIVO'),
('1717365005','1987-09-25','Jose','Ramirez','M','2019-09-01','jose.ramirez@granja.com','ACTIVO'),
('1717365006','1995-01-12','Luisa','Fernandez','F','2023-01-01','luisa.fernandez@granja.com','ACTIVO'),
('1717365007','1983-04-18','Miguel','Castro','M','2018-02-01','miguel.castro@granja.com','ACTIVO'),
('1717365008','1991-08-30','Sofia','Gomez','F','2020-06-01','sofia.gomez@granja.com','ACTIVO'),
('1717365009','1989-03-22','Pedro','Vargas','M','2022-04-01','pedro.vargas@granja.com','ACTIVO'),
('1717365010','1993-12-10','Andrea','Morales','F','2021-11-01','andrea.morales@granja.com','ACTIVO');


INSERT INTO Departments (dept_name)
VALUES
('Recursos Humanos'),
('Finanzas'),
('Producción'),
('Ventas'),
('Marketing'),
('Logística'),
('Compras'),
('Calidad'),
('Investigación'),
('Tecnología');

select * from Departments
--*************************************************************************************************************

INSERT INTO Dept_Manager (emp_no, dept_no, from_date, to_date)
VALUES
(1, 1, '2020-01-01', '2025-12-31'),
(2, 2, '2021-03-01', '2025-12-31'),
(3, 3, '2022-05-15', '2025-12-31'),
(4, 4, '2021-07-01', '2025-12-31'),
(5, 5, '2019-09-01', '2025-12-31'),
(6, 6, '2023-01-01', '2025-12-31'),
(7, 7, '2018-02-01', '2025-12-31'),
(8, 8, '2020-06-01', '2025-12-31'),
(9, 9, '2022-04-01', '2025-12-31'),
(10,10,'2021-11-01', '2025-12-31');

select * from Dept_Manager

--*************************************************************************************************************
INSERT INTO Dept_Emp (emp_no, dept_no, from_date, to_date)
VALUES
(1, 1, '2020-01-01', NULL),
(2, 2, '2021-03-01', NULL),
(3, 3, '2022-05-15', NULL),
(4, 4, '2021-07-01', NULL),
(5, 5, '2019-09-01', NULL),
(6, 6, '2023-01-01', NULL),
(7, 7, '2018-02-01', NULL),
(8, 8, '2020-06-01', NULL),
(9, 9, '2022-04-01', NULL),
(10,10,'2021-11-01', NULL);

select * from Dept_Emp

--*************************************************************************************************************

INSERT INTO Salaries (emp_no, salary, from_date, to_date)
VALUES
(1, 1500, '2020-01-01', NULL),
(2, 1800, '2021-03-01', NULL),
(3, 1200, '2022-05-15', NULL),
(4, 1300, '2021-07-01', NULL),
(5, 2000, '2019-09-01', NULL),
(6, 1100, '2023-01-01', NULL),
(7, 2200, '2018-02-01', NULL),
(8, 1400, '2020-06-01', NULL),
(9, 1250, '2022-04-01', NULL),
(10,1600, '2021-11-01', NULL);
select * from Salaries
--*************************************************************************************************************

INSERT INTO Users (emp_no, usuario, clave)
VALUES
(1,'nborbor','ClaveSegura01'),
(2,'mlopez','ClaveSegura02'),
(3,'cperez','ClaveSegura03'),
(4,'amartinez','ClaveSegura04'),
(5,'jramirez','ClaveSegura05'),
(6,'lfernandez','ClaveSegura06'),
(7,'mcastro','ClaveSegura07'),
(8,'sgomez','ClaveSegura08'),
(9,'pvargas','ClaveSegura09'),
(10,'amorales','ClaveSegura10');

select * from Users

INSERT INTO Log_Auditoria_Salarios (usuario, fechaActualizacion, DetalleCambio, salario, emp_no)
VALUES
('admin','2020-02-01','Ingreso inicial',1500,1),
('admin','2021-04-01','Aumento anual',1800,2),
('rrhh','2022-06-01','Revisión desempeño',1200,3),
('rrhh','2021-08-01','Promoción',1300,4),
('admin','2020-10-01','Ajuste general',2000,5),
('rrhh','2023-02-01','Ingreso nuevo salario',1100,6),
('admin','2019-03-01','Revisión anual',2200,7),
('rrhh','2020-07-01','Aumento desempeño',1400,8),
('admin','2022-05-01','Ajuste general',1250,9),
('rrhh','2021-12-01','Ingreso nuevo salario',1600,10);

select * from Log_Auditoria_Salarios
--*************************************************************************************************************

INSERT INTO Titles (emp_no, title, from_date, to_date)
VALUES
(1,'Supervisor Producción','2020-01-01','2025-01-01'),
(2,'Jefe Sanidad','2021-03-01','2025-01-01'),
(3,'Encargado Alimentación','2022-05-15','2025-01-01'),
(4,'Jefe Mantenimiento','2021-07-01','2025-01-01'),
(5,'Coordinador Logística','2019-09-01','2025-01-01'),
(6,'Ejecutivo Ventas','2023-01-01','2025-01-01'),
(7,'Jefe Compras','2018-02-01','2025-01-01'),
(8,'Analista RRHH','2020-06-01','2025-01-01'),
(9,'Supervisor Calidad','2022-04-01','2025-01-01'),
(10,'Investigador I+D','2021-11-01','2025-01-01');
select * from Titles


-- Procedimiento para registrar usuario
CREATE PROCEDURE sp_RegistrarUsuario
    @Usuario    VARCHAR(50),
    @Clave      VARCHAR(100),
    @Emp_no     INT,
    @Registrado BIT OUTPUT,
    @Mensaje    VARCHAR(100) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF (NOT EXISTS (SELECT 1 FROM Users WHERE Usuario = @Usuario))
    BEGIN
        IF EXISTS (SELECT 1 FROM Employees WHERE emp_no = @Emp_no)
        BEGIN
            INSERT INTO Users (Usuario, Clave, emp_no)
            VALUES (@Usuario, @Clave, @Emp_no);

            SET @Registrado = 1;
            SET @Mensaje = 'Usuario registrado';
        END
        ELSE
        BEGIN
            SET @Registrado = 0;
            SET @Mensaje = 'Empleado no existe';
        END
    END
    ELSE
    BEGIN
        SET @Registrado = 0;
        SET @Mensaje = 'Usuario ya existe';
    END
END;
GO

-- Procedimiento para validar usuario
CREATE PROCEDURE sp_ValidarUsuario
    @Usuario VARCHAR(50),
    @Clave   VARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM Users WHERE Usuario = @Usuario AND Clave = @Clave)
    BEGIN
        SELECT Id_User
        FROM Users 
        WHERE Usuario = @Usuario AND Clave = @Clave;
    END
    ELSE
    BEGIN
        SELECT 0 AS Id;
    END
END;
GO

-- Ejemplo de ejecución
DECLARE @Registrado BIT, 
        @Mensaje VARCHAR(100);

EXEC sp_RegistrarUsuario 
    @Usuario    = 'llian@gmail.com', 
    @Clave      = '5649899', 
    @Emp_no     = 11,  -- Debe existir en Employees
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;

SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;
GO

select * from Users

DECLARE @Registrado BIT, 
        @Mensaje VARCHAR(100);

-- Usuario para Napoleón Borbor (emp_no = 1)
EXEC sp_RegistrarUsuario 
    @Usuario    = 'napoleon.borbor@granja.com', 
    @Clave      = 'clave123', 
    @Emp_no     = 1,
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;
SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;

-- Usuario para María López (emp_no = 2)
EXEC sp_RegistrarUsuario 
    @Usuario    = 'maria.lopez@granja.com', 
    @Clave      = 'clave123', 
    @Emp_no     = 2,
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;
SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;

-- Usuario para Carlos Pérez (emp_no = 3)
EXEC sp_RegistrarUsuario 
    @Usuario    = 'carlos.perez@granja.com', 
    @Clave      = 'clave123', 
    @Emp_no     = 3,
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;
SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;

-- Usuario para Ana Martínez (emp_no = 4)
EXEC sp_RegistrarUsuario 
    @Usuario    = 'ana.martinez@granja.com', 
    @Clave      = 'clave123', 
    @Emp_no     = 4,
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;
SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;

-- Usuario para José Ramírez (emp_no = 5)
EXEC sp_RegistrarUsuario 
    @Usuario    = 'jose.ramirez@granja.com', 
    @Clave      = 'clave123', 
    @Emp_no     = 5,
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;
SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;

-- Usuario para Luisa Fernández (emp_no = 6)
EXEC sp_RegistrarUsuario 
    @Usuario    = 'luisa.fernandez@granja.com', 
    @Clave      = 'clave123', 
    @Emp_no     = 6,
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;
SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;

-- Usuario para Miguel Castro (emp_no = 7)
EXEC sp_RegistrarUsuario 
    @Usuario    = 'miguel.castro@granja.com', 
    @Clave      = 'clave123', 
    @Emp_no     = 7,
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;
SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;

-- Usuario para Sofía Gómez (emp_no = 8)
EXEC sp_RegistrarUsuario 
    @Usuario    = 'sofia.gomez@granja.com', 
    @Clave      = 'clave123', 
    @Emp_no     = 8,
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;
SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;

-- Usuario para Pedro Vargas (emp_no = 9)
EXEC sp_RegistrarUsuario 
    @Usuario    = 'pedro.vargas@granja.com', 
    @Clave      = 'clave123', 
    @Emp_no     = 9,
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;
SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;

-- Usuario para Andrea Morales (emp_no = 10)
EXEC sp_RegistrarUsuario 
    @Usuario    = 'andrea.morales@granja.com', 
    @Clave      = 'clave123', 
    @Emp_no     = 10,
    @Registrado = @Registrado OUTPUT, 
    @Mensaje    = @Mensaje OUTPUT;
SELECT @Registrado AS Registrado, @Mensaje AS Mensaje;

-- Validación de Napoleón Borbor
EXEC sp_ValidarUsuario 
    @Usuario = 'napoleon.borbor@granja.com', 
    @Clave   = 'clave123';

-- Validación de María López
EXEC sp_ValidarUsuario 
    @Usuario = 'maria.lopez@granja.com', 
    @Clave   = 'clave123';

-- Validación de Carlos Pérez
EXEC sp_ValidarUsuario 
    @Usuario = 'carlos.perez@granja.com', 
    @Clave   = 'clave123';

-- Validación de Ana Martínez
EXEC sp_ValidarUsuario 
    @Usuario = 'ana.martinez@granja.com', 
    @Clave   = 'clave123';

-- Validación de José Ramírez
EXEC sp_ValidarUsuario 
    @Usuario = 'jose.ramirez@granja.com', 
    @Clave   = 'clave123';

-- Validación de Luisa Fernández
EXEC sp_ValidarUsuario 
    @Usuario = 'luisa.fernandez@granja.com', 
    @Clave   = 'clave123';

-- Validación de Miguel Castro
EXEC sp_ValidarUsuario 
    @Usuario = 'miguel.castro@granja.com', 
    @Clave   = 'clave123';

-- Validación de Sofía Gómez
EXEC sp_ValidarUsuario 
    @Usuario = 'sofia.gomez@granja.com', 
    @Clave   = 'clave123';

-- Validación de Pedro Vargas
EXEC sp_ValidarUsuario 
    @Usuario = 'pedro.vargas@granja.com', 
    @Clave   = 'clave123';

-- Validación de Andrea Morales
EXEC sp_ValidarUsuario 
    @Usuario = 'andrea.morales@granja.com', 
    @Clave   = 'clave123';


    select @Registrado
    select @Mensaje

    select * from Users