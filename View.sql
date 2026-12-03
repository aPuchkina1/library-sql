CREATE VIEW Distribution_History AS
SELECT
    d.ID_ AS Distribution_ID,
    ls.Title_ AS Book_Title,
	ls.Author_ AS  Book_Author,
    lc.Name_ AS Reader_Name,
    lc.Lastname_ AS Reader_Lastname,
    d.Issue_Date AS Issue_Date,
    d.Return_Date AS Return_Date,
    l.Name_ AS Librarian_Name,
    l.Lastname_ AS Librarian_Lastname
FROM
    Distribution d
JOIN LiterarySource ls ON d.LiterarySource_ID = ls.ID_
JOIN LibraryCard lc ON d.LibraryCard_ID = lc.ID_
JOIN Librarian l ON d.Librarian_ID = l.ID_;

CREATE VIEW OverdueAndDebtors AS
SELECT ls.Title_, ls.Author_, ls.Publication_Year, lc.ID_, lc.Name_, lc.Lastname_, lc.Telephone_number, d.Issue_date
FROM
	Distribution d
JOIN 
    LiterarySource ls ON d.LiterarySource_ID = ls.ID_
JOIN
    LibraryCard lc ON d.LibraryCard_ID = lc.ID_
WHERE 
    d.Return_Date IS NULL 
    AND (CURRENT_DATE - d.Issue_Date) > 15;

CREATE VIEW CurrentBooksStatus AS
SELECT 
    d.ID_ AS Distribution_ID,
    ls.Title_ AS Book_Title,
    CASE 
        WHEN (CURRENT_DATE - d.Issue_Date) > 15 THEN 'просрочена'
        ELSE 'не просрочена'
    END AS Status
FROM 
    Distribution d
JOIN LiterarySource ls ON d.LiterarySource_ID = ls.ID_
WHERE 
    d.Return_Date IS NULL;


CREATE VIEW Librarian_Subjects_Books_Count AS
SELECT 
    l.ID_ AS Librarian_ID,
    l.Name_ AS Librarian_Name,
    l.Lastname_ AS Librarian_Lastname,
    s.Subject_ AS Theme,
    COUNT(ls.ID_) AS Books_Count
FROM 
    Librarian l
JOIN Librarian_Subject lsb ON l.ID_ = lsb.Librarian_ID
JOIN Subject s ON lsb.Subject_ID = s.ID_
LEFT JOIN LiterarySource ls ON s.ID_ = ls.Subject_ID
GROUP BY l.ID_, l.Name_, l.Lastname_, s.Subject_;
