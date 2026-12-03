CREATE UNIQUE INDEX one_open_loan_per_book
ON Distribution (LiterarySource_ID)
WHERE Return_Date IS NULL;

CREATE OR REPLACE FUNCTION validate_loan()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM LibraryCard
        WHERE ID_ = NEW.LibraryCard_ID AND Status = 'Активен'
          AND NEW.Issue_Date BETWEEN Issue_Date AND End_Date
    ) THEN
        RAISE EXCEPTION 'Для выдачи требуется действующий читательский билет';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM Librarian_Subject ls
        JOIN LiterarySource book ON book.Subject_ID = ls.Subject_ID
        WHERE ls.Librarian_ID = NEW.Librarian_ID AND book.ID_ = NEW.LiterarySource_ID
    ) THEN
        RAISE EXCEPTION 'Библиотекарь не обслуживает эту тематику';
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER validate_loan_before_issue
BEFORE INSERT OR UPDATE OF LibraryCard_ID, Librarian_ID, LiterarySource_ID, Issue_Date
ON Distribution
FOR EACH ROW EXECUTE FUNCTION validate_loan();

CREATE OR REPLACE FUNCTION refresh_book_availability()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
    IF TG_OP <> 'INSERT' THEN
        UPDATE LiterarySource book
        SET Availability = NOT EXISTS (
            SELECT 1 FROM Distribution
            WHERE LiterarySource_ID = book.ID_ AND Return_Date IS NULL
        )
        WHERE book.ID_ = OLD.LiterarySource_ID;
    END IF;

    IF TG_OP <> 'DELETE' THEN
        UPDATE LiterarySource book
        SET Availability = NOT EXISTS (
            SELECT 1 FROM Distribution
            WHERE LiterarySource_ID = book.ID_ AND Return_Date IS NULL
        )
        WHERE book.ID_ = NEW.LiterarySource_ID;
    END IF;
    RETURN NULL;
END;
$$;

CREATE TRIGGER refresh_book_availability_after_loan
AFTER INSERT OR UPDATE OR DELETE ON Distribution
FOR EACH ROW EXECUTE FUNCTION refresh_book_availability();
