# Assignment 4 - Advanced SQL

## 📋 Overview

This assignment explores advanced SQL querying techniques including grouping, aggregation, Common Table Expressions (CTEs), and complex multi-table joins. The exercises use an IMDB-style film database to demonstrate sophisticated data analysis and retrieval patterns.

## 🎯 Assignment Objectives

- Master GROUP BY and HAVING clauses for data aggregation
- Write Common Table Expressions (CTEs) using WITH clause
- Perform complex multi-table joins with precise filtering
- Apply advanced aggregate functions (COUNT, AVG, MODE)
- Handle data type conversions and regular expression filtering
- Construct sophisticated queries with multiple CTEs

## 🎬 Database Schema

The assignment uses a **film database** with the following key tables:

- **film** - Movie information (filmid, title)
- **person** - People in film industry (personid, firstname, lastname)
- **filmparticipation** - Links people to films (filmid, personid, partid)
- **filmcharacter** - Character names for film roles
- **filmcountry** - Country associations for films
- **filmgenre** - Genre classifications
- **filmrating** - Film rankings/ratings
- **runningtime** - Film durations by country
- **filmitem** - Film type information (movies vs. compilations)

## 📝 Assignment Tasks

### Task 0 - Comments

```sql
-- Single line comment

/* Multi-line comment
   for longer explanations */
```

### Task 1 - Warming Up
**Goal:** Find all actors and their characters in "Star Wars"

#### Solution 1: Explicit INNER JOIN
```sql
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
```

**Key concepts:**
- Common Table Expression (CTE) with `WITH` clause
- String concatenation with `||` operator
- Explicit JOIN conditions for precise control

#### Solution 2: NATURAL JOIN
```sql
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
```

**Natural Join considerations:**
- ✅ Works when tables share identically-named columns with same data
- ✅ Automatically eliminates duplicate columns
- ⚠️ Be careful with ambiguous column names
- ⚠️ Less readable in complex queries

### Task 2 - Countries
**Goal:** Count movies per country, ordered by count

```sql
SELECT      COUNT(filmid) AS number_of_movies, 
            country 
FROM        filmcountry AS fc 
GROUP BY    country
ORDER BY    number_of_movies ASC;
```

**Concepts:**
- `GROUP BY` aggregates rows with identical values
- `COUNT()` counts occurrences within each group
- Result: One row per country with its movie count

**GROUP BY synergy:**
Aggregate functions work with GROUP BY to perform calculations on each group separately. For example, if a country appears multiple times, GROUP BY "collapses" those rows into one, allowing COUNT to sum them up.

### Task 3 - Running Times
**Goal:** Average runtime per country (countries with 200+ films only)

```sql
SELECT      AVG(CAST(time AS INTEGER)) AS avg_runtime, 
            country 
FROM        runningtime 
WHERE       time ~ '^\d+$' AND country IS NOT NULL
GROUP BY    country
HAVING      COUNT(*) >= 200;
```

**Key techniques:**
- `time ~ '^\d+$'` - Regular expression: only numeric strings
- `CAST(time AS INTEGER)` - Type conversion for AVG() function
- `WHERE` filters rows before grouping
- `HAVING` filters groups after aggregation
- `COUNT(*)` counts rows per group (1 runtime = 1 film)

**Important distinction:**
- `WHERE` filters individual rows (before grouping)
- `HAVING` filters aggregated groups (after grouping)

### Task 4 - Complex Compilations
**Goal:** Find top 10 compilations with most genres

```sql
SELECT      title, 
            COUNT(DISTINCT genre) AS no_genres 
FROM        filmitem AS fi 
            JOIN filmgenre AS fg ON (fi.filmid = fg.filmid) 
            JOIN film AS f ON (fi.filmid = f.filmid) 
WHERE       filmtype = 'C'
GROUP BY    f.filmid, title
ORDER BY    no_genres DESC, title ASC
LIMIT       10;
```

