USE PowerConsumption;

 SELECT TOP 3 * FROM PowerConsumption;

 -----------------------------------what Seasonal patterns occurs in electricity------------------------------
 -----------------------------------consumption at the hourly,weekly,and annuel levels?-----------------------

 SELECT PowerConsumption_Zone1,
 PowerConsumption_Zone2, 
 PowerConsumption_Zone3,
------------------------- Define seasons based on month
    (CASE 
        WHEN DATEPART(MONTH,Datetime) IN (12, 1, 2) THEN 'Winter'
        WHEN DATEPART(MONTH,Datetime)  IN (3, 4, 5) THEN 'Spring'
        WHEN DATEPART(MONTH,Datetime)  IN (6, 7, 8) THEN 'Summer'
        WHEN DATEPART(MONTH,Datetime)  IN (9, 10, 11) THEN 'Autumn'
    END) AS season 
FROM 
   powerconsumption
ORDER BY season;

 ---------------------------------------------------annuel Seasonal------------------------------
 SELECT datepart(YEAR,Datetime) ,
 SUM(ROUND(PowerConsumption_Zone1,2)) as Total_PowerConsumption_zone1,
 ROUND(SUM(PowerConsumption_Zone2),2) as Total_PowerConsumption_zone2,
 ROUND(SUM(PowerConsumption_Zone3),2) as Total_PowerConsumption_zone3
 FROM PowerConsumption
 GROUP BY DATEPART(YEAR,Datetime);

 -------------------------------------------month level-------------------------
 SELECT datepart(MONTH,Datetime) as Month_level ,
 SUM(PowerConsumption_Zone1) as Total_PowerConsumption_zone1,
 SUM(PowerConsumption_Zone2) as Total_PowerConsumption_zone2,
 SUM(PowerConsumption_Zone3) as Total_PowerConsumption_zone3
 FROM PowerConsumption
 GROUP BY DATEPART(MONTH,Datetime) 
 ORDER BY DATEPART(MONTH,Datetime);
 

 ------------------------------------------------weekly level----------------------------------------

 SELECT DATEPART(wk,Datetime) as week_level,
 SUM(ROUND(PowerConsumption_Zone1,2)) as Total_PowerConsumption_zone1,
 ROUND(SUM(PowerConsumption_Zone2),2) as Total_PowerConsumption_zone2,
 ROUND(SUM(PowerConsumption_Zone3),2) as Total_PowerConsumption_zone3
 FROM PowerConsumption
 GROUP BY DATEPART(wk,Datetime) 
 ORDER BY DATEPART(wk,Datetime);

 ---------- 2 Are temperature,WindSpeed,Humidity correlated with electricity consumption
 -----------------------------------------with has the strongest relationship?

 ------------------2.1 Correlation of PowerConsumption_Zone1 and humidity & Tempurature & WindSpeed?


 SELECT 
    ROUND((COUNT(*) * SUM(PowerConsumption_Zone1 * Humidity) - SUM(PowerConsumption_Zone1) * SUM(Humidity)) /
    (SQRT(COUNT(*) * SUM(POWER(PowerConsumption_Zone1, 2)) - POWER(SUM(PowerConsumption_Zone1), 2)) *
     SQRT(COUNT(*) * SUM(POWER(Humidity, 2)) - POWER(SUM(Humidity), 2))),2)
    AS cofcorr_Zone1__Humidity,

	ROUND((COUNT(*) * SUM(PowerConsumption_Zone1 * WindSpeed) - SUM(PowerConsumption_Zone1) * SUM(WindSpeed)) /
    (SQRT(COUNT(*) * SUM(POWER(PowerConsumption_Zone1, 2)) - POWER(SUM(PowerConsumption_Zone1), 2)) *
     SQRT(COUNT(*) * SUM(POWER(WindSpeed, 2)) - POWER(SUM(WindSpeed), 2))),2)
    AS cofcorr_Zone1_WindSpeed,

   ROUND((COUNT(*) * SUM(PowerConsumption_Zone1 * Temperature) - SUM(PowerConsumption_Zone1) * SUM(Temperature)) /
    (SQRT(COUNT(*) * SUM(POWER(PowerConsumption_Zone1, 2)) - POWER(SUM(PowerConsumption_Zone1), 2)) *
     SQRT(COUNT(*) * SUM(POWER(Temperature, 2)) - POWER(SUM(Temperature), 2))),3)
    AS cofcorr_Zone1_Temperature
