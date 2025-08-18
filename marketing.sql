select *
from marketing

----2. SQL Query Writing: 
----Calculate Total Impressions for Each Campaign 
----Expected Output: A table with campaign_id and totalimpressions.

select campaign_id, sum(impressions) as total_impressions
from marketing
group by campaign_id

 
-----Identify the Campaign with the Highest ROI 
---Expected Output: A single row with campaign_id, company, and roi. 

select campaign_id,company, roi
from marketing
group by  campaign_id, company , roi
limit 1 ;

------Find the Top 3 Locations with the Most Impressions 
------Expected Output: A table with location and totalimpressions. 

select location ,sum(impressions) as total_impressions
from marketing
group by location
order by sum (impressions) desc
limit 3 ;

-----Calculate Average Engagement Score by Target Audience 
------Expected Output: A table with target_audience and avgengagementscore. 

select target_audience,avg(engagement_score) 
from marketing
group by target_audience ;

-----Calculate the Overall CTR (Click-Through Rate) 
----Expected Output: A single value for the overall overall ctr. 

SELECT round((sum(clicks) * 100.0) / sum(impressions),3) AS ctr
FROM  marketing;


-----Find the Most Cost-Effective Campaign 
----Expected Output: A table with campaign_id, company, and cost per conversion. 

select campaign_id,company, sum(acquisition_cost)/sum(impressions) as cost_per_conversion
from marketing
group by campaign_id,company
order by cost_per_conversion desc
limit 1 ;


-------Find Campaigns with CTR Above a Threshold 
-------Expected Output: A table with campaign_id, company, and ctr. 

select campaign_id,company, round((sum(clicks) * 100.0) / sum(impressions)) AS ctr
from marketing
group by campaign_id, company
order by ctr desc
limit 10


------Rank Channels by Total Conversions 
----Expected Output: A table with channel_used and totalconversions.
SELECT Category, Sub_Category, TotalSales,
       RANK() OVER (PARTITION BY Category ORDER BY TotalSales DESC) AS SalesRank
FROM (
    SELECT Category, Sub_Category, SUM(Sales) AS TotalSales
    FROM project
    GROUP BY Category, Sub_Category) ;

select  channel_used,  sum(conversion_rate) * sum(clicks) 
from marketing
group by channel_used 
order by sum(conversion_rate) * sum(clicks ) desc ;


ALTER TABLE marketing
ALTER COLUMN campaign_id
TYPE numeric 
USING campaign_id:: numeric;








select *
from marketing