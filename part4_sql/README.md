Part 4 – SQL Database Analysis

## Project Overview

This section of **FoodSafety Insights – Restaurant Inspection Intelligence** focuses on storing, cleaning, validating, and analysing restaurant inspection data using SQLite and SQL.

The project uses synthetic restaurant inspection data from the fictional city of Riverton.

## Technologies Used

- SQLite
- SQL
- Python
- Pandas
- Jupyter Notebook

## Database Structure

The database contains four relational tables:

| Table           | Description                            |     Records |
| --------------- | -------------------------------------- | ----------: |
| establishments  | Restaurant and establishment details   |       7,600 |
| inspections     | Restaurant inspection records          |      31,984 |
| violations      | Violations recorded during inspections |     100,016 |
| violation_codes | Violation descriptions and categories  |          26 |
| **Total**       |                                        | **139,626** |

### Table Relationships

- Each establishment can have multiple inspections.
- Each inspection can contain multiple violations.
- Each violation is associated with a violation code.

Foreign-key relationships help maintain database consistency.

## Data Cleaning and Validation

The following cleaning operations were performed:

1. Removed 444 duplicate inspection IDs.
2. Removed records containing invalid foreign-key references.
3. Converted invalid score markers (`TBD` and `?`) into NULL.
4. Converted negative inspection scores into NULL.
5. Converted unusually high scores (above 100) into NULL based on the observed dataset distribution.
6. Identified missing and invalid inspection dates.
7. Standardized borough and grade labels within analytical queries.

After cleaning, all four tables passed the foreign-key relationship checks.

### Data Quality Notes

- 753 inspection records have missing or invalid scores.
- Valid inspection scores range from 0 to 76.
- The average valid inspection score is 12.60.
- 15,529 inspection records have missing or invalid dates.
- Monthly trend analysis includes only records with valid dates.

All 31,984 inspection records were retained. Invalid score and date values were handled during analysis rather than deleting the corresponding inspection records.

## SQL Analysis

The following analyses were performed:

1. Total number of establishments.
2. Total number of inspections.
3. Average, minimum, and maximum inspection scores.
4. Borough-wise inspection analysis.
5. Cuisine-wise inspection analysis.
6. Critical violations by category.
7. Most frequently reported violation codes.
8. Establishments ranked by average inspection score.
9. Monthly inspection trends.
10. Inspection grade distribution.

## Key Findings

- Temperature control had the highest number of critical violations.
- Cold food held above safe temperature was the most frequently reported violation code.
- Harbor Heights had the highest average inspection score among the five recognized boroughs.
- Grade A represented approximately 59.60% of inspection records.
- Approximately 48.6% of inspections had missing or invalid dates.

## Important Considerations

- The dataset is synthetic and represents a fictional city.
- Inspection scores should not automatically be interpreted as direct safety ratings.
- The threshold for unusually high scores was selected based on observed data consistency, not an external regulatory standard.
- Grade meanings have not been independently verified.
- Borough and cuisine labels were standardized in analytical queries rather than permanently changed in the database.

## Conclusion

SQLite provided an effective way to organize and analyse restaurant inspection data. SQL queries helped identify inspection patterns, frequent violations, and differences across boroughs and cuisines.

This part demonstrates practical skills in relational database design, data cleaning, SQL querying, data validation, and analytical reporting.
