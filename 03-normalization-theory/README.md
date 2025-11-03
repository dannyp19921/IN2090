# Assignment 3 - Normalization Theory

## 📋 Overview

This assignment covers advanced database design theory including functional dependencies, closures, candidate keys, normal forms (1NF through BCNF), and lossless decomposition algorithms. The exercises demonstrate understanding of database normalization principles essential for creating well-structured, anomaly-free database schemas.

## 🎯 Assignment Objectives

- Identify and express functional dependencies (FDs)
- Calculate attribute closures
- Determine candidate keys systematically
- Evaluate relations against normal form definitions
- Perform lossless decomposition to BCNF
- Understand trade-offs in database normalization

## 📝 Assignment Tasks

### Task 1 - Functional Dependencies

**Problem:** Identify functional dependencies for the relation:
```
MAnsatte(navn, født, personnr, lønn, stilling, fareT, hemmeligT, skummeltT, alder)
```

**Functional Dependencies Identified:**

#### a) Birth date determines age
```
født → alder
```
**Interpretation:** "Birth date determines age" or "Age is functionally dependent on birth date"

#### b) Birth date and personnel number determine social security number
```
født, personnr → fødselsnummer
```
**Note:** This represents a candidate key (CK)  
**Alternative interpretation:** Trivial FD `{født, personnr} → {født, personnr}` where this combination is unique

#### c) Salary is determined by position and task assignments
```
stilling, fareT, hemmeligT, skummeltT → lønn
```
**Business rule:** Compensation depends on job position and danger/secrecy/risk levels

#### d) Task danger rating depends on position and task properties
```
stilling, fareT → skummeltT
```
**Business rule:** Whether work is considered dangerous depends on position and if assigned tasks are hazardous

### Task 2 - Closures and Keys

**Relation:**
```
Utstyr(navn, kategori, pris, farlighetsgrad, gradering, leverandør, adresseLeverandør, beholdning)
```
**Abbreviated:** `Utstyr(N, K, P, F, G, L, A, B)`

**Functional Dependencies:**
1. `navn, kategori → farlighetsgrad, gradering`
2. `navn, kategori, leverandør → pris, beholdning`
3. `adresseLeverandør → leverandør`
4. `farlighetsgrad, gradering, leverandør → kategori`

#### a) Closure of A
```
A⁺ = {A, L}
```
**Explanation:** A determines itself (reflexivity) and L through FD 3, but no other attributes

#### b) Closure of NKA
```
NKA⁺ = {N, K, A, L, F, G, P, B}
```
**Derivation:**
- NKA gives itself (reflexivity)
- A alone gives L (FD 3)
- N and K give F and G (FD 1)
- N, K, and L give P and B (FD 2)
- F, G, and L give K, but already present (no duplicates in sets)

#### c) All Candidate Keys

**Algorithm for finding candidate keys:**
1. Attributes not on any right-side must be in all candidate keys
2. Attributes only on right-sides cannot be in any candidate key
3. Start with attributes never on right, compute closure
4. If closure includes all attributes, check minimality
5. If not, extend with one attribute at a time

**Analysis:**
- Not on right-sides: **N, A** (must be in all CKs)
- Only on right-sides: **P, B** (cannot be in any CK)
- Potentially in CKs: **K, F, G, L**

**Closure calculations:**
```
{N, A}⁺ = N, A, L           (insufficient)
{N, A, K}⁺ = N, A, K, L, F, G, P, B  (complete! ✓)
{N, A, F}⁺ = N, A, F, L     (insufficient)
{N, A, G}⁺ = N, A, G, L     (insufficient)
{N, A, L}⁺ = N, A, L        (insufficient)
```

**Result:** The only candidate key is **{N, A, K}** = `{navn, adresseLeverandør, kategori}`

### Task 3 - Normal Forms

#### a) Normal Form Hierarchy

**From lowest to highest:**
- **1NF (First Normal Form):** All attributes are atomic (single-valued)
- **2NF (Second Normal Form):** No partial dependency on candidate key
- **3NF (Third Normal Form):** No transitive dependency through non-key attributes
- **BCNF (Boyce-Codd Normal Form):** Every determinant is a candidate key

**Properties:**
- Higher normal forms contain lower ones (hierarchical)
- More tables = fewer anomalies (insertion, deletion, update)
- Trade-off: More tables require more JOIN operations
- All tables must always be at least 1NF

**Simplified definitions:**
- **1NF:** All attributes are atomic
- **2NF:** Non-key attributes are not dependent on a subset of a candidate key
- **3NF:** Non-key attributes depend only on candidate keys
- **BCNF:** All attributes depend only on a candidate key

#### b) Determining Normal Form

**Relation:**
```
AgenterPåOppdrag(agentId, navn, initialer, født, oppdragsNavn, varighet, lokasjon)
```

**Functional Dependencies:**
1. `agentId → navn, født`
2. `navn, født → agentId`
3. `navn → initialer`
4. `oppdragNavn → varighet, lokasjon`

**Candidate Keys (via closure calculation):**
- `{agentId, oppdragsNavn}`
- `{navn, født, oppdragsNavn}`

