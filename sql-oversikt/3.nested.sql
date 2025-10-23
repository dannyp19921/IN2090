-- Utnytter input From tabell, og output spørring tabell.
Select sum(t1.kolonne2)
From (
    Select t2.kolonne1
    From tabell2 AS t2 INNER JOIN tabell3 AS t3
          ON (t2.kolonne1 = t3.kolonne1)
    Where t3.kolonne2 = 'Noe'
) AS tabellNavn
INNER JOIN
tabell1 AS t1
ON (tabellNavn.kolonne1 = t1.kolonne1)

-- Tilsvarende for aggregater, kan brukte verdi-output som verdi-input
Select kolonne1
From tabell
Where kolonne2 > (Select avg(kolonne2) -- Merk: en verdi og tabell med én verdi behandles likt i SQL
                  From tabell)

-- Hvis vil begrense én verdi til å inneholdt i svarene til annen spørring
Select kolonne1
From tabell1
Where kolonne2 IN (Select kolonne2
                   From tabell2
                   Where kolonne3 = 'noe')

-- With: måte å navngi delspørring på, kan så brukes igjen.
With
   tabellNavn AS (Select kolonne1 From tabell Where kolonne2 LIKE '%noe%')
Select max(t1.kolonne1 - t2.kolonne1) AS diff
From tabellNavn AS t1, tabellNavn AS t2

-- Eksempel på ekvivalent to måter å nøste for samme resultat
Select t.produktNavn, t.produktPris
From (
     Select min(produktPris) AS minimum
     From tabell
     ) AS tabellNavn
     INNER JOIN tabell AS t 
     ON (t.produktPris = tabellNavn.minimum)

Select produktNavn, produktPris
From tabell
Where produktPris = (Select min(produktPris)
                  From tabell)