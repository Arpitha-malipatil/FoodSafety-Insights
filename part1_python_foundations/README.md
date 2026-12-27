Part 1 – Python Foundations & Data Structures

Overview
This part focuses on cleaning and analyzing restaurant inspection data using Python fundamentals and built-in data structures.

Files

- `part1_python_foundations.ipynb` – Main notebook.
- `data/` – Contains the four CSV datasets.
- `requirements.txt` – Required Python library.

Datasets

1. establishments.csv
2. inspections.csv
3. violations.csv
4. violation_codes.csv

Technologies

- Python
- Pandas (only for loading CSV files)
- Python built-in data structures
- Google Colab

Installation
Install the required library:

```bash
pip install -r requirements.txt
```

Execution

1. Open the notebook in Google Colab.
2. Upload the four CSV files when prompted.
3. Run the notebook cells in order.

Data Cleaning

- Standardized borough and cuisine names.
- Cleaned ZIP codes and inspection dates.
- Validated inspection scores and grades.
- Removed duplicate inspections, placeholder records and orphan records.
- Reconciled recorded scores with violation points.

Business Rules

- Grade A: 0–13
- Grade B: 14–27
- Grade C: 28 and above
- High Risk: Score 50 and above.
- Elevated Risk: Score 28–49.
- Low Risk: Grade A with a score below 28.

Data Source
The project uses the synthetic datasets provided for the FoodSafety Insights assignment.

AI Assistance
AI assistance was used for guidance, debugging and documentation during development.
Part 1 demonstrates Python functions, loops, exception handling, scope, sets, dictionaries, tuples and rule-based risk classification.
