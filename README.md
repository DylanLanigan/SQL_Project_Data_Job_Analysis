# 📌 Introduction

This project uses SQL and PostgreSQL to explore the UK data job market, with a particular focus on Data Engineer roles.

The objective is to analyse job postings, identify the highest-paying opportunities, investigate the most in-demand technical skills, and discover which skills offer the strongest combination of demand and earning potential.

Using SQL, I transformed job-market data into insights that can help aspiring and experienced data professionals make more informed career and learning decisions.

**SQL Queries:** [project_sql folder](/project_sql/)
# 🎯 Background & Objectives

The demand for data professionals continues to evolve, making it important to understand which technical skills employers value and how these skills relate to salary potential.

This project aims to answer five key questions:

1.What are the highest-paying Data Engineer jobs in the UK?

 2.What skills are required for the highest-paying Data Engineer positions?

 3.Which skills are most in demand among UK Data Engineer job postings?

 4.Which technical skills are associated with the highest average salaries?

 5.Which skills offer the best combination of demand and salary potential?

# 🛠️ Tools & Technologies

- **PostgreSQL**: Relational database management and SQL analysis.
- **SQL**: Data querying, filtering, aggregation and analysis.
- **Visual Studio Code**: Writing and managing SQL scripts.
- **pgAdmin**: Database management and interaction with PostgreSQL.
- **Git & GitHub**: Version control and project documentation.

# 📈 The Analysis

### 1. Top 10 Highest-Paying Data Engineer Jobs in the UK

The results reveal a significant salary range among the highest-paying Data Engineer positions, with reported annual salaries ranging from 175,000 to 900,000.

The highest-paying role is an AI Data Engineer position at Convatec, with a reported salary of 900,000. This is substantially higher than the second-highest position, AI Data Engineering Lead at Moonvalley, at 350,000.

| Job Title | Company | Average Yearly Salary |
|---|---|---:|
| AI Data Engineer | Convatec | 900,000 |
| AI Data Engineering Lead | Moonvalley | 350,000 |
| Data Engineer (Recruiting Analytics) | Anthropic | 332,500 |
| Data Engineer - Abu Dhabi Hedge Fund | Saragossa | 300,000 |
| Distinguished Engineer, Data Architect | ZipRecruiter | 283,500 |
| Data Platform Engineer (Azure) | Trust in SODA | 250,000 |
| Head of Data Engineering | Etsy | 249,000 |
| Principal Data Engineer | KDR Talent Solutions | 185,000 |
| Data Warehouse Engineer | Zapier | 176,500 |
| Data Infrastructure Engineer (Hadoop) | Magnite | 175,000 |

A clear pattern is that several of the highest-paying positions involve seniority, leadership, or specialist expertise. Roles such as Distinguished Engineer, Head of Data Engineering, and Principal Data Engineer suggest that career progression and broader technical responsibility can be associated with higher compensation.

AI and data infrastructure also feature prominently in the results, suggesting that specialist experience in these areas may be valuable.

**Key insight:** The highest-paying opportunities combine advanced technical responsibilities with specialist knowledge or leadership. However, the 900,000 Convatec salary is an extreme outlier and should be verified before being treated as representative of the market.

### 2. Skills Required for the Top-Paying Data Engineer Jobs

The skills associated with the highest-paying jobs show that employers are looking for a combination of programming, cloud infrastructure, database management, and distributed data processing.

Python and SQL appear repeatedly across the results. They are particularly prominent in roles at Convatec, ZipRecruiter, Trust in SODA, and KDR Talent Solutions.

| Skill Category | Examples from the Results |
|---|---|
| Programming | Python, SQL, Scala, Go |
| Cloud platforms | Azure, AWS |
| Data processing | Spark, Kafka |
| Databases | MongoDB, DynamoDB, Cassandra, PostgreSQL |
| Infrastructure and DevOps | Docker, Kubernetes, Terraform, Git |
| Workflow orchestration | Airflow |
| Business intelligence | Power BI |

