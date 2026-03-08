# funnel_analysis
Project Overview
This end-to-end analytics project which analyses a multi-platform digital marketing dataset across the full customer acquisition funnel from Awareness → Consideration → Conversion. The goal was to identify where budget is performing, where it is being wasted, and what drives the highest return on ad spend.
Business Questions Answered:
•	Which funnel stage delivers the best ROI?
•	Which platforms and placements have the highest CTR and CVR?
•	Are there high-spend campaigns generating zero conversions?
•	How does performance vary across countries and market tiers?
•	What does the full-funnel drop-off look like end-to-end?

Project Structure
marketing-funnel-analysis csv file 
Funnel_analysisSQL.sql  - All SQL queries (metrics, funnel analysis, diagnostics)
FUNNELANALYSISPOWERBI1.pbix - Interactive Power BI dashboard
README.md - Project documentation

Tools & Technologies
Tool	Purpose
MySQL-Data querying, metric computation, funnel analysis
Power BI-Interactive dashboard and data visualisation
DAX- Calculated measures inside Power BI

Dataset
The analysis is sourced from KAGGLE (30K rows) containing digital marketing data in Middle Eastern Countries from Awareness to Conversion stage along with the channel used and campaigns.


SQL Analysis 
1. Core KPI Metrics Per Funnel Stage
Computed across all three funnel stages:
•	CPM — Cost per 1,000 impressions
•	CPC — Cost per click
•	CVR — Click-to-conversion rate
•	ROAS — Return on ad spend
•	CTR — Click-through rate
•	VTR — Video view-through rate
•	Reach per Dollar — Reach efficiency metric
2. Funnel Stage Analysis
•	Spend distribution and share across funnel stages
•	Stage-level CTR vs CVR comparison
•	Full funnel drop-off analysis (Awareness impressions → Consideration clicks → Conversion)
3. Platform & Placement Breakdown
•	Performance by platform and funnel stage
•	CTR by platform 
•	ROAS comparison across platforms
4. Geographic Analysis
•	Funnel performance by country and market tier
•	Spend vs conversions by region
5. Campaign Diagnostics
•	High Spend / Zero Conversion — Identifies wasteful Conversion-stage campaigns
6. Time-Based Analysis
•	Monthly funnel performance trend by spend, conversions, and revenue


Power BI Dashboard
The .pbix dashboard provides interactive visualisation of all SQL findings, including:
•	Funnel overview cards — Total Spend, Revenue, ROAS, Conversions
•	Funnel drop-off visual — Awareness → Consideration → Conversion flow
•	Platform comparison charts — CTR, CVR, and ROAS by platform
•	Time trend charts — Monthly spend and revenue by funnel stage
•	Slicers — Filter by platform, country, funnel stage, and date


Key Findings
1.	Conversion stage campaigns deliver the highest ROAS but receive a disproportionately small share of total spend — indicating a budget reallocation opportunity.
2.	Awareness-stage CPM varies significantly by platform, suggesting that some platforms are more cost-efficient for reach than others.
3.	Several high-spend Conversion-stage campaigns produced zero conversions, representing direct budget waste that can be immediately reallocated.
4.	CTR is highest in the Consideration stage, confirming that mid-funnel audiences are the most engaged — this stage deserves stronger creative investment.
5.	Tier-1 markets drive the most revenue but also the highest CPC, while emerging market tiers show better reach efficiency per dollar spent.


 How to Use This Project
To run the SQL:
1.	Import your marketing_analysis table into MySQL 
2.	Run queries from Funnel_analysisSQL.sql in order
3.	Sections are independent
To explore the dashboard:
1.	Open FUNNELANALYSISPOWERBI1.pbix in Power BI Desktop 
2.	Connect to your data source or use the embedded sample data
3.	Use the slicers  to filter by platform, country, and funnel stage


Skills Demonstrated
SQL , Window Functions , CTEs , Aggregations , Marketing Analytics , KPI Design , Funnel Analysis
Power BI , DAX , Data Visualisation , Campaign Diagnostics , Digital Marketing Domain Knowledge
