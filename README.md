# FoodSafety-Insights

### Restaurant Inspection Intelligence

A data analytics project focused on exploring restaurant inspection records, identifying violation patterns, analysing inspection scores, and extracting meaningful insights using Python, NumPy, Pandas, Data Visualization, and SQL.

---

## Project Overview

**FoodSafety-Insights** is a four-part data analytics project that demonstrates the complete journey from Python programming fundamentals to relational database analysis.

The project uses synthetic restaurant inspection data from a fictional city called Riverton to explore restaurant inspection patterns, violation trends, data quality, and geographical differences.

### Project Objectives

- Analyse restaurant inspection records.
- Clean and preprocess raw datasets.
- Perform exploratory data analysis (EDA).
- Create meaningful data visualizations.
- Design and query relational databases.
- Identify frequently reported violations.
- Extract insights to support data-driven understanding.

---

## Technologies Used

| Technology       | Purpose                                |
| ---------------- | -------------------------------------- |
| Python           | Programming and data processing        |
| NumPy            | Numerical operations                   |
| Pandas           | Data cleaning and manipulation         |
| Matplotlib       | Data visualization                     |
| Seaborn          | Statistical visualization              |
| SQL              | Database querying and analysis         |
| SQLite           | Relational database management         |
| Jupyter Notebook | Interactive analysis                   |
| Git & GitHub     | Version control and project management |

---

## Project Modules

### Part 1 – Python Foundations

**Folder:** `part1_python_foundations/`

Covers Python programming fundamentals through practical exercises and data-related programming tasks.

Topics:

- Python variables and data types
- Conditional statements
- Loops
- Functions
- Lists, tuples, sets, and dictionaries
- Basic problem-solving

### Part 2 – NumPy & Pandas

**Folder:** `part2_numpy_pandas/`

Focuses on numerical computing and structured data manipulation.

Topics:

- NumPy arrays and operations
- Pandas Series and DataFrames
- Dataset loading
- Data inspection
- Data cleaning
- Handling missing values
- Data transformation and aggregation

### Part 3 – Data Visualization & Exploratory Data Analysis

**Folder:** `part3_visualization_eda/`

Explores inspection datasets through statistical analysis and visual storytelling.

Topics:

- Exploratory Data Analysis
- Descriptive statistics
- Borough-wise comparisons
- Cuisine-wise analysis
- Inspection score distributions
- Violation patterns
- Correlation analysis
- Data visualization using Matplotlib and Seaborn

### Part 4 – SQL Database Analysis

**Folder:** `part4_sql/`

Uses SQLite to organize, clean, validate, and analyse restaurant inspection records.

Topics:

- Relational database design
- Table creation and relationships
- Primary and foreign keys
- Data import and cleaning
- SQL filtering and aggregation
- JOIN operations
- GROUP BY and HAVING
- Subqueries
- Violation analysis
- Monthly inspection trends
- Database integrity validation

---

## Part 4 – Database Overview

The SQLite database contains four relational tables.

| Database Table  |     Records |
| --------------- | ----------: |
| Establishments  |       7,600 |
| Inspections     |      31,984 |
| Violations      |     100,016 |
| Violation Codes |          26 |
| **Total**       | **139,626** |

### Key SQL Findings

- Temperature control recorded the highest number of critical violations.
- Cold food held above safe temperature was the most frequently reported violation code.
- Harbor Heights had the highest average inspection score among the five recognized boroughs.
- Grade A represented approximately 59.60% of inspection records.
- Approximately 48.6% of inspection records had missing or invalid dates.

_Note: Inspection scores are not automatically equivalent to direct safety ratings. The dataset is synthetic, and its limitations are documented in Part 4._

---

## Repository Structure

```text
FoodSafety-Insights/
│
├── README.md
├── .gitignore
│
├── part1_python_foundations/
│
├── part2_numpy_pandas/
│
├── part3_visualization_eda/
│
└── part4_sql/
    │
    ├── data/
    │   ├── establishments.csv
    │   ├── inspections.csv
    │   ├── violations.csv
    │   └── violation_codes.csv
    │
    ├── part4_sql.ipynb
    ├── queries.sql
    ├── schema.sql
    ├── README.md
    └── requirements.txt
```

---

## Installation and Execution

### 1. Clone the Repository

```bash
git clone https://github.com/Arpitha-malipatil/FoodSafety-Insights.git
```

### 2. Navigate to the Project

```bash
cd FoodSafety-Insights
```

### 3. Create a Virtual Environment

```bash
python -m venv venv
```

Activate it on Windows:

```bash
venv\Scripts\activate
```

### 4. Install Dependencies

Install the requirements for the module you want to explore.

For example, Part 4:

```bash
pip install -r part4_sql/requirements.txt
```

### 5. Open Jupyter Notebook

```bash
jupyter notebook
```

Navigate to the relevant module folder and open its notebook.

For Part 4, execute the notebook cells in order to create and populate the SQLite database before running the SQL analysis.

---

## Skills Demonstrated

- Python Programming
- Numerical Computing
- Data Cleaning and Preprocessing
- Data Manipulation
- Exploratory Data Analysis
- Statistical Analysis
- Data Visualization
- SQL Database Design
- Relational Database Management
- Data Validation
- Git and GitHub

---

## Dataset Disclaimer

This project uses synthetic data created for educational and analytical purposes.

The fictional city of Riverton and its restaurant inspection records do not represent actual establishments or official government inspection results.

The findings should be interpreted within the limitations of the generated dataset.