FROM powerconsumption




--------------------2.2 Correlation of PowerConsumption_Zone2 and humidity & Tempurature & WindSpeed?

SELECT 
    ROUND((COUNT(*) * SUM(PowerConsumption_Zone2 * Humidity) - SUM(PowerConsumption_Zone2) * SUM(Humidity)) /
    (SQRT(COUNT(*) * SUM(POWER(PowerConsumption_Zone2, 2)) - POWER(SUM(PowerConsumption_Zone2), 2)) *
     SQRT(COUNT(*) * SUM(POWER(Humidity, 2)) - POWER(SUM(Humidity), 2))),2)
    AS cofcorr_Zone2__Humidity,

	ROUND((COUNT(*) * SUM(PowerConsumption_Zone2 * WindSpeed) - SUM(PowerConsumption_Zone2) * SUM(WindSpeed)) /
    (SQRT(COUNT(*) * SUM(POWER(PowerConsumption_Zone2, 2)) - POWER(SUM(PowerConsumption_Zone2), 2)) *
     SQRT(COUNT(*) * SUM(POWER(WindSpeed, 2)) - POWER(SUM(WindSpeed), 2))),2)
    AS cofcorr_Zone2_WindSpeed,

   ROUND((COUNT(*) * SUM(PowerConsumption_Zone2 * Temperature) - SUM(PowerConsumption_Zone2) * SUM(Temperature)) /
    (SQRT(COUNT(*) * SUM(POWER(PowerConsumption_Zone2, 2)) - POWER(SUM(PowerConsumption_Zone2), 2)) *
     SQRT(COUNT(*) * SUM(POWER(Temperature, 2)) - POWER(SUM(Temperature), 2))),3)
    AS cofcorr_Zone2_Temperature
FROM powerconsumption

-----------------------2.3 Correlation of PowerConsumption_Zone3 and humidity & Tempurature & WindSpeed?


SELECT 
    ROUND((COUNT(*) * SUM(PowerConsumption_Zone3 * Humidity) - SUM(PowerConsumption_Zone3) * SUM(Humidity)) /
    (SQRT(COUNT(*) * SUM(POWER(PowerConsumption_Zone3, 2)) - POWER(SUM(PowerConsumption_Zone3), 2)) *
     SQRT(COUNT(*) * SUM(POWER(Humidity, 2)) - POWER(SUM(Humidity), 2))),2)
    AS cofcorr_Zone3__Humidity,

	ROUND((COUNT(*) * SUM(PowerConsumption_Zone3 * WindSpeed) - SUM(PowerConsumption_Zone3) * SUM(WindSpeed)) /
    (SQRT(COUNT(*) * SUM(POWER(PowerConsumption_Zone3, 2)) - POWER(SUM(PowerConsumption_Zone3), 2)) *
     SQRT(COUNT(*) * SUM(POWER(WindSpeed, 2)) - POWER(SUM(WindSpeed), 2))),2)
    AS cofcorr_Zone3_WindSpeed,

   ROUND((COUNT(*) * SUM(PowerConsumption_Zone3 * Temperature) - SUM(PowerConsumption_Zone3) * SUM(Temperature)) /
    (SQRT(COUNT(*) * SUM(POWER(PowerConsumption_Zone3, 2)) - POWER(SUM(PowerConsumption_Zone3), 2)) *
     SQRT(COUNT(*) * SUM(POWER(Temperature, 2)) - POWER(SUM(Temperature), 2))),3)
    AS cofcorr_Zone3__Temperature
