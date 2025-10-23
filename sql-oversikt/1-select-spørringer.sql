Select kolonne1, kolonne2
From skjemanavn.tabell; -- uten skjemanavn blir det default 'public'

-- like, logikk
Select *
From tabell
Where kolonne1 like '%innhold%endelse_' AND NOT   -- _ er wildcard enkelt karakter
      (kolonne2 < '2000-01-01' OR kolonne2 > '2020-12-31');

-- Sortering (minst til størst er default)
Select kolonne1, kolonne2
From tabell
Order By kolonne1 -- tall: verdi, tekst: alfabetisk, tid: kronologisk, etc. 
Order by kolonne2 Desc -- fra størst til minst, sorteres først etter kolonne1, så kolonne2 ved like verdier
Limit 10 -- kun 10 første resultater
Offset <sidetall*10>; -- først 0, så 10, 20 osv. viser da 10 og 10 resultater av gangen

-- % og ~
Select kolonne1
From tabell
Where kolonne1 SIMILAR TO '%(b|d)%' -- | betyr eller, her vil 'abc' være mulig svar
-- LIKE er sikrere mhp. ytelse.
Select kolonne1
From tabell
Where kolonne1 ~ '.*(b|d)*.'; -- . én karakter, * null eller flere. ~ som SIMILAR TO, men for
                             -- vanlige (POSIX) regulære uttrykk

-- NULL, distinct
Select Distinct kolonne2 -- distinct fjerner duplikater
From tabell
Where kolonne3 IS NULL;  -- merk at NULL oppfører som seg ukent, f.eks. er TRUE AND NULL = NULL, TRUE OR NULL = TRUE

-- manipulere kolonner, navngivning
Select kolonne1 || ' ' || (kolonne2 * 10) AS nyttnavn -- || konkatinerer, blir her én kolonne, uten AS intet navn
From tabell;

-- aggregering
Select sum(kolonne2) as summert -- aggregater: sum, avg, max, min, count. De 4 første ignorerer NULL, men gir NULL om bare NULL.
From tabell;                    -- Returnerer én enkelt verdi -> kan ikke kombinereres med andre kolonner i samme Select

Select count(*), count(kolonne2)
From tabell
Where kolonne2 = 10; -- count(*) teller antall rader, count(kolonne2) teller antall rader uten NULL

-- aggregering i grupper
Select kolonne1, kolonne2, avg(kolonne3) as average -- kun grupperte kolonner gir mening å ha utenfor aggregat
From tabell
Group By kolonne1, kolonne2 -- slår sammen der like verdier på alle grupperte kolonner
Having avg(kolonne3) < 10; -- velger ut grupper, 'where for grupper',
                           -- kan ikke bruke navn definert i select, pga Having blir evaluert før de konstrueres
                           
-- rekkefølge
With  -- navn laget med as her kan brukes i etterfølgende spørringer
Select -- navn laget med as her kan brukes i Order By-klausulen og alle ytre spørringer
From -- navn laget med as her kan brukes i alle klausuler utenom samme From-klausul
Where
Group By
Having
Order By
Limit
Offset -- limit og offset kan bytte plass

-- \d tabell    viser tabell-greier

-- Mengdeoperasjoner
(SPØRRING)
UNION -- Mengdeoperasjon
(SPØRRING)
-- Mengdeoperasjoner: UNION, UNION ALL, INTERSECT, INTERSECT ALL, EXCEPT, EXCEPT ALL
-- Ved xxx ALL behandles svarene fra select som multimengde i stedet for mengde
-- Mengdeoperasjoner gir kun mening om spørringene returnerer like mange kolonner og kompatible typer
-- ved union integer og decimal får man numeric

-- Exists (etter where)
Select p.Name
From persons as p
Where NOT EXISTS ( 
      Select *
      From companies as c
      Where c.country = p.country
); 
-- Exists q er sann for en spørring q dersom q har minst ett svar av select-elementet