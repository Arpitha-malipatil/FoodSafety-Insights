Part 2 – NumPy & Pandas Data Wrangling

Project: FoodSafety Insights

1. Objective

The objective of this part is to clean, transform, validate and analyse restaurant inspection datasets using Pandas and NumPy.

2. Datasets

Four datasets are used:

- establishments.csv
- inspections.csv
- violations.csv
- violation_codes.csv

3. Technologies Used

- Python
- Pandas
- NumPy
- Google Colab

4. Data Cleaning

The following data-quality issues were handled:

- Duplicate inspection records
- Missing boroughs, ZIP codes and cuisines
- Invalid ZIP codes
- Inconsistent borough names
- Multiple inspection date formats
- Invalid placeholder dates
- Missing and inconsistent scores
- Missing inspection grades
- Unknown violation codes
- Orphan inspection and establishment references
- Inconsistent critical violation flags

5. Missing Value Handling

- Missing permit dates were retained.
- Invalid inspection dates were retained as missing values.
- Original reported scores were preserved for auditing.
- Final scores were recalculated using violation points.
- Missing critical flags were retained because their values could not be reliably inferred.
- Invalid and blank ZIP codes were retained as missing values.

6. Duplicate Handling

Duplicate inspection records were identified using `inspection_id`.

A total of 444 duplicate records were removed.

Duplicate checks were also performed on establishment IDs, violation IDs and violation codes.

7. Data Merging

The four datasets were connected using Pandas merge operations.

- Establishments and inspections were merged using `est_id`.
- Violations and violation-code details were merged using `violation_code`.
- Merge validation and unmatched-record checks were performed.
- Long-format violation data was transformed into a wide-format table.

8. Feature Engineering

The following features were created:

- Days since previous visit
- Previous initial inspection score
- Previous poor initial inspection count
- Repeat offender flag
- Establishment size band
- Critical violation ratio
- Risk label
- Closure indicator

**Repeat offender definition:** An establishment is classified as a repeat offender when it has at least two previous poor initial inspections. A poor initial inspection is defined as an initial inspection score of 28 or higher. Only previous inspections are considered to avoid future-data leakage.

9. NumPy and Vectorized Operations

NumPy was used for:

- Score band classification
- Safe division
- Min-max normalization
- Boolean masking
- Vectorized risk classification
- Monthly and quarterly reshaping
- Broadcasting calculations

10. Exploratory Aggregation

Analysis included:

- Monthly average inspection scores by borough
- Quarterly score comparisons
- Borough inspection shares
- Borough, cuisine and establishment-size analysis
- Borough versus establishment-size pivot table
- Borough versus inspection-grade crosstab
- Violation category distribution

Groups with fewer than 20 inspections were flagged for cautious interpretation.

11. How to Run

Install the required libraries.
Open `part2_numpy_pandas.ipynb` in Google Colab or Jupyter Notebook.
Ensure all four CSV files are available in the `data` folder.
Run the notebook cells sequentially.

12. Conclusion

Part 2 successfully demonstrates data cleaning, transformation, merging, feature engineering, NumPy operations and grouped analysis using the synthetic restaurant inspection datasets.
