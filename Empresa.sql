-- 1. Tabla: Company
CREATE TABLE Company (
  IdCompany INTEGER PRIMARY KEY  -- Clave primaria
);

-- 2. Tabla: Staff
CREATE TABLE Staff (
  IdStaff INTEGER PRIMARY KEY,  -- Clave primaria
  Name VARCHAR(255) NOT NULL,
  DateOfBirth DATE,
  Age INTEGER,
  Address VARCHAR(255),
  Phone VARCHAR(50),
  IdCompany INTEGER NOT NULL,
  FOREIGN KEY (IdCompany) REFERENCES Company(IdCompany)  -- Clave foranea hacia Company
);

-- 3. Tabla: Task
CREATE TABLE Task (
  IdTask INTEGER PRIMARY KEY,  -- Clave primaria
  Description VARCHAR(255) NOT NULL
);

-- 4. Tabla: Work (Relacion entre Staff y Company)
CREATE TABLE Work (
  IdStaff INTEGER NOT NULL,
  IdCompany INTEGER NOT NULL,
  Since DATE,
  PRIMARY KEY (IdStaff, IdCompany),  -- Clave primaria compuesta
  FOREIGN KEY (IdStaff) REFERENCES Staff(IdStaff),  -- Clave foranea hacia Staff
  FOREIGN KEY (IdCompany) REFERENCES Company(IdCompany)  -- Clave foranea hacia Company
);

-- 5. Tabla: Wife (Relacion entre Staff y Wife)
CREATE TABLE Wife (
  IdStaff INTEGER PRIMARY KEY,  -- Clave primaria
  Name VARCHAR(255) NOT NULL,
  FOREIGN KEY (IdStaff) REFERENCES Staff(IdStaff)  -- Clave foranea hacia Staff
);

-- 6. Tabla: Child (Relacion entre Staff y Child)
CREATE TABLE Child (
  IdStaff INTEGER NOT NULL,
  Name VARCHAR(255) NOT NULL,
  PRIMARY KEY (IdStaff, Name),  -- Clave primaria compuesta
  FOREIGN KEY (IdStaff) REFERENCES Staff(IdStaff)  -- Clave foranea hacia Staff
);

-- 7. Tabla: StaffTask (Relacion entre Staff y Task)
CREATE TABLE StaffTask (
  IdStaff INTEGER NOT NULL,
  IdTask INTEGER NOT NULL,
  PRIMARY KEY (IdStaff, IdTask),  -- Clave primaria compuesta
  FOREIGN KEY (IdStaff) REFERENCES Staff(IdStaff),  -- Clave foranea hacia Staff
  FOREIGN KEY (IdTask) REFERENCES Task(IdTask)  -- Clave foranea hacia Task
);

