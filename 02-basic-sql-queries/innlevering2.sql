--OBLIG 2 IN2090 
-- (Oppgave 1 var å logge inn i 'postgreSQL' etter fjerninnlogging/SSH, deretter logge inn på eget database-område og starte SQL-script fra planeter.sql for å opprette aktuell database)

--Oppgave 2 
--a) 
SELECT navn
FROM planet
WHERE stjerne = 'Proxima Centauri'; 

--b)
SELECT DISTINCT oppdaget 
FROM planet 
WHERE stjerne = 'TRAPPIST-1' OR stjerne = 'Kepler-154';

--c) 
SELECT count(p.navn)  --Teller alle navnene til planeter som har ukjent masse-verdi 
FROM planet AS p
WHERE masse IS NULL; 

--Alternativt: 
SELECT count(*)
FROM planet 
WHERE masse IS NULL;

--d) 
SELECT navn, masse 
FROM planet 
WHERE oppdaget = '2020' AND masse > (SELECT avg(masse) FROM planet); 

--e) 
SELECT max(oppdaget) - min(oppdaget) AS difference_years
FROM planet;

--Oppgave 3 
--a) 
SELECT p.navn 
FROM planet AS p INNER JOIN materie AS m --Inner Join vs Outer Join har med null-verdier å gjøre. Inner-join vil ikke ha null-verdier, mens outer-join tillater null-verdier på begge sider
    ON(p.navn = m.planet)                       -- Left join tillater null-verdier på høyre siden, Right join tillater null-verdier på venstre siden
WHERE (masse > 3 AND masse < 10) AND (molekyl = 'H2O'); -- Natural join vil joine på identiske kolonnenavn, men forkaste duplikat-kolonne 

--b) 
SELECT p.navn 
FROM planet AS p
    INNER JOIN stjerne AS s ON (p.stjerne = s.navn)
    INNER JOIN materie AS m ON (m.planet = p.navn)
WHERE (s.avstand < s.masse *12) AND (molekyl = 'H');

--c) 
SELECT * 
FROM (SELECT p1.masse AS planetmasse, p1.navn AS planetnavn, s.navn AS stjernenavn, s.avstand AS stjerneavstand
        FROM planet AS p1
        INNER JOIN stjerne AS s ON (p1.stjerne = s.navn) 
        WHERE (p1.masse > 10) AND (s.avstand < 50)) as t1
INNER JOIN planet as p2 ON (t1.stjernenavn = p2.stjerne)
WHERE (p2.masse > 10) AND (t1.stjerneavstand < 50) AND (t1.planetnavn < p2.navn); --Denne siste 'AND' sikrer unngåelse av "jorda-jorda" og hvis vi har "jorda-mars" skal vi ikke ha "mars-jorda"
-- For å utelukke duplikate krysskombinasjoner krever vi alfabetisk sortering (jorda < mars, men mars > jorda; derfor får vi bare en av disse kombinasjonene)

--Oppgave 4 
-- De er syntaktiske disjunkte mengder så vi vil få bare NULL-verdier. Maskinen skjønner ikke at navn og stjerne refererer til det samme (semantikk), maskinen skjønner bare syntaks. 
-- Natural join hadde fungert hvis det var "stjernenavn" i begge tabellene. 
-- Natural Join er en type Inner Join, og inner join er jo "snitting" (intersect), her er det to disjunkte mengder, så resultatet blir en tom tabell ("tom mengde").
-- Natural join hadde fungert hvis vi hadde sørget for omdøping til like kolonnenavn. 

--Oppgave 5 
--a) 
Insert into stjerne 
Values ('Jorda', 0, 1); 

--b) 
Insert into planet 
Values ('Sola', 0.003146, NULL, 'Jorda');

--Oppgave 6 

Create Table observasjon (
    observasjons_id int PRIMARY KEY,
    tidspunkt timestamp NOT NULL, 
    planetnavn text NOT NULL, 
    kommentar text
);

