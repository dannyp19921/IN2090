--Oppave 0 
/* Dersom vi ønsker å skrive kommentarer over flere linjer, 
kan det gjøres slik som dette */ 

--OPPGAVE 1 - Oppvarming (kolonner: name, character)

--Med (eksplisitt) Inner Join 
WITH actors AS (
    SELECT * 
    FROM film AS f 
    JOIN filmparticipation AS fp ON (f.filmid = fp.filmid)
    JOIN person AS p ON (fp.personid = p.personid)
    JOIN filmcharacter AS fc ON (fp.partid = fc.partid) 
)

SELECT  firstname || ' ' || lastname AS full_name, 
        filmcharacter AS character
FROM    actors    
WHERE   title = 'Star Wars'; 
/* Eksplisitte joins gir oss bedre kontroll over sammenkoblinger, 
spesielt hvis kolonnenavn ikke er entydige. */

--Med (implisitt) Natural Join
WITH actors AS (
    SELECT * 
    FROM film AS f 
    NATURAL JOIN filmparticipation AS fp 
    NATURAL JOIN person AS p 
    NATURAL JOIN filmparticipationinfo AS fpi 
)

SELECT  firstname || ' ' || lastname AS full_name, 
        filmcharacter AS character
FROM    actors
WHERE   title = 'Star Wars'; 
/* Natural Join gikk fint her fordi vi joiner fra en tabell til 
den neste som har en kolonne med samme navn (og som inneholder 
samme data), og dermed sammenføyer vi tabellene mht. felles 
kolonner. Med Natural Join beholder vi bare én kopi i den sammenføyde tabellen
(som stadig blir større for hver join). 

Vær imidlertid OBS på situasjoner hvor det er mange like kolonnenavn 
og det ikke blir entydig hvilke vi skal ha tak i. NJs kan også være 
mindre lesbare i komplekse spørringer */ 

--OPPGAVE 2 - Land (kolonner: number_of_movies, country)
    --(Husk at aggregeringsfunksjoner brukes for å samle flere verdier til én samlet verdi)
    --(Vi skal basically telle antall filmid'er PER LAND, derfor må by GROUP BY på LAND)
SELECT      COUNT(filmid) AS number_of_movies, country 
FROM        filmcountry AS fc 
GROUP BY    country
ORDER BY    number_of_movies ASC; 

/*GROUP BY (synergi med aggregeringsfunksjoner): 
I likhet med en aggregeringsfunksjon vil GROUP BY samle flere verdier 
til én samlet verdi, men der hvor verdiene er like hverandre (typisk strenger).
F.eks. kan det være at hvis et land nevnes flere steder, kan de "smelles sammen" 
til én rad. Derfor vil GROUP BY typisk brukes sammen med en aggregeringsfunksjon, 
for eksempel å summere opp alle verdiene som tilhører et land, og så legge 
landet og verdien i samme rad (land : verdi). 
*/ 

--OPPGAVE 3 - Spilletider (kolonner: avg_runtime, country)

SELECT      AVG(CAST(time AS INTEGER)) AS avg_runtime, country 
FROM        runningtime 
WHERE       time ~'^\d+$' AND country IS NOT NULL   --time ~'^\d+$' bety at vi kun tar med de radene der hvor tids-verdien er en tallsekvens ...
GROUP BY    country                                     -- ... noe som er nødvendig for at AVG() skal virke 
HAVING      COUNT(*) >= 200;  -- 1 kjøretid er for 1 film, mao. vi tar kun med land med minst 200 filmer med kjøretider/rader 


--OPPGAVE 4 - Komplekse mennesker (kolonner: title, no_genres)

SELECT      title, COUNT(DISTINCT genre) AS no_genres 
FROM        filmitem AS fi 
            JOIN filmgenre AS fg ON (fi.filmid = fg.filmid) 
            JOIN film AS f ON (fi.filmid = f.filmid) 
WHERE       filmtype = 'C'
GROUP BY    f.filmid, title --må gruppere etter filmid fordi unik, men siden vi skal SELECT title, så må vi gruppere etter filmid og title sammen (tittel må være assosiert med riktig filmid) (spesifiserer f.filmid fordi den joinede tabellen har 3 kolonner med samme navn) 
ORDER BY    no_genres DESC, title ASC --sorterer fra høyeste ant sjangre og nedover, men ved konflikt om en plass sorterer vi etter tittelens alfabetiske rekkefølge (derav title ASC)
LIMIT       10; 

--OPPGAVE 5 - Land og filmvaner (kolonner: country, no_films, avg_rank, most_common_genre)

WITH no_films_by_country AS (
    SELECT country, COUNT(DISTINCT filmid) AS no_films 
    FROM filmcountry
    GROUP BY country 
),

avg_rank_for_countries_films AS (
    SELECT      country, AVG(rank) AS avg_rank 
    FROM        filmrating AS fr 
                JOIN filmcountry AS fc ON (fr.filmid = fc.filmid) 
    GROUP BY    country --Vil gi automatisk alfabetisk rekkefølge (ASC er default) 
), 

most_popular_genre_by_country AS (
    SELECT country, MODE() WITHIN GROUP (ORDER BY genre) AS most_frequent_genre 
    FROM        filmgenre AS fg  
                JOIN filmcountry AS fc ON (fg.filmid = fc.filmid)   
    GROUP BY    country 
) 

SELECT      country, 
            no_films, 
            avg_rank, 
            most_frequent_genre AS most_popular_genre 
FROM        no_films_by_country AS no_films 
            JOIN avg_rank_for_countries_films AS avg_rank ON (no_films.country = avg_rank.country)
            JOIN most_popular_genre_by_country AS popular_genre ON (no_films.country = popular_genre.country) 
ORDER BY    country ASC; 



--OPPGAVE 6 - Vennskap 

--OPPGAVE 7 - Mot 

--OPPGAVE 8 - Lunsj 

--OPPGAVE 9 - Introspeksjon 

--OPPGAVE 10 - Kompetanseheving (vanskelig)


/* GROUP BY: 
Brukes til å samle flere rader med like verdier i en kolonne (ofte strenger) 
til én gruppe (rad). Dette gjøres ofte i kombinasjon med et 
aggregeringsresultat for hver gruppe. 
*/ 

/* Aggregeringsfunksjoner: 
- SUM()
- COUNT()       Teller alle unike verdier (?), f.eks COUNT(*) teller hvor mange rader det er 
- AVG() 
- MAX()
- MIN() 

Aggregeringsfunksjoner kan brukes til å utføre beregninger 
innenfor hver gruppe lagd av GROUP BY 
(f.eks. å telle antall rader, finne gjennomsnitt, summere etc.)
*/ 

/* HAVING: 
Brukes til å stille kriterer utover WHERE, vha. aggregeringsfunksjoner, for
hvilke verdier som skal tas med  
*/ 

/*Andre funksjoner: 
- CAST() 

*/ 