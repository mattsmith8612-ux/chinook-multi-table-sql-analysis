# Multi-Table Database Analysis

A short SQL practice project using the Chinook PostgreSQL sample database to analyse customer purchasing behaviour and music sales.

## Objective

Practise querying a relational database containing multiple connected tables, with a particular focus on understanding table relationships and writing multi-table joins.

## Database

The project uses the Chinook sample database, which contains related data on:

- customers
- invoices
- invoice lines
- tracks
- albums
- artists
- genres

## Setup

The repository includes a PostgreSQL script that creates and populates the Chinook sample database.

1. Create a PostgreSQL database for the project.
2. Run `chinook_case_insensitive.sql` to create and populate the tables.
3. Run `analysis.sql` to reproduce the analysis.

## Analysis

The SQL analysis investigates:

- customers generating the most revenue
- albums containing the most tracks
- revenue by customer country
- sales revenue by artist
- sales revenue by genre
- artists with no sales
- the customer spending the most on Rock music

## Key SQL Concepts Practised

- Primary and foreign keys
- One-to-many relationships
- `INNER JOIN`
- `LEFT JOIN`
- Multi-table joins
- `GROUP BY`
- `SUM()` and `COUNT()`
- `WHERE` versus `HAVING`
- `NULL` handling with `COALESCE()`
- Sorting and limiting results

## Key Findings

- Iron Maiden generated the highest artist sales revenue in the dataset.
- Rock generated the highest genre sales revenue.
- The USA generated the highest total invoice revenue.
- 110 artists generated no sales revenue.
- Eduardo Martins was the highest-spending customer on Rock music.

## Tools

- PostgreSQL
- pgAdmin 4
- SQL
- Visual Studio Code