# BookMyShow Database Design Case Study

## Problem Statement

Design a database for a movie ticket booking platform similar to BookMyShow.

The system should:

- Display movies running in a theatre.
- Show available dates.
- Display show timings for a selected date.
- Follow database normalization rules (1NF, 2NF, 3NF, BCNF).
- Provide a query to fetch all movie shows for a given theatre and date.

---

## Entities

1. Theatre
2. Screen
3. Movie
4. Movie_Show

---

## Entity Attributes

### Theatre

- theatre_id (PK)
- theatre_name
- city

### Screen

- screen_id (PK)
- theatre_id (FK)
- screen_name

### Movie

- movie_id (PK)
- movie_name
- language
- certificate
- duration_minutes

### Movie_Show

- show_id (PK)
- movie_id (FK)
- screen_id (FK)
- show_date
- show_time

---

## Relationships

- One Theatre can have many Screens.
- One Screen can host many Shows.
- One Movie can have many Shows.
- Each Show belongs to one Movie and one Screen.

---

## ER Diagram

Refer to:

ER_Diagram.png

---

## Normalization

### First Normal Form (1NF)

- Atomic values only.
- No repeating groups.

### Second Normal Form (2NF)

- No partial dependency.
- All non-key attributes depend on the whole primary key.

### Third Normal Form (3NF)

- No transitive dependency.
- Movie details are stored separately from show details.

### BCNF

- Every determinant is a candidate key.

---

## SQL Files

### create_tables.sql

Contains table creation scripts.

### sample_data.sql

Contains sample records.

### queries.sql

Contains the query required for P2.

---

## P2 Query

Lists all movie shows for a given theatre and date.

Example:

Theatre: PVR Nexus

Date: 2026-06-15

Output includes:

- Movie Name
- Show Time
- Screen Name