**Advanced concepts:**
- `COUNT(DISTINCT genre)` - Counts unique genres only
- `GROUP BY` on both filmid and title (title must be associated with correct filmid)
- Multiple `ORDER BY` criteria: primary (genres DESC), secondary (title ASC)
- `LIMIT 10` restricts output to top 10 results

**Why group by filmid AND title?**
- filmid is unique identifier
- title is selected in output, so must be in GROUP BY
- Ensures title correctly associated with each filmid

### Task 5 - Country Film Habits
**Goal:** Comprehensive country statistics using multiple CTEs

```sql
WITH no_films_by_country AS (
    SELECT country, COUNT(DISTINCT filmid) AS no_films 
    FROM filmcountry
    GROUP BY country 
),

avg_rank_for_countries_films AS (
    SELECT      country, AVG(rank) AS avg_rank 
    FROM        filmrating AS fr 
                JOIN filmcountry AS fc ON (fr.filmid = fc.filmid) 
    GROUP BY    country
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
            JOIN avg_rank_for_countries_films AS avg_rank 
                ON (no_films.country = avg_rank.country)
            JOIN most_popular_genre_by_country AS popular_genre 
                ON (no_films.country = popular_genre.country) 
ORDER BY    country ASC;
```

**Multi-CTE pattern:**
1. **First CTE:** Calculate films per country
2. **Second CTE:** Calculate average rating per country
3. **Third CTE:** Find most common genre per country
4. **Final query:** Join all CTEs together

**Advanced functions:**
- `MODE() WITHIN GROUP (ORDER BY genre)` - Statistical mode (most frequent value)
- This is an ordered-set aggregate function

**Query strategy:**
- Break complex problem into manageable subqueries
- Use CTEs for readability and maintainability
- Join CTEs on common key (country)
- Result: Comprehensive country-level analysis

### Tasks 6-10
```sql
--OPPGAVE 6 - Vennskap 
--OPPGAVE 7 - Mot 
--OPPGAVE 8 - Lunsj 
--OPPGAVE 9 - Introspeksjon 
--OPPGAVE 10 - Kompetanseheving (vanskelig)
```
**Note:** Placeholders for additional advanced exercises (implementation details preserved in assignment file)

## 🔑 Key Concepts

### GROUP BY
- Aggregates rows with identical values in specified column(s)
- Used with aggregate functions to perform calculations per group
- Creates one output row per unique value/combination

### Aggregate Functions
- **SUM()** - Calculates sum
- **COUNT()** - Counts rows/values
- **AVG()** - Calculates average
- **MAX()** - Finds maximum
- **MIN()** - Finds minimum
- **MODE() WITHIN GROUP** - Finds most frequent value

### HAVING
- Filters groups after aggregation
- Uses aggregate function results in conditions
- Applied after GROUP BY, unlike WHERE (before)

### Common Table Expressions (CTEs)
- Temporary named result sets using WITH clause
- Improves query readability
- Enables complex queries through composition
- Can reference earlier CTEs in same query

### Other Functions
- **CAST()** - Type conversion
- **Regular expressions (~)** - Pattern matching
- **DISTINCT** - Eliminates duplicates
- **String concatenation (||)** - Combines strings

### WHERE vs HAVING

| WHERE | HAVING |
|-------|--------|
| Filters individual rows | Filters aggregated groups |
| Applied before grouping | Applied after grouping |
| Cannot use aggregate functions | Uses aggregate functions |
| Example: `WHERE price > 100` | Example: `HAVING COUNT(*) > 5` |

## 📚 Learning Outcomes

- Mastery of GROUP BY for data aggregation
- Proficiency with aggregate functions
- Understanding of HAVING vs WHERE distinction
- Ability to write multi-CTE queries
- Skills in complex multi-table joins
- Knowledge of advanced SQL functions (MODE, CAST)
- Experience with data type handling and filtering

## 🔗 Files

- `innlevering4.sql` - Complete SQL script with detailed comments

---

**Note:** This assignment demonstrates advanced SQL querying capabilities on a complex relational database. All queries represent original solutions to course problems, with extensive inline documentation explaining design decisions and SQL concepts.
