# Assignment 1 - Database Modeling

## 📋 Overview

This assignment focuses on Entity-Relationship (ER) modeling and the translation of ER diagrams into relational database schemas. The exercises demonstrate understanding of database design principles, relationship cardinalities, and schema realization techniques.

## 🎯 Assignment Objectives

- Interpret ER diagrams with abstract entity and relationship names
- Design ER models for real-world scenarios
- Convert ER diagrams to relational schemas
- Understand and apply database keys (candidate keys, primary keys, foreign keys)

## 📝 Assignment Structure

### Task 1 - Alien Communication
**Problem:** Interpret an abstract ER diagram received from extraterrestrials

**Concepts covered:**
- Entity interpretation (YMLE, BAMLE)
- Relationship understanding (ZLUFF)
- Cardinality constraints (0-to-1, 1-to-many)
- Participation constraints (partial vs. total)

### Task 2 - Human Response
**Problem:** Design an ER diagram describing human society

**Concepts covered:**
- Entity design for real-world concepts (MENNESKE, BOLIG, YRKE, ROM)
- Relationship modeling (BOR, JOBBER, INNEHOLDER, EIER)
- Multi-valued attributes
- Complex cardinality patterns

### Task 3 - Alien Entities
**Problem:** Design an ER diagram for alien database structure

**Concepts covered:**
- Entity relationships (ROMVESEN, GRUPPE, ROMSKIP)
- Hierarchical relationships (LEDER, TILHØRER, FØRER_ROMSKIP_PÅ)
- Attribute modeling

### Task 4 - Communication Storage
**Problem:** Realize an ER model into a complete database schema

**ER Entities:**
- MENNESKE (Person entity with username and personal ID)
- MELDING (Message entity with diagrams and timestamps)
- ROMVESEN (Alien entity with group affiliation)
- VEDLEGG (Attachment entity)

**Relational Schema:**
```
Menneske(brukernavn, personnr, navn)
  - CN: {brukernavn}, {personnr}
  - PN: {personnr}

Melding(id, diagram, dato, klokkeslett, mn)
  - CN: {id}
  - PN: {id}
  - FN: (mn) -> Menneske(personnr)

Romvesen(navn, gruppe)
  - CN: {navn}
  - PN: {navn}

Vedlegg(navn, innhold, id)
  - CN: {navn, id}
  - PN: {navn, id}
  - FN: (id) -> Melding(id)

Rv_mottaker(meldings_id, rv_navn)
  - CN: {meldings_id, rv_navn}
  - PN: {meldings_id, rv_navn}
  - FN: (meldings_id) -> Melding(id)
      (rv_navn) -> Romvesen(navn)

Ansvarsområde(person_id, ansvarsområde)
  - CN: {person_id, ansvarsområde}
  - PN: {person_id, ansvarsområde}
  - FN: (person_id) -> Menneske(personnr)
```

**Design Decisions:**
- Selected `personnr` as primary key over `brukernavn` for stability
- Applied "foreign key in N-side" method for 1-N relationships
- Minimized NULL values and number of relations

## 🔑 Key Concepts

### ER Diagram Components
- **Entities:** Represent objects or concepts (rectangles)
- **Attributes:** Properties of entities (ovals)
- **Relationships:** Connections between entities (diamonds)
- **Keys:** Unique identifiers (underlined attributes)

### Cardinality Constraints
- **0-to-0:** Exactly zero relationships
- **0-to-1:** Zero or one relationship
- **1-to-0:** Exactly one or zero
- **1-to-1:** Exactly one relationship
- **0-to-many:** Zero or more relationships
- **1-to-many:** One or more relationships

### Participation Types
- **Partial participation:** Single line (minimum 0)
- **Total participation:** Double line (minimum 1)

### Realization Algorithm Steps
1. Convert regular entities to relations
2. Convert weak entities to relations
3. Handle 1-1 relationships (merge, foreign key, or new relation)
4. Handle 1-N relationships (foreign key in N-side or new relation)
5. Handle M-N relationships (always create new relation)
6. Handle relationships with attributes
7. Handle multi-valued attributes
8. Add appropriate data types

## 📚 Learning Outcomes

- Understanding of ER modeling notation and semantics
- Ability to design database schemas for complex scenarios
- Knowledge of key types and their proper application
- Skills in translating conceptual models to logical schemas
- Awareness of design trade-offs (NULL values vs. number of relations)

## 🔗 Files

- `Oblig_1_IN2090_Modellering_andre_forsk.pdf` - Complete assignment with hand-drawn ER diagrams and detailed explanations

---

**Note:** This assignment demonstrates academic understanding of database design principles. All ER diagrams and schema designs represent original solutions to course problems.
