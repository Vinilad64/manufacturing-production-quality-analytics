##### **Manufacturing Production \& Quality Analytics**



##### **Power BI DAX Measures**





* **Project Overview**



Tool: Microsoft Power BI  

Data Source: MySQL  

Dataset: Production Quality Dataset  

Records: 5,000



* **KPI Measures**



**Total Planned Units**



Total Planned Units = SUM('manufacturing\_quality production\_quality'\[planned\_units])



**Total Produced Units**



Total Produced Units = SUM('manufacturing\_quality production\_quality'\[produced\_units])



**Total Good Units**



Total Good Units = SUM('manufacturing\_quality production\_quality'\[good\_units])



**Total Rejected Units**



Total Rejected Units = SUM('manufacturing\_quality production\_quality'\[rejected\_units])



**Total Downtime Hours**



Total Downtime Hours = DIVIDE(SUM('manufacturing\_quality production\_quality'\[downtime\_minutes]),60,0)



* **Quality Measures**



**Rejection Rate %**



Rejection Rate % = DIVIDE(\[Total Rejected Units],\[Total Produced Units],0) \* 100 



**FTR %**



FTR % = DIVIDE(\[Total Good Units],\[Total Produced Units],0) \* 100



* **Production Measures**



**Production Achievement %**



Production Achievement % = DIVIDE(\[Total Produced Units], \[Total Planned Units],0)



**Good Output vs Plan %**



Good Output vs Plan % = DIVIDE(\[Total Good Units], \[Total Planned Units], 0) \* 100



* **Dashboard Visualizations**



1\. Monthly Production Trend

2\. Production by Line

3\. Production by Shift

4\. Monthly Rejection Trend

5\. Rejected Units by Defect

6\. Rejection Rate by Line

7\. Downtime by Line

8\. Downtime by Shift



* **Dashboard Filters**



\- Production Line

\- Shift

\- Production Date



* **Formatting Notes**



The percentage measures above multiply the ratio by 100. Format them as Decimal Number with two decimal places, not Percentage, to avoid multiplying the display by 100 again.



* **Business Purpose**



The dashboard helps monitor production performance, quality performance, rejection trends, production line efficiency, and downtime.

