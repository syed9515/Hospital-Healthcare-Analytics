
# 🏥 Hospital & Healthcare Analytics

## 📌 Project Overview

An end-to-end Healthcare Data Analytics project analyzing 20,000 patient records from 2018 to 2025 using Excel, MySQL, Python and Power BI.

This project focuses on patient demographics, disease patterns, treatment expenditure, clinical outcomes and hospital performance to generate meaningful insights and support data-driven decision-making.

## 🎯 Business Problem

Healthcare organizations need to understand patient trends, treatment costs, clinical outcomes and resource utilization to improve operational planning.

This project aims to transform healthcare data into actionable insights through data cleaning, exploratory data analysis, SQL analysis and interactive dashboards.

## 🎯 Project Objectives

- Analyze patient demographics and disease distribution.
- Identify frequently recorded diseases.
- Evaluate treatment costs across severity levels.
- Analyze recovery and mortality rates.
- Compare performance indicators across hospital types.
- Understand hospitalization and recovery duration.
- Identify patient follow-up requirements.
- Provide data-driven business recommendations.

## 📊 Dataset Overview

| Attribute | Details |
|---|---|
| Total Records | 20,000 |
| Total Columns | 32 |
| Time Period | 2018–2025 |
| Domain | Healthcare |
| File Format | CSV |
| Geographic Coverage | India |
| Disease Categories | 7 |

### Key Dataset Attributes

- Patient ID, Age, Age Group and Gender
- State, City, Region and Residential Area
- Disease Name, Disease Category and Severity
- Diagnosis Date, Year, Month and Season
- Symptoms and Comorbidities
- Smoking Status, Alcohol Use and BMI
- Income Level and Insurance Status
- Hospital Type and Treatment Type
- Treatment Cost and Hospitalization Days
- Patient Outcome and Death Flag
- Recovery Days and Follow-up Requirements

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning and preprocessing |
| MySQL | Database management and SQL analysis |
| Python | Exploratory data analysis |
| Pandas | Data manipulation |
| NumPy | Numerical analysis |
| Matplotlib | Data visualization |
| Power BI | Interactive dashboard development |
| Power Query | Data transformation |
| DAX | KPI calculations and measures |
| Git & GitHub | Version control and documentation |

## 🔄 Project Workflow

Raw Healthcare Dataset
→ Data Cleaning using Excel
→ Database Creation using MySQL
→ SQL Business Analysis
→ Exploratory Data Analysis using Python
→ Data Transformation using Power Query
→ DAX Measures and KPI Development
→ Interactive Power BI Dashboards
→ Business Insights and Recommendations

## 🧹 Data Cleaning & Preprocessing

Microsoft Excel was used to prepare the dataset for analysis.

The data preparation workflow focused on:

- Checking missing values.
- Identifying duplicate records.
- Validating data types.
- Standardizing categorical values.
- Validating date fields.
- Checking numerical values.
- Ensuring consistency across columns.
- Preparing the cleaned dataset for SQL, Python and Power BI.

## 🗄️ SQL Analysis

MySQL was used to analyze the cleaned healthcare dataset and answer business questions.

### Database Details

- Database: hospital_analytics
- Table: hospital_patients

### Analysis Areas

- Total patient count
- Gender and age distribution
- Disease category analysis
- Most frequently recorded diseases
- Regional patient distribution
- Mortality and recovery rates
- Hospital performance
- Treatment cost analysis
- Average hospitalization duration
- Patient follow-up requirements

SQL techniques include aggregations, filtering, grouping, sorting and conditional calculations.

## 🐍 Python Exploratory Data Analysis

Python was used to explore the dataset and identify patterns across healthcare attributes.

### Analysis Areas

- Dataset structure and summary statistics
- Missing value and duplicate checks
- Patient demographic analysis
- Disease distribution
- Treatment cost analysis
- Clinical outcome analysis
- Hospitalization and recovery patterns
- Data visualization

### Python Libraries

- Pandas
- NumPy
- Matplotlib

## 📈 Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Patients | 20,000 |
| Total Deaths | 1,822 |
| Mortality Rate | 9.11% |
| Recovery Rate | 42.20% |
| Follow-up Rate | 69.53% |
| Average Treatment Cost | ₹1,07,940.54 |
| Total Treatment Cost | ₹215.88 Crore |
| Average Hospital Stay | 9.77 Days |
| Average Recovery Time | 33.21 Days |

## 📊 Power BI Dashboard

The interactive Power BI report consists of three analytical dashboard pages.

### Page 1 — Executive Overview

Provides a high-level summary of healthcare performance and patient outcomes.

Key features:

- Total patients
- Total deaths
- Mortality rate
- Average treatment cost
- Average hospital stay
- Average recovery time
- Monthly patient trends
- Patient outcome distribution
- Disease severity distribution
- Interactive slicers

<img width="731" height="413" alt="01_Executive_Overview" src="https://github.com/user-attachments/assets/975efc84-af46-43bf-ac22-b7fccbfefe30" />


### Page 2 — Patient Demographics & Disease Analysis

Focuses on understanding patient characteristics and disease distribution.

Key features:

- Male and female patient counts
- Average patient age
- Total disease categories
- Patients by age group
- Gender distribution
- Top 10 most common diseases
- Disease category distribution
- Regional patient distribution
- Residential area distribution

<img width="655" height="406" alt="02_Patient_Demographics" src="https://github.com/user-attachments/assets/b5fecf73-dd8c-4f6b-a1a3-379852acf2f4" />


### Page 3 — Hospital Performance & Treatment Analysis

