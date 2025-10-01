-- 1. Tabla: PUBLISHER
CREATE TABLE PUBLISHER (
  PublisherName VARCHAR(255) PRIMARY KEY,  -- Clave primaria
  Name VARCHAR(255) NOT NULL,
  Address VARCHAR(255),
  Phone VARCHAR(50)
);

-- 2. Tabla: BOOK
CREATE TABLE BOOK (
  BookId INTEGER PRIMARY KEY,  -- Clave primaria
  Title VARCHAR(255) NOT NULL,
  AuthorName VARCHAR(255) NOT NULL,
  PublisherName VARCHAR(255) NOT NULL,
  FOREIGN KEY (PublisherName) REFERENCES PUBLISHER(PublisherName)  -- Clave foranea a Publisher
);

-- 3. Tabla: LIBRARY_BRANCH
CREATE TABLE LIBRARY_BRANCH (
  BranchId INTEGER PRIMARY KEY,  -- Clave primaria
  BranchName VARCHAR(255) NOT NULL,
  Address VARCHAR(255),
  Phone VARCHAR(50)
);

-- 4. Tabla: BOOK_COPIES
CREATE TABLE BOOK_COPIES (
  BookId INTEGER NOT NULL,
  LibraryBranchId INTEGER NOT NULL,
  NoOfCopies INTEGER NOT NULL,
  PRIMARY KEY (BookId, LibraryBranchId),  -- Clave primaria compuesta
  FOREIGN KEY (BookId) REFERENCES BOOK(BookId),  -- Clave foranea a Book
  FOREIGN KEY (LibraryBranchId) REFERENCES LIBRARY_BRANCH(BranchId)  -- Clave foranea a LibraryBranch
);

-- 5. Tabla: BORROWER
CREATE TABLE BORROWER (
  CardNo INTEGER PRIMARY KEY,  -- Clave primaria
  Name VARCHAR(255) NOT NULL,
  Address VARCHAR(255),
  Phone VARCHAR(50)
);

-- 6. Tabla: BOOK_LOANS
CREATE TABLE BOOK_LOANS (
  BookId INTEGER NOT NULL,
  CardNo INTEGER NOT NULL,
  DateOut DATE NOT NULL,
  DueDate DATE NOT NULL,
  PRIMARY KEY (BookId, CardNo),  -- Clave primaria compuesta
  FOREIGN KEY (BookId) REFERENCES BOOK(BookId),  -- Clave foranea a Book
  FOREIGN KEY (CardNo) REFERENCES BORROWER(CardNo)  -- Clave foranea a Borrower
);