FROM powerconsumption

----------------------------------------------Define seasons based on month---------------------------

SELECT   PowerConsumption_Zone1, PowerConsumption_Zone2, PowerConsumption_Zone3,

--------------------------- Define seasons based on month
    (CASE 
        WHEN DATEPART(MONTH,Datetime) IN (12, 1, 2) THEN 'Winter'
        WHEN DATEPART(MONTH,Datetime)  IN (3, 4, 5) THEN 'Spring'
        WHEN DATEPART(MONTH,Datetime)  IN (6, 7, 8) THEN 'Summer'
        WHEN DATEPART(MONTH,Datetime)  IN (9, 10, 11) THEN 'Autumn'
    END) AS season 
FROM 
   powerconsumption
ORDER BY season;


----------------------------------the patterns in PowerConsumption_Zone1 & month
 

SELECT SUM(PowerConsumption_Zone1) Total_Zone1,
       SUM(PowerConsumption_Zone2) Total_Zone2, 
       SUM(PowerConsumption_Zone3) Total_Zone3, 
 DATEPART(MONTH,Datetime) Month_comsumption
 FROM powerconsumption
 GROUP BY DATEPART(MONTH,Datetime)
 ORDER BY Total_Zone1 DESC 

 ----------------------------------the patterns in PowerConsumption_Zone2 & month
 
SELECT SUM(PowerConsumption_Zone1) Total_Zone1,
       SUM(PowerConsumption_Zone2) Total_Zone2, 
       SUM(PowerConsumption_Zone3) Total_Zone3, 
 DATEPART(MONTH,Datetime) Month_comsumption
 FROM powerconsumption
 GROUP BY DATEPART(MONTH,Datetime)
 ORDER BY  Total_Zone2 DESC 
 
 ----------------------------------the patterns in PowerConsumption_Zone3 & month

 SELECT SUM(PowerConsumption_Zone1) Total_Zone1,
       SUM(PowerConsumption_Zone2) Total_Zone2, 
       SUM(PowerConsumption_Zone3) Total_Zone3, 
 DATEPART(MONTH,Datetime) Month_comsumption
 FROM powerconsumption
 GROUP BY DATEPART(MONTH,Datetime)
 ORDER BY  Total_Zone3  DESC 
 



 ----------------------------------the patterns in PowerConsumption_Zone1 & day
 

SELECT SUM(PowerConsumption_Zone1) Total_Zone1,
       SUM(PowerConsumption_Zone2) Total_Zone2, 
       SUM(PowerConsumption_Zone3) Total_Zone3, 
 DATEPART(DAY,Datetime) day_comsumption
 FROM powerconsumption
 GROUP BY DATEPART(DAY,Datetime)
 ORDER BY Total_Zone1 DESC 

 ----------------------------------the patterns in PowerConsumption_Zone2 & day
 