The results suggest that Python and SQL provide a strong technical foundation, while cloud and infrastructure technologies help distinguish more specialised engineering roles.

Spark and Kafka also appear in multiple high-paying positions, highlighting the importance of processing large datasets and managing data streams.

Another notable pattern is the combination of technologies within individual roles. For example, the Trust in SODA position includes SQL, Python, Azure, Databricks, Spark, Kafka, and Terraform. This demonstrates how modern Data Engineering roles can require knowledge across several areas of the data ecosystem.

**Key insight:** High-paying Data Engineer positions often require a broad technical skill set. Combining programming fundamentals with cloud platforms, data processing, and infrastructure tools appears particularly valuable.

### 3. Most In-Demand Skills for Data Engineers in the UK

SQL and Python are the two most frequently requested skills by a considerable margin. SQL appears in 20,033 job postings, while Python appears in 19,074.

| Skill | Demand Count |
|---|---:|
| SQL | 20,033 |
| Python | 19,074 |
| Azure | 14,056 |
| AWS | 10,765 |
| Databricks | 6,548 |

<escape>**</escape>SQL and Python together dominate the demand results.** This reinforces their importance as foundational skills for Data Engineers. SQL is central to querying and managing data, while Python supports automation, data transformation, and pipeline development.

Cloud technologies are also strongly represented. Azure ranks third with 14,056 mentions, followed by AWS with 10,765. This indicates substantial employer demand for engineers who can work with cloud-based data infrastructure.

Databricks completes the top five, demonstrating the relevance of platforms designed for large-scale data processing and analytics.

**Key insight:** SQL and Python are the strongest starting points for someone pursuing Data Engineering. Cloud technologies, particularly Azure and AWS, are also important skills to develop.

### 4. Highest-Paying Skills for Data Engineers in the UK

The salary analysis identifies Terraform, Docker, and Git as the three highest-paying skills by average annual salary.

| Skill | Average Yearly Salary |
|---|---:|
| Terraform | 223,276 |
| Docker | 222,200 |
| Git | 212,616 |
| Power BI | 202,611 |
| CentOS | 175,000 |
| Red Hat | 175,000 |
| MySQL | 166,068 |
| MATLAB | 162,500 |
| Keras | 162,500 |
| SAS | 162,500 |

Infrastructure and DevOps technologies dominate the top of the results. Terraform supports infrastructure automation, Docker supports containerisation, and Git enables version control and collaborative development.

Power BI also ranks highly, suggesting that business intelligence and reporting capabilities can be valuable within Data Engineering roles.

Other notable technologies include MySQL, DynamoDB, BigQuery, Azure, and Airflow. These represent database management, cloud data platforms, and workflow orchestration.

However, average salary alone does not establish that a particular skill causes higher pay. Some skills may appear in fewer job postings or be associated with more senior positions, which can influence their averages.

**Key insight:** Infrastructure automation, containerisation, and version control are associated with particularly high average salaries in this dataset. Terraform and Docker stand out, although their results should be considered alongside their demand counts.

### 5. Most Optimal Skills for Data Engineers in the UK

This analysis combines demand and average salary to identify skills that offer a useful balance between employer demand and earning potential.

| Skill | Demand Count | Average Yearly Salary |
|---|---:|---:|
| Terraform | 11 | 223,276 |
| Airflow | 11 | 145,810 |
| Azure | 34 | 145,237 |
| Python | 67 | 141,311 |
| Spark | 30 | 138,844 |
| Kafka | 17 | 137,750 |
| SQL | 63 | 135,215 |
| Tableau | 11 | 134,375 |
| Snowflake | 17 | 132,302 |
| NoSQL | 12 | 127,520 |
| Databricks | 16 | 123,161 |
| AWS | 47 | 121,302 |
| Scala | 12 | 119,239 |
| Java | 18 | 117,433 |
| GCP | 13 | 115,756 |
| Redshift | 18 | 113,997 |

