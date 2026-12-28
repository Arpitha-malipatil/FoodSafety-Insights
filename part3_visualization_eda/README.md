Part 3 – Visualization, EDA & Business Thinking

Project: FoodSafety Insights

Objective
To analyse restaurant inspection data using exploratory data analysis, statistical summaries and visualizations, and identify useful business insights.

Tools and Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Google Colab

Datasets

- establishments.csv
- inspections.csv
- violations.csv
- violation_codes.csv

Analysis Performed

1. Data cleaning and preprocessing.
2. Missing-value analysis and descriptive statistics.
3. Skewness and outlier analysis using the IQR method.
4. Inspection score distribution.
5. Monthly inspection trends and seasonality.
6. Borough and cuisine comparison.
7. Critical and non-critical violation analysis.
8. Business-size comparison.
9. Previous versus current inspection score analysis.
10. Cuisine funnel plot.
11. Correlation analysis.
12. Inspection pipeline funnel.
13. Fairness and small-sample analysis.
14. Historical back-testing and business recommendations.

Important Findings

- Overall mean initial inspection score: 13.46.
- Independent establishments had a mean score of 14.05.
- July mean inspection score: approximately 15.26.
- Temperature control was the most frequently recorded critical violation category.
- Previous and current inspection scores had a correlation of approximately 0.302.
- Establishment history was the strongest back-testing ranking method.

Inspection Pipeline

| Stage                                 |  Count |
| ------------------------------------- | -----: |
| Eligible initial inspections          | 22,862 |
| Poor initial inspections (score >=14) |  8,997 |
| Re-inspected within 60 days           |    255 |
| Re-inspection achieved A score        |    153 |

Back-testing Results

| Ranking Method        | Poor Visits Captured (%) | C-Level Visits Captured (%) |
| --------------------- | -----------------------: | --------------------------: |
| Establishment history |                    29.33 |                       39.00 |
| Cuisine average       |                    24.19 |                       30.17 |
| Business size         |                    21.23 |                       20.67 |
| Random baseline       |                    19.32 |                       19.33 |

Business Recommendations

- Prioritise establishments with repeated poor inspection histories.
- Pay attention to seasonal inspection patterns.
- Focus on temperature control, cross-contamination and personal hygiene.
- Avoid publishing rankings based on very small samples.
- Maintain regular inspections across all business categories.

Limitations

The project uses synthetic inspection data. The results demonstrate analytical methods and should not be interpreted as actual public-health findings or causal relationships.

How to Run

1. Install Python 3.
2. Install required libraries:

```bash
pip install pandas numpy matplotlib seaborn
```

3. Open `part3_visualization_eda.ipynb` in Google Colab or Jupyter Notebook.
4. Ensure the four CSV files are available in the `data` folder.
5. Run the notebook cells in sequence.

Conclusion

This analysis demonstrates how Python-based data analysis and visualization can help identify inspection patterns, compare business categories and support data-driven inspection prioritisation.

## Project Status

Part 3 analysis, visualizations, datasets, and documentation are complete.
