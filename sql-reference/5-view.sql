-- View, navngitte spørringer
Create View ViewNavn (kolonne1 int, kolonne2 text)
AS
  SPØRRING

-- Kan brukes som vanlig tabell, men beregnes på nytt hver gang brukes.
-- Nyttig for å bygge lag av abstraksjoner over tabellene

-- Bruke view
Select *
From ViewNavn as v
Where v.kolonne2 = "text"

-- View nyttig for å introduesere utledbare attributter, uten å trenge lagre dem/oppdatere dem
Create View person_alder as
Select navn,
       fødselsdato,
       EXTRACT(year FROM age(current_date, fødselsdato)) as alder
From Person

-- View som brukes bør materialiseres, lagres som tabell -> like effektive å spørre som tabeller
Create MATERIALIZED View ViewNavn as
SPØRRING

REFRESH MATERIALIZED View ViewNavn; -- oppdaterer materialized view (skjer ikke automatisk)