Terraform ranks first, with an average salary of 223,276 across 11 job postings. Although its demand is relatively low compared with Python and SQL, its average salary is considerably higher.

Airflow also stands out, with an average salary of 145,810 across 11 postings. This highlights the potential value of workflow orchestration skills.

Python and SQL provide a different advantage. Python appears in 67 postings, the highest demand count in this result set, with an average salary of 141,311. SQL appears in 63 postings, with an average salary of 135,215. Both combine strong demand with competitive salaries.

Azure is another notable skill, appearing in 34 postings with an average salary of 145,237. Spark and Kafka also perform well, suggesting that distributed data processing and streaming technologies are valuable additions to a Data Engineer's skill set.

AWS has a demand count of 47, but its average salary is 121,302. This demonstrates that the most frequently requested skills do not necessarily have the highest average salaries.

**Key insight:** Terraform and Airflow stand out for salary, while Python, SQL, and Azure offer a stronger combination of demand and competitive pay. Developing both foundational and specialist skills may therefore provide the best balance.

### Overall Findings

Across all five queries, several consistent patterns emerge.

1. **SQL and Python are essential.** They are the most demanded skills and appear repeatedly in high-paying job postings. They provide the foundation for querying, processing, and managing data.

2. **Cloud platforms are important.** Azure and AWS feature prominently in the demand analysis, while Databricks, Snowflake, BigQuery, and Redshift highlight the relevance of modern cloud data platforms.

3. **Infrastructure skills are associated with higher salaries.** Terraform, Docker, and Git occupy the top three positions in the highest-paying skills analysis. This suggests that infrastructure automation and deployment knowledge can be valuable.

4. **Data processing and orchestration are valuable specialisms.** Spark, Kafka, and Airflow appear across the high-paying and optimal skills results, demonstrating the importance of scalable data processing and pipeline management.

5. **Demand and salary are different measures of value.** SQL and Python are widely requested, while Terraform has a much higher average salary but appears in fewer postings. The most useful skill to learn therefore depends on whether the priority is employability, specialisation, or earning potential.

Overall, the results suggest that a strong Data Engineering skill set should begin with SQL and Python, develop into cloud platforms such as Azure or AWS, and expand into specialist technologies such as Spark, Kafka, Airflow, and Terraform.

# 💡 What I Learned

Throughout this project, I strengthened my practical SQL and database management skills.

Technical Skills Developed:

- Database creation and relational database design.

- Creating tables with primary and foreign key constraints.

- Implementing composite primary keys.

- Creating indexes to improve query performance.

- Importing CSV data into PostgreSQL.

- Writing complex SQL queries using multiple table joins.

- Using Common Table Expressions (CTEs).

- Applying aggregate functions such as COUNT() and AVG().

- Filtering and grouping data using WHERE, GROUP BY and HAVING.

- Sorting and ranking results using ORDER BY.

- Using subqueries and nested query logic.

- Writing more efficient and readable SQL queries.

Analytical Skills Developed:

- Translating business questions into SQL queries.

- Identifying trends in job-market data.

- Comparing salary information across technical skills.

- Understanding the relationship between skill demand and salary potential.

- Extracting actionable insights from structured datasets.

# 🏁 Conclusion

This project demonstrates how SQL can be used to explore real-world job-market data and extract meaningful insights.

By analysing UK Data Engineer job postings, I investigated salary opportunities, employer skill requirements and the relationship between technical skills and earning potential.

One of the key findings was the importance of developing a broad technical skill set. Python and SQL remain important foundations, while technologies such as Terraform, Docker, Spark, Kafka and cloud platforms also feature in the analysis.

Ultimately, this project helped me develop my PostgreSQL and SQL skills while gaining a better understanding of the technical capabilities valued in the Data Engineering job market.