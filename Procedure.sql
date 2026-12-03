--процедура добавления новой записи о выдаче книги или журнала
CREATE OR REPLACE PROCEDURE AddDistributionRecord(
    p_LibraryCardID int,
    p_LibrarianID int,
    p_LiterarySourceID int
)
AS $$
BEGIN
    INSERT INTO Distribution (ID_,Issue_Date, Return_Date, Librarian_ID, LibraryCard_ID, LiterarySource_ID)
    VALUES (nextval('Distribution_id_seq'), CURRENT_DATE, NULL, p_LibrarianID, p_LibraryCardID, p_LiterarySourceID);
END;
$$ LANGUAGE plpgsql;

--процедура возврата книги или журнала
CREATE OR REPLACE PROCEDURE ReturnBook(
    p_DistributionID int
)
AS $$
BEGIN
    UPDATE Distribution
    SET Return_Date = CURRENT_DATE
    WHERE ID_ = p_DistributionID AND Return_Date IS NULL;
END;
$$ LANGUAGE plpgsql; 


--процедура добавления новой записи о читателе
CREATE OR REPLACE PROCEDURE AddNewReader(
    reader_name VARCHAR(100),
    reader_lastname VARCHAR(100),
    reader_address VARCHAR(200),
    telephone_number VARCHAR(15)
)
AS $$
DECLARE
    new_id INT;
BEGIN
    INSERT INTO LibraryCard (ID_, Status, Name_, Lastname_, Address_, Telephone_number, Issue_Date, End_Date)
    VALUES (nextval('librarycard_id_seq'), 'Активен', reader_name, reader_lastname, reader_address, telephone_number, CURRENT_DATE, CURRENT_DATE + INTERVAL '1 year');
END;
$$ LANGUAGE plpgsql;


--процедура добавления новой записи о книге или журнале
CREATE OR REPLACE PROCEDURE AddNewLiterarySource(
    title_ VARCHAR(100),
    author_ VARCHAR(100),
    publication_year DATE,
    publisher_ VARCHAR(100),
    availability BOOLEAN,
    subject_id INT
)
AS $$
BEGIN
    INSERT INTO LiterarySource (ID_, Title_, Author_, Publication_Year, Publisher_, Availability, Subject_ID)
    VALUES (nextval('literarysource_id_seq'), title_, author_, publication_year, publisher_, availability, subject_id);
END;
$$ LANGUAGE plpgsql;


--процедура добавления нового библиотекаря
CREATE OR REPLACE PROCEDURE AddNewLibrarianWithSubjects(
    name_ VARCHAR(100),
    lastname_ VARCHAR(100),
    subjects_ INT[]
)
AS $$
DECLARE
    librarian_id INT;
    subject_id INT;
BEGIN
    INSERT INTO Librarian (ID_, Name_, Lastname_)
    VALUES (nextval('librarian_id_seq'), name_, lastname_)
    RETURNING ID_ INTO librarian_id;

    FOREACH subject_id IN ARRAY subjects_
    LOOP
        INSERT INTO Librarian_Subject (Librarian_ID, Subject_ID)
        VALUES (librarian_id, subject_id);
    END LOOP;
END;
$$ LANGUAGE plpgsql;


