# Assignment 2 - Basic SQL Queries

## 📋 Overview

This assignment introduces fundamental SQL querying concepts using a PostgreSQL database containing astronomical data about planets, stars, and their properties. The exercises demonstrate proficiency in basic SQL operations including SELECT statements, JOIN operations, aggregate functions, and subqueries.

## 🎯 Assignment Objectives

- Connect to PostgreSQL database via SSH and execute SQL scripts
- Write SELECT queries with various filtering conditions
- Perform JOIN operations between multiple tables
- Apply aggregate functions for data analysis
- Use subqueries for complex data retrieval
- Create new database tables with proper constraints

## 🌌 Database Schema

The assignment uses a **planets database** with the following structure:

### Tables
- **planet** - Planetary data (name, mass, discovery year, star)
- **stjerne** (star) - Stellar data (name, distance, mass)
- **materie** (matter) - Molecular composition of planets (planet, molecule)

## 📝 Assignment Tasks

### Task 1 - Database Setup
**Action:** SSH remote connection to PostgreSQL server and execute initialization script
```sql
-- Login to personal database area
-- Execute planeter.sql to create schema
```

### Task 2 - Basic Queries

#### a) Planets around specific star
```sql
SELECT navn
FROM planet
WHERE stjerne = 'Proxima Centauri';
```
**Retrieves:** All planets orbiting Proxima Centauri

#### b) Discovery years for multiple stars
```sql
SELECT DISTINCT oppdaget 
FROM planet 
WHERE stjerne = 'TRAPPIST-1' OR stjerne = 'Kepler-154';
```
**Retrieves:** Unique discovery years for planets around TRAPPIST-1 or Kepler-154

#### c) Counting unknown masses
```sql
SELECT COUNT(p.navn)
FROM planet AS p
WHERE masse IS NULL;
```
**Alternative:** `SELECT COUNT(*) FROM planet WHERE masse IS NULL;`  
**Returns:** Number of planets with unknown mass

#### d) Recent discoveries above average mass
```sql
SELECT navn, masse 
FROM planet 
WHERE oppdaget = '2020' AND masse > (SELECT AVG(masse) FROM planet);
```
**Retrieves:** Planets discovered in 2020 with above-average mass  
**Uses:** Subquery for dynamic comparison

#### e) Time span of discoveries
```sql
SELECT MAX(oppdaget) - MIN(oppdaget) AS difference_years
FROM planet;
```
**Calculates:** Years between first and last planet discovery

### Task 3 - JOIN Operations

#### a) Water-bearing planets in specific mass range
```sql
SELECT p.navn 
FROM planet AS p 
    INNER JOIN materie AS m ON (p.navn = m.planet)
WHERE (masse > 3 AND masse < 10) AND (molekyl = 'H2O');
```
**Concept:** INNER JOIN excludes NULL values on both sides

#### b) Hydrogen in close stars
```sql
SELECT p.navn 
FROM planet AS p
    INNER JOIN stjerne AS s ON (p.stjerne = s.navn)
    INNER JOIN materie AS m ON (m.planet = p.navn)
WHERE (s.avstand < s.masse * 12) AND (molekyl = 'H');
```
**Demonstrates:** Multi-table joins with complex conditions

#### c) Planet pairs around same star
```sql
SELECT * 
FROM (
    SELECT p1.masse AS planetmasse, 
           p1.navn AS planetnavn, 
           s.navn AS stjernenavn, 
           s.avstand AS stjerneavstand
    FROM planet AS p1
        INNER JOIN stjerne AS s ON (p1.stjerne = s.navn) 
    WHERE (p1.masse > 10) AND (s.avstand < 50)
) AS t1
    INNER JOIN planet AS p2 ON (t1.stjernenavn = p2.stjerne)
WHERE (p2.masse > 10) 
    AND (t1.stjerneavstand < 50) 
    AND (t1.planetnavn < p2.navn);
```
**Advanced concept:** Self-join with alphabetical ordering to avoid duplicate pairs  
**Prevents:** "Earth-Mars" and "Mars-Earth" both appearing

### Task 4 - JOIN Type Discussion

**Question:** What happens with NATURAL JOIN on these tables?

**Answer:** 
- Syntactically disjoint attribute names would result in NULL values
- NATURAL JOIN only works when column names match exactly
- The system understands syntax, not semantics (doesn't know 'navn' and 'stjerne' refer to same concept)
- NATURAL JOIN is a type of INNER JOIN (intersection), with disjoint sets producing empty result
- Would work with column renaming to ensure matching names

### Task 5 - Data Insertion

#### a) Insert star data
```sql
INSERT INTO stjerne 
VALUES ('Jorda', 0, 1);
```

#### b) Insert planet data
```sql
INSERT INTO planet 
VALUES ('Sola', 0.003146, NULL, 'Jorda');
```

### Task 6 - Table Creation

```sql
CREATE TABLE observasjon (
    observasjons_id INT PRIMARY KEY,
    tidspunkt TIMESTAMP NOT NULL, 
    planetnavn TEXT NOT NULL, 
    kommentar TEXT
);
```

**Demonstrates:**
- PRIMARY KEY constraint
- NOT NULL constraints
- Appropriate data types (INT, TIMESTAMP, TEXT)

## 🔑 Key Concepts

### JOIN Types
- **INNER JOIN:** Returns only matching rows from both tables
- **LEFT JOIN:** Returns all rows from left table, NULL for non-matching right
- **RIGHT JOIN:** Returns all rows from right table, NULL for non-matching left
- **NATURAL JOIN:** Automatically joins on columns with identical names

### Aggregate Functions
- `COUNT()` - Counts rows
- `AVG()` - Calculates average
- `MAX()` - Finds maximum value
- `MIN()` - Finds minimum value

### Query Techniques
- Table aliases (`AS p`, `AS s`)
- Subqueries in WHERE clauses
- DISTINCT for unique values
- NULL handling with IS NULL/IS NOT NULL

## 📚 Learning Outcomes

- Proficiency in basic SQL SELECT statements
- Understanding of different JOIN types and their use cases
- Ability to use aggregate functions for data analysis
- Skills in writing subqueries for complex conditions
- Knowledge of table creation with proper constraints
- Experience with NULL value handling

## 🔗 Files

- `innlevering2.sql` - Complete SQL script with all queries and comments

---

**Note:** This assignment demonstrates fundamental SQL querying skills on a planetary science database. All queries represent original solutions to course problems.
