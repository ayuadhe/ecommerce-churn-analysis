# E-commerce Customer Churn Analysis

<p align="center">
  <img width="1670" height="1080" alt="cover" src="https://github.com/user-attachments/assets/c80d10ba-7898-431f-995c-4a07ca7a9970" />
</p>

## Project Overview
This project examines customer churn on an e-commerce platform offering products across several categories, including mobile phones, fashion, laptops, and groceries. The dataset covers 5,630 customers, of whom 948 (16.8%) have churned.

The data was cleaned and prepared using Python, analyzed using SQL in PostgreSQL, and presented through a three-page Power BI dashboard. The goal is to understand customer churn by identifying the characteristics and behavioral patterns that distinguish churned customers from retained ones, providing insights to support more targeted retention strategies.

<br>

## Project Scope & Objectives
The analysis focuses on three key areas to understand the extent of customer churn, identify customer groups with higher churn rates, and explore behavioral patterns associated with churn.

1. **Churn Overview**: assessing overall churn and retention rates, along with churn distribution across customer tenure groups, to understand how churn varies by length of customer tenure.

2. **Customer Churn Profile**: comparing churn rates across customer segments, including marital status, city tier, gender, and preferred login device, to identify groups with higher churn rates.

3. **Behavioral Insights**: examining complaints, registered devices, preferred payment methods, order categories, and satisfaction scores to explore behavioral and satisfaction patterns associated with customer churn.

<br>

## Executive Summary
The analysis reveals an overall churn rate of 16.8% (948 customers). Early-tenure customers represent a particularly vulnerable segment, with a churn rate of 41.9% among those with 0–3 months of tenure. Customer complaints are also strongly associated with churn, while single customers, those in higher city tiers, and users of COD and e-wallet payments exhibit higher churn rates.

Interestingly, higher customer satisfaction does not necessarily translate into better retention, suggesting that customer satisfaction alone is not a reliable indicator of retention.

These findings point to key areas for improvement, including early customer retention, complaint handling, and targeted retention strategies.

<br>

## Dataset Overview
| Metric | Value |
|---|---|
| Total Customers | 5,630 |
| Total Features | 20 |
| Data Source | [	E-commerce Customer Churn Dataset](https://www.kaggle.com/datasets/ankitverma2010/ecommerce-customer-churn-analysis-and-prediction) |

<br>

## Tools & Methodology
- **Python (Jupyter Notebook)**: Data exploration & cleaning
- **PostgreSQL**: Data exploration, querying, and business insights
- **Power BI**: Interactive dashboard development and data visualization

<br>

## Data Visualization & Insights
A. **Churn Overview**
<p align="center">
  <img width="1894" height="1260" alt="image" src="https://github.com/user-attachments/assets/95ea2345-a7a3-4a9e-9d4b-fa9b6ebd861b" />
</p>

- Overall churn rate stands at 16.8%, with 948 out of 5,630 customers churned, while the remaining 4,682 (83.2%) were retained.
- Early-tenure customers are more vulnerable to churn, with the rate reaching 41.9% among customers with 0–3 months of tenure. It drops to 9.2% for 4–12 months, 6.5% for 13–24 months, and 0% for 25+ months.
- Complaints are strongly associated with churn. Customers with complaints have nearly 3x the churn rate of those without complaints (31.7% vs. 10.9%).
- Higher satisfaction does not necessarily indicate retention. Churned customers report a slightly higher average CSAT score than retained customers (3.39 vs. 3.00).

<br>

B. **Customer Churn Profile**
<p align="center">
  <img width="1890" height="1262" alt="image" src="https://github.com/user-attachments/assets/8c06b900-462e-4a9f-89fc-176838d6ef8c" />
</p>

- Single customers are more vulnerable to churn, with a rate of 26.7%, approximately 2.3x that of married customers (11.5%), while divorced customers fall in between at 14.6%.
- Customers in higher city tiers tend to have higher churn rates. The rate rises from 14.5% in Tier 1 to 21.4% in Tier 3.
- Customers who primarily use computers are more likely to churn than mobile phone users, with rates of 19.8% and 15.6%, respectively.
- Churn rates are relatively similar across genders, although male customers show a slightly higher rate (17.7%) than female customers (15.5%)

<br>

C. **Behavioral Insights**
<p align="center">
  <img width="1894" height="1260" alt="image" src="https://github.com/user-attachments/assets/78dc6b4c-5488-4cbc-8cae-c98ad4666580" />
</p>

 - Complaining customers have 2.2–3.7x higher churn across tenure groups. with the largest gap among newer customers (66.1% vs. 29.7%).
 - Churn declines as tenure increases, with no churn is observed among customers with 25+ months of tenure.
 - Churn tends to rise with the number of registered devices, peaking at 34.6% among customers with 6 devices.
 - COD users record the highest churn (24.9%), followed by e-wallet users (22.8%), while some other cashless payment methods show lower churn rates.
 - Mobile-related categories stand out, with Mobile Phone (27.5%) and Mobile (27.2%) recording the highest churn rates, while Grocery records the lowest (4.9%).
 - Interestingly, higher satisfaction scores do not necessarily correspond to lower churn, as customers with a CSAT score of 5 have the highest churn (23.8%).

<br>

## Key Findings
- **Early-stage churn is a major concern**. Customers with 0–3 months of tenure have a 41.9% churn rate.
- **Customer complaints are strongly associated with churn**. Customers who submit complaints have nearly 3x the overall churn rate of those who do not (31.7% vs. 10.9%). Among customers with 0–3 months of tenure, the gap is even wider (66.1% vs. 29.7%).
- **Higher satisfaction does not necessarily translate into retention**. Churned customers have a higher average CSAT score than retained customers (3.39 vs. 3.00), while customers with a score of 5 record the highest churn rate (23.8%).
- **Mobile-related order categories have notably high churn**. Mobile Phone records a 27.5% churn rate, closely followed by Mobile at 27.2%.
- **Churn varies across payment methods**. COD and e-wallet users record the highest churn rates at 24.9% and 22.8%, while credit card users show the lowest rate at 14.2%.  

<br>

## Business Recommendations
1. **Strengthen Early Customer Retention** <br>
Implement targeted onboarding, introductory offers, and early engagement programs to retain customers during their first three months.

2. **Improve Complaint Handling** <br>
Enhance complaint resolution speed, provide proactive follow-ups, and monitor dissatisfied customers to prevent potential churn.

3. **Evaluate Customer Satisfaction Metrics** <br>
Investigate why customers with high CSAT scores still churn, particularly those with a CSAT score of 5. Examine other factors beyond satisfaction, such as pricing, product availability, delivery experience, and competitor alternatives.

4. **Review Mobile Product Experience** <br>
Evaluate product quality, customer experience, and potential pain points in the Mobile Phone and Mobile categories.   

5. **Optimize Payment Experience** <br>
Analyze potential payment-related issues associated with COD and e-wallet preferences to identify opportunities to make these payment options more convenient and reliable.

<br>

## Limitation
This project is limited to descriptive analysis, identifying associations rather than causal relationships. As the dataset contains no date field, the analysis focuses on customer-level churn patterns rather than trends over time. Predictive churn modeling is also beyond the scope of this project.

<br>

### Feedback
If you have any feedback, please reach out at [ayuadhe.connect@gmail.com](mailto:ayuadhe.connect@gmail.com).
