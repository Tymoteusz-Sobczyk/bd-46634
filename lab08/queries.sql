-- Utworzenie bazy danych
CREATE TABLE pracownicy(
    id                  SERIAL PRIMARY KEY,
    imie                VARCHAR(50) NOT NULL,
    nazwisko            VARCHAR(50) NOT NULL,
    stanowisko          VARCHAR(100),
    data_zatrudnienia   DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE klienci(
    id                  SERIAL PRIMARY KEY,
    imie                VARCHAR(50) NOT NULL,
    nazwisko            VARCHAR(50) NOT NULL,
    email               VARCHAR(150) NOT NULL UNIQUE,
    data_rejestracji    DATE NOT NULL DEFAULT CURRENT_DATE,
    miasto              VARCHAR(100)  
);

CREATE TABLE kategorie(
    id      SERIAL PRIMARY KEY,
    nazwa   VARCHAR(100) NOT NULL,
    opis    TEXT  
);

CREATE TABLE produkty(
    id              SERIAL PRIMARY KEY,
    nazwa           VARCHAR(150) NOT NULL,
    kategoria_id    INTEGER REFERENCES kategorie(id) NOT NULL,
    cena            NUMERIC(10,2) NOT NULL CHECK (cena > 0),
    ilosc_magazyn   INTEGER NOT NULL DEFAULT 0,
    data_dodania    DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE zamowienia(
    id              SERIAL PRIMARY KEY,
    klient_id       INTEGER REFERENCES klienci(id) NOT NULL,
    pracownik_id    INTEGER REFERENCES pracownicy(id),
    data_zamowienia DATE NOT NULL DEFAULT CURRENT_DATE,
    status          VARCHAR(20) NOT NULL CHECK (status IN ('nowe','w realizacji','wyslane','zrealizowane','anulowane')) DEFAULT 'nowe'
);

CREATE TABLE pozycje_zamowien(
    id                  SERIAL PRIMARY KEY,
    zamowienie_id       INTEGER REFERENCES zamowienia(id) ON DELETE CASCADE NOT NULL ,
    produkt_id          INTEGER REFERENCES produkty(id) NOT NULL,
    ilosc               INTEGER NOT NULL CHECK(ilosc > 0),
    cena_jednostkowa    NUMERIC(10,2) NOT NULL
);

-- rozszerzenie bazy danych

CREATE TABLE opinie(
    id              SERIAL PRIMARY KEY,
    produkt_id      INTEGER REFERENCES produkty(id) NOT NULL,
    klient_id       INTEGER REFERENCES klienci(id) NOT NULL,
    ocena           INTEGER NOT NULL CHECK (ocena >= 0 AND ocena <= 5),
    komentarz       TEXT,
    data_dodania    DATE NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (produkt_id, klient_id)
);

CREATE TABLE odpowiedzi_pracownikow(
    opinia_id           INTEGER REFERENCES opinie(id) PRIMARY KEY,
    pracownik_id        INTEGER REFERENCES pracownicy(id) NOT NULL,
    tekst_odpowiedzi    TEXT NOT NULL,
    data_dodania        DATE NOT NULL DEFAULT CURRENT_DATE
);

-- Dane testowe
INSERT INTO pracownicy(imie, nazwisko, stanowisko, data_zatrudnienia) VALUES
('Jan', 'Kowalski', 'Magazynier', CURRENT_DATE),
('Anna', 'Nowak', NULL, '2025-03-15'),
('Piotr', 'Wiśniewski', 'Kierownik magazynu', '2024-11-02'),
('Katarzyna', 'Wójcik', 'Sprzedawca', '2026-01-14'),
('Tomasz', 'Kamiński', 'Specjalista ds. logistyki', '2025-06-20'),
('Agnieszka', 'Lewandowska', 'Księgowa', '2024-08-01'),
('Marek', 'Zieliński', NULL, '2026-04-11'),
('Magdalena', 'Szymańska', 'Specjalista ds. marketingu', '2025-09-30'),
('Krzysztof', 'Woźniak', 'Administrator IT', '2024-05-12'),
('Ewa', 'Dąbrowska', NULL, CURRENT_DATE);

INSERT INTO klienci(imie, nazwisko, email, data_rejestracji, miasto) VALUES
('Magdalena', 'Klich', 'mag12@email.com', CURRENT_DATE, 'Poznań'),
('Tomasz', 'Lewandowski', 't.lewandowski@email.com', '2026-01-10', NULL),
('Karolina', 'Zielińska', 'kzielinska94@email.com', '2026-05-22', 'Kraków'),
('Michał', 'Szymański', 'mszymanski@email.com', '2025-11-18', 'Warszawa'),
('Joanna', 'Kaczmarek', 'joanna.kaczmarek@email.com', '2026-02-04', NULL),
('Paweł', 'Mazur', 'pmazur88@email.com', '2025-12-09', 'Łódź'),
('Natalia', 'Krawczyk', 'natalia.krawczyk@email.com', '2026-07-15', 'Szczecin'),
('Łukasz', 'Piotrowski', 'l.piotrowski@email.com', '2026-03-28', 'Lublin'),
('Monika', 'Grabowska', 'mgrabowska@email.com', '2026-08-19', NULL),
('Jakub', 'Zając', 'jakub.zajac@email.com', CURRENT_DATE, 'Bydgoszcz');

INSERT INTO kategorie(nazwa, opis) VALUES
('Elektronika', 'Kategoria: Elektronika'),
('Dom i ogród', 'Kategoria: Dom i ogród'),
('Książki', 'Kategoria: Książki'),
('Zabawki i gry', 'Kategoria: Zabawki i gry'),
('Zwierzęta', 'Kategoria: Zwierzęta');

INSERT INTO produkty (nazwa, kategoria_id, cena, ilosc_magazyn, data_dodania) VALUES
('Odkurzacz', 1, 200.00, 10, CURRENT_DATE),
('Smartfon Galaxy', 1, 2499.99, 15, CURRENT_DATE),
('Słuchawki bezprzewodowe', 1, 349.00, 25, CURRENT_DATE),
('Monitor 27 cali', 1, 899.50, 8, CURRENT_DATE),
('Kosiarka elektryczna', 2, 549.00, 6, CURRENT_DATE),
('Zestaw garnków', 2, 320.00, 14, CURRENT_DATE),
('Lampa biurkowa LED', 2, 79.99, 30, CURRENT_DATE),
('Wąż ogrodowy 20m', 2, 115.00, 18, CURRENT_DATE),
('Wiedźmin: Ostatnie życzenie', 3, 44.90, 40, CURRENT_DATE),
('Czysty kod', 3, 89.00, 12, CURRENT_DATE),
('Lalka - Bolesław Prus', 3, 35.50, 22, CURRENT_DATE),
('Atlas świata', 3, 129.00, 9, CURRENT_DATE),
('Klocki konstrukcyjne Zamek', 4, 279.00, 16, CURRENT_DATE),
('Gra planszowa Osadnicy', 4, 159.99, 20, CURRENT_DATE),
('Pluszowy miś 50cm', 4, 65.00, 35, CURRENT_DATE),
('Puzzle 1000 elementów', 4, 49.99, 28, CURRENT_DATE),
('Karma sucha dla psa 10kg', 5, 139.00, 19, CURRENT_DATE),
('Drapak dla kota', 5, 189.50, 7, CURRENT_DATE),
('Smycz automatyczna 5m', 5, 54.00, 24, CURRENT_DATE),
('Legowisko ortopedyczne', 5, 149.00, 11, CURRENT_DATE);

INSERT INTO zamowienia (klient_id, pracownik_id, data_zamowienia, status) VALUES
(1, 1, '2026-11-18', 'zrealizowane'),
(2, 2, '2026-11-19', 'wyslane'),
(3, 1, '2026-11-20', 'w realizacji'),
(4, NULL, '2026-11-22', 'nowe'),
(5, 3, '2026-11-23', 'anulowane');

INSERT INTO pozycje_zamowien (zamowienie_id, produkt_id, ilosc, cena_jednostkowa) VALUES
(1, 1, 1, 200.00),
(1, 7, 2, 79.99),
(2, 2, 1, 2499.99),
(2, 3, 1, 349.00),
(3, 9, 2, 44.90),
(3, 10, 1, 89.00),
(4, 13, 1, 279.00),
(4, 16, 3, 49.99),
(5, 17, 2, 139.00),
(5, 19, 1, 54.00);

INSERT INTO opinie (produkt_id, klient_id, ocena, komentarz, data_dodania) VALUES
(1, 1, 5, 'Świetny odkurzacz, bardzo dobrze zbiera sierść i jest cichy.', '2026-11-19'),
(7, 1, 4, 'Lampa daje przyjemne światło, ale kabel mógłby być nieco dłuższy.', '2026-11-20'),
(2, 2, 5, NULL, '2026-11-20'),
(3, 2, 3, 'Dźwięk dobry, jednak po dwóch godzinach trochę uciskają uszy.', '2026-11-21'),
(9, 3, 5, 'Klasyka fantasy w świetnym wydaniu. Szybka wysyłka!', '2026-11-21'),
(13, 4, 2, 'W pudełku brakowało dwóch klocków, czekam na dosłanie.', '2026-11-22'),
(17, 5, 5, NULL, '2026-11-23');

INSERT INTO odpowiedzi_pracownikow (opinia_id, pracownik_id, tekst_odpowiedzi, data_dodania) VALUES
(1, 1, 'Dziękujemy za pozytywną opinię! Cieszymy się, że odkurzacz spełnia oczekiwania.', '2026-11-20'),
(2, 2, 'Dziękujemy za sugestię dotyczącą długości przewodu, przekażemy ją producentowi.', '2026-11-21'),
(4, 1, 'Dziękujemy za opinię. Pałąk słuchawek można delikatnie wyregulować, co powinno poprawić komfort.', '2026-11-22'),
(6, 3, 'Bardzo przepraszamy za zaistniałą sytuację! Brakujące elementy zostały już wysłane kurierem.', '2026-11-23')
(3, 4, 'Dziękujemy za maksymalną ocenę!', '2026-11-21');

-- Zapytanie z nieistniejącym kluczem obcym
INSERT INTO opinie (produkt_id, klient_id, ocena, komentarz) VALUES
(25, 15, 5, NULL);

-- Komunikat z błędem
-- ERROR:  insert or update on table "opinie" violates foreign key constraint "opinie_produkt_id_fkey"
-- Key (produkt_id)=(25) is not present in table "produkty". 

-- SQL state: 23503
-- Detail: Key (produkt_id)=(25) is not present in table "produkty".

-- Zapytanie dla związku N:N
-- Wyświetla listę produktów które mają wystawioną opinię przez 'Magdalenę Klich'
SELECT p.nazwa, o.komentarz, o.ocena, o.data_dodania
FROM produkty p
JOIN opinie o ON o.produkt_id = p.id
JOIN klienci k ON o.klient_id = k.id
WHERE k.imie = 'Magdalena' AND k.nazwisko = 'Klich';
