-- Create
Create Schema schemaNavn;

Create Table TabellNavn (
    kolonne1 int PRIMARY KEY, -- Ekv. UNIQUE NOT NULL, kun lov å bruke én gang
    kolonne2 text NOT NULL,
    kolonne3 date UNIQUE,
    kolonneNavn int REFERENCES Tabell2 (kolonneNavn) -- Kan kun legge inn som finnes i Tabell2, nyttig for fremmednøkler
);

-- Alternativ formulering skranker (error om skranker brytes)
Create Table TabellNavn (
    kolonne1 int,
    kolonne2 text,
    Constraint kolonne1 PRIMARY KEY,
    Constraint constraintName UNIQUE (kolonne2, kolonne3) -- Nødvendig syntaks skranke over flere kolonner
);

-- Create via spørring. Skranker må da settes inn i ettertid.
Create Table Tabellnavn as
Select-SPØRRING;

-- Insert
Insert into Tabell
Values (0, 'tekst', 'dato'),
       (1, 'tekst', 'dato');

-- Insert via spørring
Insert into Tabell
Select-SPØRRING; -- kan ha konkrete values i enkelte leddene av select

-- Default og Serial
Create Table tabell (
    kolonne1 SERIAL PRIMARY KEY, -- blir int med SERIAL
    kolonne2 int,
    kolonne3 text,
    kolonne4 text DEFAULT 'default-text'
);
Insert into tabell(kolonne2, kolonne3) -- eksplisitte kolonner
Values (3, 'text'); -- Nå settes kolonne 1 til neste int i rekka (fra 1)
                    -- og kolonne4 til default verdi pga ikke gitt eksplisitt

-- Copy (måte å lese data fra filer, må være superuser). Kan og lese inn via f.eks. Bash, uten superuser.
Copy tabell
From '-/documents/tabell.csv' DELIMITER ',' NULL as '';

-- Slette schema og tabell
Drop Schema schemaNavn;
Drop Table tabell;
Drop Table tabell CASCADE; -- kan ikke slette ved avhengighet, CASCADE sletter alt avhengig også

-- Slette rader
Delete
From tabell
Where kolonneNavn > 10

-- Forandre skjemaelementer
Alter Table tabell
Rename to nyttNavn;

Alter Table tabell
ADD COLUMN kolonneNavn text;

Alter Table tabell
ADD CONSTRAINT constraintName PRIMARY KEY (kolonne1);

-- Forandre data
Update tabell
Set kolonne2 = kolonne2 * 10
Where kolonne1 = 1