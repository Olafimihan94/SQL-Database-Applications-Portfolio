# SQL-Database-Applications-Portfolio
SQL projects for concert, parking, &amp; flight tracking databases. Features normalized schemas, stored procedures, DML, &amp; advanced queries (joins, aggregates). Showcases skills in SQL Server, data integrity, &amp; database design for real-world applications.


This repository contains three SQL-based database projects developed for the INFO8776 Database Applications course (Conestoga College, 2024) by Ayodele Fadoju (Student #8904218). These projects demonstrate my proficiency in SQL Server, including database creation, normalization, data manipulation (DML), stored procedures, and advanced querying with joins and aggregates. Each project addresses real-world scenarios, showcasing skills in structured data management, data integrity, and efficient querying, making this a key portfolio piece for roles requiring database expertise.
The projects are:

Concert Promoter Database: A normalized database for managing concert data (artists, venues, attendees).
WRParkingEnforcement Database: Queries for analyzing parking ticket data.
FlightTracker Database: A flight management system with tables for planes, passengers, and luggage.

Features
Concert Promoter Database

Files: 8880-ASN1P2-01-06-2024-AYODELE FADOJU.sql, Info8776-ASN1_P1 Database Application-24-05-2025-Ayodele_Fadoju_8904218.docx, Info8776-ASN1_P2 Database Application-01-05-2025-Ayodele_Fadoju.docx, 8880-ASN2-22-06-2024-Ayodele Fadoju.sql, 8880-ASN2-22-06-2024-Ayodele_Fadoju.docx
Purpose: Design and populate a relational database for a concert promoter, ensuring data consistency via normalization (up to 3NF) and integrity rules.
Key Features:

Schema: Tables for Person, Concert, Genre, Artist, Venue, AgeGroup with primary/foreign keys and constraints (e.g., CHECK for ticket price ≥ $25, UNIQUE for email).
Normalization: Applied 1NF, 2NF, 3NF to eliminate redundancy (e.g., separating genres and artists).
Stored Procedures: AddArtist_AFadoju_4218 and ADDConcert_AFadoju_4218 for safe data insertion with error handling.
DML Operations: Inserted data (e.g., genres: Pop, Rock; venues: Scotiabank Arena; concerts for Harry Styles, Neil Young), updated ticket prices (e.g., Nine Inch Nails to $120), and deleted records (e.g., Jane Tomas).


Insights:

Normalized structure supports efficient concert management.
Stored procedures reduce errors in data entry (e.g., validating genres before artist insertion).
Constraints ensure data integrity (e.g., minimum name lengths, unique emails).



WRParkingEnforcement Database

Files: 8880-ASN3P1-13-07-2024-Ayodele Fadoju.sql, 8880-ASN3-PART1-12-07-2024-Ayodele_Fadoju.docx
Purpose: Query a parking ticket database to extract and analyze data for enforcement insights.
Key Features:

Database Restore: Restored WRParkingEnforcement from a .bak file using SSMS.
Basic Queries:

Retrieved all columns from ParkingTickets.
Filtered fines ≥ $100 (columns: ADDRESS, STREET, REASON, VIOFINE).
Listed tickets without reasons, sorted by ISSUEDATE (descending).
Selected 2020 tickets on streets like 'University'.


Advanced Queries:

Aggregated total tickets and fines per year (GROUP BY YEAR(ISSUEDATE)).
Calculated tickets and average fines per year for years with ≥ 10,000 tickets.
Analyzed 2018 ticket statistics by street (count, average/min/max fines, total fines).




Insights:

Queries reveal high-fine areas and enforcement patterns (e.g., University streets in 2020).
Aggregations support budget planning and resource allocation for parking enforcement.



FlightTracker Database

Files: 8880-ASN3P2-20-07-2024-Ayodele Fadoju (1).sql, 8880-ASN3P2-20-07-2024-Ayodele_Fadoju.docx
Purpose: Create and query a flight tracking database for planes, passengers, flights, and luggage.
Key Features:

Schema: Tables for Planes, Passenger, Flights, FlightDetails, Luggage with foreign key constraints for integrity.
Data Insertion: Added planes (e.g., Boeing 737-700), passengers (including personal details), and flights.
Queries:

Basic joins: INNER JOIN on Passenger and FlightDetails, Luggage and Flights, LEFT JOIN on Planes and Flights, Passenger and Luggage.
Advanced joins: Aggregated luggage counts and weights by flight (INNER JOIN on Flights, Luggage, Planes), and passenger/luggage stats by nationality for flights with >5 passengers (INNER JOIN with LEFT JOIN on Luggage).




Insights:

Tracks passenger and luggage data efficiently, supporting airline operations.
Joins reveal operational metrics (e.g., luggage weight per flight, passenger demographics).



How to Use

Prerequisites:

SQL Server and SQL Server Management Studio (SSMS) installed.
Access to a Windows machine for database restoration and execution.


Concert Promoter Database:

Open 8880-ASN1P2-01-06-2024-AYODELE FADOJU.sql and 8880-ASN2-22-06-2024-Ayodele Fadoju.sql in SSMS.
Execute scripts to create and populate ConcertPromoter database.
Review stored procedures (AddArtist, ADDConcert) and DML operations (e.g., updates, deletes).
Check .docx files for screenshots and documentation.


WRParkingEnforcement Database:

Restore WRParkingEnforcement from a .bak file (instructions in 8880-ASN3P1-13-07-2024-Ayodele Fadoju.sql).
Run queries in SSMS to analyze parking ticket data.
View .docx for query screenshots.


FlightTracker Database:

Run 8880-ASN3P2-20-07-2024-Ayodele Fadoju (1).sql to create FlightTrackerDBAppsAfadoju4218 and populate tables.
Execute join queries to explore flight data.
Refer to .docx for context and visuals.

Requirements

SQL Server: 2019 or later.
SSMS: Latest version for query execution and database restoration.
Files: .sql scripts and .docx documentation (provided).
Optional: Access to Kaggle for related datasets or .bak files for WRParkingEnforcement.


Why This Matters
These projects demonstrate my ability to:

Design normalized relational databases (Concert Promoter).
Perform complex SQL queries with joins and aggregates (WRParkingEnforcement, FlightTracker).
Ensure data integrity via constraints and stored procedures.
Apply database skills to real-world scenarios (concerts, parking, flights).

They complement my Excel and Power BI projects, showcasing a versatile skill set in data management and analysis for roles like Program Assistant or Data Analyst.