SELECT SUM(PowerConsumption_Zone1) Total_Zone1,
       SUM(PowerConsumption_Zone2) Total_Zone2, 
       SUM(PowerConsumption_Zone3) Total_Zone3, 
 DATEPART(DAY,Datetime) day_comsumption
 FROM powerconsumption
 GROUP BY DATEPART(DAY,Datetime)
 ORDER BY  Total_Zone2 DESC 
 
 ----------------------------------the patterns in PowerConsumption_Zone3 & day

 SELECT SUM(PowerConsumption_Zone1) Total_Zone1,
       SUM(PowerConsumption_Zone2) Total_Zone2, 
       SUM(PowerConsumption_Zone3) Total_Zone3, 
 DATEPART(DAY,Datetime) day_comsumption
 FROM powerconsumption
 GROUP BY DATEPART(DAY,Datetime)
 ORDER BY  Total_Zone3  DESC 

  ----------------------------------the patterns in PowerConsumption_Zone1 & hour

  SELECT SUM(PowerConsumption_Zone1) Total_Zone1,
       SUM(PowerConsumption_Zone2) Total_Zone2, 
       SUM(PowerConsumption_Zone3) Total_Zone3, 
 DATEPART(HOUR,Datetime) HOURLY_comsumption
 FROM powerconsumption
 GROUP BY DATEPART(HOUR,Datetime)
 ORDER BY  Total_Zone1  DESC

   ----------------------------------the patterns in PowerConsumption_Zone2 & hour
 SELECT SUM(PowerConsumption_Zone1) Total_Zone1,
       SUM(PowerConsumption_Zone2) Total_Zone2, 
       SUM(PowerConsumption_Zone3) Total_Zone3, 
 DATEPART(HOUR,Datetime) HOURLY_comsumption
 FROM powerconsumption
 GROUP BY DATEPART(HOUR,Datetime)
 ORDER BY  Total_Zone2  DESC

 ----------------------------------the patterns in PowerConsumption_Zone3 & hour

 SELECT SUM(PowerConsumption_Zone1) Total_Zone1,
       SUM(PowerConsumption_Zone2) Total_Zone2, 
       SUM(PowerConsumption_Zone3) Total_Zone3, 
 DATEPART(HOUR,Datetime) HOURLY_comsumption
 FROM powerconsumption
 GROUP BY DATEPART(HOUR,Datetime)
 ORDER BY  Total_Zone3 DESC


 ----------GeneralDiffuseFlows: The measurement of how much emissions gases diffuse into the broader atmosphere 
 ----------- DiffuseFlows :The measurement of how much emissions gases diffuse into the local atmosphere

 --- The measurement of how much emissions gases diffuse into the broader atmosphere monthly

 SELECT DATEPART(MONTH,Datetime) MONTH_,
 SUM(GeneralDiffuseFlows) Total_GeneralDiffuseFlows_monthly
 FROM PowerConsumption
 GROUP BY DATEPART(MONTH,Datetime)
 ORDER BY  SUM(GeneralDiffuseFlows) DESC

  --- The measurement of how much emissions gases diffuse into the broader atmosphere dayli

  SELECT DATEPART(MONTH,Datetime) MONTH_,
 SUM(GeneralDiffuseFlows) total_GeneralDiffuseFlows_dayli FROM PowerConsumption
 GROUP BY DATEPART(DAY,Datetime)
 ORDER BY  SUM(GeneralDiffuseFlows) DESC

  --- The measurement of how much emissions gases diffuse into the broader atmosphere hourly

 SELECT DATEPART(DAY,Datetime) DAY_,
 SUM(GeneralDiffuseFlows) total_DiffuseFlows_hourly FROM PowerConsumption
 GROUP BY DATEPART(HOUR,Datetime)
 ORDER BY  SUM(GeneralDiffuseFlows) DESC

 ----------------------The measurement of how much emissions gases diffuse into the local atmosphere Monthly
 SELECT DATEPART(MONTH,Datetime) MONTH_,
 SUM(DiffuseFlows) total_DiffuseFlows_hourly FROM PowerConsumption
 GROUP BY DATEPART(MONTH,Datetime)
 ORDER BY  SUM(DiffuseFlows) DESC

  ----------------------The measurement of how much emissions gases diffuse into the local atmosphere dayli


  SELECT DATEPART(DAY,Datetime) DAY_,
 SUM(DiffuseFlows) total_DiffuseFlows_hourly FROM PowerConsumption
 GROUP BY DATEPART(DAY,Datetime)
 ORDER BY  SUM(DiffuseFlows) DESC

  ----------------------The measurement of how much emissions gases diffuse into the local atmosphere hourly

  SELECT DATEPART(HOUR,Datetime) HOUR_,
 SUM(DiffuseFlows) total_DiffuseFlows_hourly FROM PowerConsumption
 GROUP BY DATEPART(HOUR,Datetime)
 ORDER BY  SUM(DiffuseFlows) DESC

