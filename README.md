# Park Trail Condition Tracker

**Author:** Yiqi Lian

## Project Overview
This project is a small Shiny app connected to a Supabase PostgreSQL database.  
It allows park staff to submit trail condition reports and view recent reports and summary statistics.

## Use Case
The app is designed for a simple park service task: tracking trail conditions such as mud, flooding, closures, and visible hazards.

## Features
- Submit a new trail condition report
- Save the report to a Supabase PostgreSQL database
- View summary statistics
- View the 10 most recent reports

## Files
- `app.R` — main Shiny application
- `create_schema.sql` — SQL script to create the table
- `codebook.md` — schema and variable descriptions
- `README.md` — project instructions
- `.gitignore` — prevents secrets from being uploaded
- `.env` — local environment variables for database credentials (not uploaded)

## Packages Used
This app uses the following R packages:

```r
install.packages(c("shiny", "DBI", "RPostgres", "dplyr", "dotenv"))