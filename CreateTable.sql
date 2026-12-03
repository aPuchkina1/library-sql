CREATE TABLE Librarian
(
	ID_ int PRIMARY KEY,
	Name_ varchar(100) NOT NULL,
	Lastname_ varchar(100) NOT NULL
);

CREATE TABLE Subject
(
	ID_ int PRIMARY KEY,
	Subject_ varchar(100) NOT NULL
);

CREATE TABLE Librarian_Subject
(
	Librarian_ID int references Librarian(ID_) NOT NULL,
	Subject_ID int references Subject(ID_) NOT NULL,
	primary key (Librarian_ID, Subject_ID)
);

CREATE TYPE LibraryCard_Status AS ENUM('Активен', 'Просрочен', 'Заблокирован');

CREATE TABLE LibraryCard
(
	ID_ int PRIMARY KEY,
	Status LibraryCard_Status NOT NULL,
	Name_ varchar(100) NOT NULL,
	Lastname_ varchar(100) NOT NULL,
	Address_ varchar(200) NOT NULL,
	Telephone_number varchar(15) NOT NULL,
	Issue_Date date NOT NULL,
	End_Date date NOT NULL
);

CREATE TABLE LiterarySource
(
	ID_ int PRIMARY KEY,
	Title_ varchar(100) NOT NULL,
	Author_ varchar(100),
	Publication_Year date,
	Publisher_ varchar(100),
	Availability boolean NOT NULL,
	Subject_ID int references Subject(ID_) NOT NULL
);

CREATE TABLE Distribution
(
	ID_ int PRIMARY KEY,
	Issue_Date date NOT NULL,
	Return_Date date CHECK (Return_Date IS NULL OR Return_Date >= Issue_Date),
	Librarian_ID int references Librarian(ID_) NOT NULL,
	LibraryCard_ID int references LibraryCard(ID_) NOT NULL,
	LiterarySource_ID int references LiterarySource(ID_) NOT NULL
);
