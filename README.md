# Exam Score Factors Analysis
I used SQL to clean and analyze data on the dataset of 6607 students then graphed the results in Excel.

**Tools:** Python(pandas) to load the data, SQLite and SQL for data cleaning and analysis and Excel for charts

**Data:** Student Performance Factors on Kaggle (synthetic data, not collected from real schools or students) - https://www.kaggle.com/datasets/lainguyn123/student-performance-factors 

## Data Cleaning
- Started with 6607 student records
- Checked all columns needed for analysis(exam scores, hours studied, attendance and motivation) for blanks/null records
- Other columns had blanks/null records but I left them as they did not affect my analysis
- Found 1 impossible exam score which was 101/100 and removed it leaving 6606 records

## Results
**1. The average exam scores rise as attendance scores rise
![Attendance chart](attendance_chart.png)

**2. The average exam scores rise steadily as a study hours rise with some outliars
![Study hours chart](study_hour_chart.png)

**3. The average exam scores was not affected much by motivation levels
![Motivation chart](motivation_chart.png)

## File Descriptions
- queires.sql - all SQL code used for cleaning and analysis
- load.py - loads he CSV file into SQLite using Python(pandas)