Focuses on treatment expenditure, clinical outcomes and operational indicators.

Key features:

- Total treatment cost
- Recovery rate
- Mortality rate
- Follow-up rate
- Patients by hospital type
- Average treatment cost by treatment type
- Mortality rate by hospital type
- Patient outcomes by hospital type
- Average treatment cost by severity
- Average hospital stay by hospital type

<img width="659" height="405" alt="03_Hospital_Performance" src="https://github.com/user-attachments/assets/47bbeed6-c2fe-49fa-8af9-e8223f5107dc" />


## 💡 Key Business Insights

### 1. Patient Demographics

- The dataset contains 20,000 patient records.
- Male and female patients are almost equally represented.
- The average patient age is approximately 44 years.

### 2. Disease Distribution

- Non-communicable diseases represent the largest disease category, accounting for 24.85% of patient records.
- Vector-borne diseases account for 18.97% of patient records.
- Leptospirosis is the most frequently recorded individual disease, with 664 patients.

### 3. Regional Analysis

- The North region has the highest patient representation, accounting for 28.64% of the dataset.
- The South region accounts for 21.52% of patient records.

### 4. Hospital Performance

- Government hospitals account for approximately 35.42% of patient records.
- Government and private hospitals together account for 70.23% of patient records.
- AIIMS / Apex Institutions have the highest observed mortality rate at 10.15%.

### 5. Treatment Cost Analysis

- Total recorded treatment expenditure is approximately ₹215.88 crore.
- ICU and ventilator treatment has the highest average treatment cost.
- Critical cases have approximately 31 times the average treatment cost of mild cases.

### 6. Clinical Outcomes

- The overall mortality rate is 9.11%.
- The overall recovery rate is 42.20%.
- Approximately 69.53% of patients require follow-up care.

### 7. Operational Efficiency

- The average hospital stay is 9.77 days.
- AIIMS / Apex Institutions have the longest average hospital stay at 10.60 days.
- The average recorded recovery duration is 33.21 days.

## 🚀 Business Recommendations

| Business Area | Recommendation |
|---|---|
| Disease Prevention | Evaluate preventive screening and awareness programs for non-communicable diseases. |
| Vector-Borne Diseases | Investigate seasonal disease patterns to support targeted prevention. |
| Cost Management | Prioritize expenditure analysis for critical care and ICU treatments. |
| Patient Monitoring | Strengthen patient follow-up and appointment tracking systems. |
| Resource Allocation | Evaluate staffing and capacity requirements in high-volume hospitals. |
| Clinical Outcomes | Investigate mortality patterns while accounting for patient severity and risk factors. |
| Operational Efficiency | Analyze prolonged hospital stays and potential discharge delays. |
| Regional Planning | Combine regional patient volumes with population and healthcare capacity data. |

## 📁 Repository Structure

Hospital-Healthcare-Analytics/
│
├── Dataset/
│   └── Hospital_Final_Cleaned.csv
│
├── Excel/
│   └── Hospital_Data_Cleaning.xlsx
│
├── SQL/
│
│   └── Hospital_SQL_Analysis.sql
│
├── Python/
│   └── Hospital_EDA.ipynb
│
├── Power BI/
│   └── Hospital-Healthcare-Analytics.pbix
│
├── Dashboard Preview/
│   ├── 01_Executive_Overview.png
│   ├── 02_Patient_Demographics.png
│   └── 03_Hospital_Performance.png
│
└── README.md

## ▶️ How to Explore This Project

1. Download or clone this repository.
2. Explore the cleaned dataset in the Dataset folder.
3. Review the Excel data cleaning workbook.
4. Create the MySQL database and import the cleaned dataset.
5. Execute the SQL analysis scripts.
6. Open the Python notebook and install the required libraries.
7. Open the PBIX file using Power BI Desktop.
8. Update local data source paths if required.
9. Explore the dashboards using interactive slicers.

## ⚠️ Limitations

- The findings describe the records included in the project dataset.
- Patient counts should not be interpreted as population-level disease prevalence.
- Mortality rates and hospitalization duration are not risk-adjusted.
- Hospital comparisons require consideration of patient severity, comorbidities and referral patterns.
- Observed relationships do not establish causation.
- This project is intended for analytical and educational purposes, not clinical decision-making.

## 📚 Skills Demonstrated

- Data Cleaning
- Data Preprocessing
- SQL Analysis
- Exploratory Data Analysis
- Healthcare Analytics
- Data Visualization
- Power Query
- DAX
- KPI Development
- Dashboard Design
- Business Intelligence
- Business Insight Generation
- Analytical Problem Solving
- GitHub Documentation

## 📝 Conclusion

The Hospital & Healthcare Analytics project demonstrates a complete data analytics workflow, transforming healthcare records into meaningful business insights using Excel, MySQL, Python and Power BI.

The analysis highlights disease patterns, treatment expenditure, clinical outcomes, patient follow-up requirements and hospital operational indicators.

The interactive dashboards provide a structured approach to exploring healthcare data and identifying opportunities for further investigation and operational improvement.

## 👨‍💻 Author

**Shaik Syed Firdose**

Aspiring Data Analyst | Healthcare Operations Professional

**Skills:** Excel | SQL | MySQL | Python | Pandas | NumPy | Power BI | DAX | Power Query | Tableau | Git

- [LinkedIn](https://www.linkedin.com/in/shaik-syed-firdose/)
- [GitHub](https://github.com/syed9515)

---

⭐ If you find this project useful, consider giving this repository a star.
