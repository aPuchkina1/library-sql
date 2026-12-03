--Просмотр всех активных читательских билетов:
SELECT ID_, Name_, Lastname_, Address_, Telephone_number 
FROM LibraryCard 
WHERE status = 'Активен';

--запрос, который выводит информацию о должниках
SELECT ID_, Name_, Lastname_, Address_, Telephone_number
FROM LibraryCard
WHERE Status = 'Заблокирован';

--Просмотр всех просроченных читательских билетов:
SELECT ID_, Name_, Lastname_, Address_, Telephone_number
FROM LibraryCard
WHERE Status = 'Просрочен';

--запрос, который выводит информацию о недоступных книгах
SELECT ID_, Title_, Author_, publisher_, Publication_Year
FROM LiterarySource 
WHERE Availability = false;

--запрос, который выводит информацию о доступных книгах
SELECT ID_, Title_, Author_, publisher_, Publication_Year
FROM LiterarySource 
WHERE Availability = true;


