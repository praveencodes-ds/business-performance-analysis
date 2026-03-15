/* BUSINESS PERFORMANCE PROJECT*/

DROP TABLE IF EXISTS business_performance;
CREATE TABLE business_performance 
		(Date DATE,
		 Channel VARCHAR(50),
		 Leads INT,
		 Total_Transactions INT,
		 Successful_Transactions INT,
		 Failed_Transactions INT,
		 Revenue INT,
		 Cost INT
		);
SELECT * FROM business_performance;
SELECT COUNT(*) FROM business_performance;


-- 1 : Total Business KPIs (Show Revenue, Conversion Rate, Failure Rate, ROAS)
SELECT 
	SUM(revenue) AS Total_Revenue, 
	SUM(Successful_Transactions) * 1.0 / SUM(Leads) AS Conversion_Rate, 
	SUM(Failed_Transactions) * 1.0 / SUM(Successful_Transactions + Failed_Transactions) AS Failure_Rate, 
	SUM(Revenue) * 1.0 / SUM(Cost) AS roas
FROM business_performance;

-- 2 : Revenue by Channel
SELECT channel, 
	   SUM(Revenue) AS Total_Revenue
FROM business_performance
GROUP BY channel
ORDER BY Total_Revenue DESC;

-- 3 : Conversion Rate by Channel
SELECT channel, 
	SUM(Successful_Transactions) * 1.0 / SUM(Leads) AS Conversion_Rate 
FROM business_performance
GROUP BY channel
ORDER BY Conversion_Rate DESC;

-- 4 : ROAS  by Channel
SELECT channel, 
	SUM(Revenue) * 1.0 / SUM(Cost) AS roas 
FROM business_performance
GROUP BY channel
ORDER BY roas DESC;

-- 5 : Monthly Revenue Trend
SELECT 
	DATE_TRUNC('month', Date) AS Months,
	SUM(Revenue) AS Monthly_Revenue
FROM business_performance
GROUP BY Months
ORDER BY Months ;

-- 6 : Failure Rate by Month
SELECT 
	DATE_TRUNC('month', Date) AS Months,
	SUM(Failed_Transactions) * 1.0 / SUM(Successful_Transactions + Failed_Transactions) AS Failure_Rate 
FROM business_performance
GROUP BY Months
ORDER BY Months ;

-- 7 : Best Performing Channel
SELECT Channel, 
	SUM(Revenue) / SUM(Cost) AS roas 
FROM business_performance
GROUP BY Channel
ORDER BY roas DESC 
LIMIT 1;

-- 8 : Worst Performing Channel
SELECT Channel, 
	SUM(Revenue) / SUM(Cost) AS roas 
FROM business_performance
GROUP BY Channel
ORDER BY roas ASC 
LIMIT 1;

-- 9 : Channel Contribution %
SELECT Channel, 
	SUM(Revenue) AS Revenue,
	ROUND(
		SUM(Revenue) * 100.0 / 
		SUM(SUM(Revenue)) OVER(), 2
		) AS Revenue_Percentage 
FROM business_performance
GROUP BY Channel
ORDER BY Revenue DESC; 
LIMIT 1;

-- 10 : Detect Revenue Anomalies (Spike / Drop)
SELECT 
	DATE_TRUNC('month', Date) AS Months,
	SUM(Revenue) AS Monthly_Revenue, 
	CASE 
		WHEN SUM(Revenue) > 350000000 THEN 'Revenue Spike'
		WHEN SUM(Revenue) < 350000000 THEN 'Revenue Drop' 
		ELSE 'Normal'
	END AS revenue_status
FROM business_performance
GROUP BY Months
ORDER BY Months ;







