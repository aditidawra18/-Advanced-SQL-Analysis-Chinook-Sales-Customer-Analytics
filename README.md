# Chinook SQL Analysis Project

This repository contains schema management and analytical querying performed on the Chinook database. The project includes relational schema reinforcement through foreign key constraints and a collection of structured SQL queries addressing customer behavior, revenue performance, product characteristics, and employee support activity.

## Contents
- Dataset schema and ER relationships
- Foreign key constraint creation scripts
- Analytical SQL queries
- Customer segmentation insights
- Sales aggregation metrics
- Product and playlist evaluation
- Employee and support representative performance analysis

## Entity–Relationship Overview
The Chinook schema consists of core entities such as `Customer`, `Invoice`, `InvoiceLine`, `Track`, `Album`, `Artist`, `Genre`, `MediaType`, `Employee`, and `Playlist`, connected through one-to-many and many-to-many relationships. Key relationships enforced include:
- Customers generate invoices
- Invoices aggregate multiple invoice lines
- Tracks belong to albums and genres
- Employees support customers
- PlaylistTrack creates track–playlist junctions

The included ER diagram illustrates these constraints and cardinalities.

## Database Setup
```sql
CREATE DATABASE Chinook;
USE Chinook;
```

Populate the tables using the Chinook sample data, then execute foreign key statements included in `Project chinook.sql`.

## Query Categories
### Customer and Market Insights
- Top customers by invoice revenue
- Average spending aggregated by region
- Identification of single-purchase customers
- Last purchase date comparison

### Sales and Performance Evaluation
- Representative performance by revenue
- Revenue progression by year
- Invoice distribution ranges

### Product and Content Characteristics
- Genre popularity by purchase count
- Track pricing averages by genre
- Playlist population counts

### Strategic Analysis
- Album contribution percentage to artist revenue
- High-spending customer density by city
- Country-specific top-selling artists

## Requirements
To run queries, install any SQL engine supporting standard ANSI SQL operators:
- Microsoft SQL Server (preferred)
- MySQL or PostgreSQL (minor syntax adjustment required)

## Execution
1. Load the Chinook data
2. Execute `Project chinook.sql` to apply all constraints
3. Run `SQLQuery1.sql` to generate outputs and aggregated insights
4. View results through the database client result grid

## Files
```
Project chinook.sql     -- Foreign key and schema enforcement
SQLQuery1.sql           -- Analytical queries
ERDiagram.jpeg          -- Entity relationship reference
```

## Author
Aditi Dawra