**Algorithm for determining normal form:**

For each FD `X → A`:
1. **Is X a superkey?**
   - Yes: BCNF so far, continue to next FD
   - No: BCNF violation, go to step 2

2. **Is A a key attribute?**
   - Yes: 3NF so far, continue to next FD
   - No: 3NF violation, go to step 3

3. **Is X part of a candidate key?**
   - No: 2NF so far, continue to next FD
   - Yes: 2NF violation, schema is 1NF; stop

**Evaluation:**

| FD | X is superkey? | A is key attr? | X part of CK? | Result |
|----|---------------|----------------|---------------|--------|
| 1: agentId → navn, født | No (agentId is attribute in CK) | Yes (both) | N/A | 3NF violation for BCNF |
| 2: navn, født → agentId | No (attributes in CK) | Yes | N/A | 3NF violation for BCNF |
| 3: navn → initialer | No (attribute in CK) | No | Yes | 2NF violation! |

**Conclusion:** Schema is in **1NF**

**Detailed reasoning:**
- FD 1: agentId not superkey → BCNF violation; but navn and født are key attributes → continue
- FD 2: navn, født not superkey → BCNF violation; but agentId is key attribute → continue  
- FD 3: navn not superkey → BCNF violation; initialer not key attribute → 3NF violation; navn is part of CK → 2NF violation; **STOP at 1NF**

### Task 4 - Lossless Decomposition

**Goal:** Decompose relation R to BCNF without losing information

**Original Relation:**
```
R(A, B, C, D, E, F)
```

**Candidate Keys:** `{A, D}` and `{B, C, D}`

**Functional Dependencies:**
1. `A → BC`
2. `BC → A`
3. `D → E`
4. `AD → F`
5. `E → F`

**Split to single right-side attribute:**
1. `A → B`
2. `A → C`
3. `BC → A`
4. `D → E`
5. `AD → F`
6. `E → F`

**Decomposition Algorithm (Recursive):**

**Step 1:** Check if R violates BCNF
- Check FD 1: `A → B`
- Is A a superkey? No (A is only part of CK `{A, D}`)
- **BCNF violation!** Proceed with decomposition

**Step 2:** Compute closure and decompose
```
A⁺ = ABC
```

Decompose R into:
- **S1(A, B, C)** (closure result)
- **S2(A, D, E, F)** (A + everything not in closure)

**Step 3:** Recursively check S1 and S2

**For S1(A, B, C):**

Applicable FDs: `A → B`, `A → C`, `BC → A`

Find candidate key for S1:
- Attributes not on right: none
- Must test: A, B, C, BC
- `{A}⁺ = {A, B, C}` → A is superkey
- Minimal? Yes, A alone is sufficient
- **CK for S1:** `{A}`

Check BCNF:
- FD: `A → B` - A is superkey ✓
- FD: `A → C` - A is superkey ✓
- FD: `BC → A` - Need to check if BC is superkey
  - `{BC}⁺ = {B, C, A}` → BC is superkey ✓

**S1 is in BCNF!** ✓

**For S2(A, D, E, F):**

Applicable FDs: `D → E`, `AD → F`, `E → F`

Find candidate key for S2:
- Must include: A, D (not on any right-side in this subset)
- `{A, D}⁺ = {A, D, E, F}` → complete ✓
- **CK for S2:** `{A, D}`

Check BCNF:
- FD: `D → E` - D is not superkey → **BCNF violation!**

Continue decomposition on S2...

**Key Concept:** Process continues recursively until all resulting relations are in BCNF, ensuring no information loss through the decomposition process.

## 🔑 Key Concepts

### Functional Dependencies
- **Notation:** `X → A` means "X determines A"
- **Reflexivity:** `X → X` always holds
- **Transitivity:** If `X → Y` and `Y → Z`, then `X → Z`
- **Augmentation:** If `X → Y`, then `XZ → YZ`

### Closures
- **Attribute closure (X⁺):** All attributes determined by X through FDs
- **Used for:** Finding candidate keys, checking superkeys

### Keys
- **Superkey:** Any set of attributes that uniquely identifies a row
- **Candidate key (CK):** Minimal superkey
- **Primary key (PK):** Chosen candidate key

### Normal Forms
- Each level addresses specific types of anomalies
- BCNF eliminates most update anomalies
- Trade-off: More joins required for queries

### Decomposition
- **Lossless:** No information lost when splitting relations
- **Dependency-preserving:** All FDs still checkable
- **Goal:** Achieve BCNF while maintaining both properties

## 📚 Learning Outcomes

- Ability to identify functional dependencies from business rules
- Skills in calculating attribute closures systematically
- Understanding of candidate key determination algorithms
- Knowledge of normal form definitions and evaluation
- Proficiency in lossless decomposition to BCNF
- Awareness of normalization trade-offs

## 🔗 Files

- `oblig3__1_.pdf` - Complete assignment with detailed calculations and explanations

---

**Note:** This assignment demonstrates deep understanding of database normalization theory. All analyses represent original solutions applying systematic algorithms to course problems.
