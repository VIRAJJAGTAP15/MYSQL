🏏 ODI Cricket SQL Project — Data Cleaning & Transformations

This repository contains a SQL-based data-cleaning project built around an ODI cricket performance dataset. The project focuses on transforming raw CSV data into a structured, cleaned, and analysis-ready MySQL table using real-world data-wrangling techniques.

📂 What’s Included

ODI_data.csv — Raw dataset containing player statistics

code.sql — Complete SQL workflow for importing, cleaning, and preparing the data

🔧 Key SQL Skills Demonstrated
1. Table Creation & Schema Design

Defines a structured table (odi_cricket_data) with typed fields for player performance metrics.

2. Loading External CSV Data

Uses LOAD DATA INFILE to efficiently import large datasets into MySQL.

3. Data Cleaning & Standardization

Includes multiple cleaning operations such as:

Extracting numeric components from text fields (STRIKE_RATE, AVERAGE)

Handling negative or invalid values

Normalizing player roles

Classifying players with CASE expressions

Updating aggregate statistics

Removing low-quality data rows

4. Data Transformation Through Updates

Applies realistic transformations including:

Updating strike rates, averages, and run totals

Reclassifying players as all-rounders

Adjusting stats based on conditions (e.g., incrementing bowler wickets)

5. Data Quality Management

Implements rules to:

Remove incomplete or invalid records

Set default values where required

Ensure consistency across all numeric fields

📊 Purpose of This Project

This repository serves as a practice environment for building SQL proficiency in:

Data cleaning

Data transformation

Conditional logic

Large-scale updates

Real-world preprocessing tasks
