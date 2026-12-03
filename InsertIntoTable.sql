CREATE SEQUENCE LibraryCard_id_seq;
CREATE SEQUENCE Librarian_id_seq;
CREATE SEQUENCE Subject_id_seq;
CREATE SEQUENCE LiterarySource_id_seq;
CREATE SEQUENCE Distribution_id_seq;

INSERT INTO Subject (ID_, Subject_) VALUES
    (nextval('subject_id_seq'), 'Фантастика'),
    (nextval('subject_id_seq'), 'Технологии');

INSERT INTO Librarian (ID_, Name_, Lastname_) VALUES
    (nextval('librarian_id_seq'), 'Тестовый', 'Библиотекарь');

INSERT INTO Librarian_Subject VALUES (1, 1), (1, 2);

INSERT INTO LibraryCard VALUES
    (nextval('librarycard_id_seq'), 'Активен', 'Тестовый', 'Читатель 1',
     'Демонстрационный адрес', '00000000001', CURRENT_DATE - 60, CURRENT_DATE + 300),
    (nextval('librarycard_id_seq'), 'Активен', 'Тестовый', 'Читатель 2',
     'Демонстрационный адрес', '00000000002', CURRENT_DATE - 60, CURRENT_DATE + 300);

INSERT INTO LiterarySource VALUES
    (nextval('literarysource_id_seq'), 'Война миров', 'Герберт Уэллс',
     DATE '1898-01-01', 'Демо', true, 1),
    (nextval('literarysource_id_seq'), '451 градус по Фаренгейту', 'Рэй Брэдбери',
     DATE '1953-01-01', 'Демо', false, 1),
    (nextval('literarysource_id_seq'), 'Чистый код', 'Роберт Мартин',
     DATE '2008-01-01', 'Демо', true, 2);

INSERT INTO Distribution VALUES
    (nextval('distribution_id_seq'), CURRENT_DATE - 21, NULL, 1, 2, 2);
