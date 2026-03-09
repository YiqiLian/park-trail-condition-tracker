# Codebook

## Table Name
trail_reports

## Description
This table stores trail condition reports submitted through the Shiny application.

## Variables

| Variable | Type | Description |
|---|---|---|
| report_id | integer | Unique ID for each report |
| park_name | text | Name of the park |
| trail_name | text | Name of the trail |
| condition_level | text | Condition of the trail (Good, Muddy, Flooded, Closed) |
| issue_notes | text | Additional notes about the trail condition |
| hazard_count | integer | Number of hazards reported |
| report_date | date | Date when the report was recorded |
| created_at | timestamp | Time when the record was created |

## Notes
- `report_id` is the primary key
- `hazard_count` should be zero or greater
- Data in this project is synthetic for demonstration