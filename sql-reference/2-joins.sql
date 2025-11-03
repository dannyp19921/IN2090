-- Kryssprodukt/Kartesisk produkt (alle mulige komboer) (Cross join)
Select *
From tabell1, tabell2

-- Equi-join, renaming -- implisitt join
Select t1.kolonne2, t2.kolonne3
From tabell1 AS t1, tabell2 AS t2 -- Praktisk med renaming
Where t1.kolonne1 = t2.kolonne1

-- eksplisitt join, ekvivalent med over
Select t1.kolonne2, t2.kolonne3
From tabell1 AS t1 INNER JOIN tabell2 AS t2 ON (t1.kolonne1 = t2.kolonne1) -- ev. bare Join

-- Outer joins (usefull for not losing results when aggregating, 
-- or combining incomplete information from several tables)
Select *
From tabell1 as t1 Left Outer Join tabell2 as t2 on t1.c1 = t2.c2
-- Left Outer Join/Left Join: samme som inner join, 
   -- men hvor alle rader fra t1 som ikke nmatcher noen i t2 blir med sammen med NULL
-- Reft Outer Join/Right Join: samme som inner join, 
   -- men hvor alle rader fra t2 som ikke nmatcher noen i t1 blir med sammen med NULL
-- Full Outer Join/Full Join: kombinasjon av de to over
-- Join "A snitt B", Left Join "A", Right Join "B", Outer Join "A union B" 

-- Theta-join
Select *
From t1, t2
Where <theta>(t1.a, t2.b) -- Hvor <theta> er en relasjon, f.eks. <, =, !=, LIKE eller mer komplisert.

-- Self-join, sammenlikner tabell med seg selv
Select t2.kolonne1, t2.kolonne2
From tabell as t1, tabell as t2
Where p1.kolonne1 = 'noe' AND p1.kolonne2 < p2.kolonne2

-- Naturlig join (joiner på alle kolonner med likt navn, prosjeserer vekk duplikatkolonner -> trenger ikke navngi kolonner)
Select kolonne1
From tabell1 NATURAL JOIN tabell2