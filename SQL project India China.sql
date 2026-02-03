#Project- India vs China: A Comparative Analysis of GDP Growth from 2000–2024

CREATE DATABASE COUNTRIES;
USE COUNTRIES;
CREATE TABLE countries (
  countryid INT PRIMARY KEY,
  countryname VARCHAR(50)
);

INSERT INTO countries VALUES
(1, 'India'),
(2, 'China');

CREATE TABLE gdpdata (
  year INT,
  countryid INT,
  gdp_rate DECIMAL(6,2),        -- trillion USD
  gdp_growth DECIMAL(5,2),      -- %
  gdp_percapita DECIMAL(8,2),   -- USD
  PRIMARY KEY (year, countryid),
  FOREIGN KEY (countryid) REFERENCES countries(countryid)
);

INSERT INTO gdpdata
(year, countryid, gdp_rate, gdp_growth, gdp_percapita)
VALUES
(2000, 1, 0.47, 4.2, 443),
(2000, 2, 1.21, 8.4, 959),

(2001, 1, 0.49, 5.5, 455),
(2001, 2, 1.34, 8.3, 1053),

(2002, 1, 0.51, 4.9, 470),
(2002, 2, 1.47, 9.1, 1148),

(2003, 1, 0.61, 7.9, 556),
(2003, 2, 1.66, 10.0, 1280),

(2004, 1, 0.71, 7.5, 636),
(2004, 2, 1.96, 10.1, 1508),

(2005, 1, 0.82, 9.3, 730),
(2005, 2, 2.29, 11.4, 1753),

(2006, 1, 0.94, 9.3, 820),
(2006, 2, 2.75, 12.7, 2099),

(2007, 1, 1.22, 9.8, 1041),
(2007, 2, 3.55, 14.2, 2695),

(2008, 1, 1.20, 7.9, 1008),
(2008, 2, 4.60, 9.6, 3468),

(2009, 1, 1.34, 8.5, 1101),
(2009, 2, 5.11, 9.4, 3825),

(2010, 1, 1.68, 10.3, 1357),
(2010, 2, 6.09, 10.6, 4550),

(2011, 1, 1.82, 6.6, 1458),
(2011, 2, 7.55, 9.5, 5616),

(2012, 1, 1.83, 5.5, 1446),
(2012, 2, 8.53, 7.9, 6339),

(2013, 1, 1.86, 6.4, 1450),
(2013, 2, 9.57, 7.8, 7050),

(2014, 1, 2.04, 7.5, 1574),
(2014, 2, 10.48, 7.3, 7683),

(2015, 1, 2.10, 8.0, 1606),
(2015, 2, 11.06, 6.9, 8066),

(2016, 1, 2.29, 8.3, 1733),
(2016, 2, 11.23, 6.7, 8123),

(2017, 1, 2.65, 7.2, 1981),
(2017, 2, 12.31, 6.9, 8869),

 (2018, 1, 2.69, 6.81, 2056),
(2018, 2, 13.61, 6.60, 10083),

(2019, 1, 2.95, 4.18, 2170),
(2019, 2, 14.14, 6.00, 10358),

(2020, 1, 2.66, -7.30, 1907),
(2020, 2, 15.00, 2.30, 10632),

(2021, 1, 3.17, 8.39, 2240),
(2021, 2, 17.18, 8.10, 12882),

(2022, 1, 3.35, 7.00, 2353),
(2022, 2, 18.35, 3.10, 12992),

(2023, 1, 3.57, 6.38, 2481),
(2023, 2, 18.94, 5.50, 13020),

(2024, 1, 3.91, 6.50, 2694.7),
(2024, 2, 18.74, 5.00, 13303.1);

select*from gdpdata;

SELECT COUNT(*) FROM gdpdata;

#GDP GROWTH ANALYSIS
SELECT year,
       countryid,
       gdp_growth
FROM gdpdata
ORDER BY year, countryid;

 #AVERAGE GDP GROWTH
 SELECT COUNTRYID,
 avg(gdp_growth),
 avg(gdp_rate)
from gdpdata
group by countryid;

#Avg GDP growth of China is more than the GDP growth of India (8.1360>6.6624)
#Avg GDP rate of China is more than the GDP rate of India(8.74880>1.8752)
 
 #MAXIMUM AND MINIMUM GROWTH
SELECT COUNTRYID, 
MAX(GDP_GROWTH),
MIN(GDP_GROWTH)
FROM GDPDATA
GROUP BY COUNTRYID;

#Maximum GDP Growth of India is 10.30% and minimum growth is -7.30%
#Maximum GDP Growth of China is 14.20% and minimum growth is 2.30%
#China recorded very high growth in early 2000s, while India faced a sharp contraction in 2020.
#China’s economy appears more stable in terms of growth volatility, while India experienced a sharper contraction during the pandemic.
 
 #PRE AND POST COVID ANALYSIS
 
SELECT COUNTRYID,
CASE
WHEN YEAR<2020 THEN 'BEFORE PANDEMIC' 
ELSE 'AFTERPANDEMIC'
END AS PERIOD,
AVG(GDP_GROWTH),
AVG(GDP_RATE)
FROM GDPDATA
GROUP BY COUNTRYID, PERIOD;

#Before Pandemic-India
#Average GDP growth: ~7.28%
#Average GDP size: ~$1.51 trillion
#India experienced strong and stable growth before COVID, driven largely by domestic demand and services-led expansion.
#After Pandemic
#Average GDP growth: ~4.19%
#Average GDP size: ~$3.33 trillion
#Although India suffered a sharp contraction in 2020, the post-pandemic period still shows moderate average growth, alongside a significant increase in nominal GDP size, reflecting recovery and expansion.
#China (COUNTRYID = 2)
#Before Pandemic
#Average GDP growth: ~8.97%
#Average GDP size: ~$6.53 trillion
#China recorded very high pre-pandemic growth, consistent with its export-led, investment-driven growth model during the 2000s and early 2010s.
#After Pandemic
#Average GDP growth: ~4.80%
#Average GDP size: ~$17.64 trillion
#Post-pandemic, China’s growth slowed considerably, reflecting structural slowdown, demographic pressures, and weaker global demand, even though its economic size remains substantially larger than India’s.
 
 #POST COVID RECOVERY STRENGTH
SELECT COUNTRYID, AVG(GDP_GROWTH)
FROM GDPDATA
WHERE YEAR >= 2021
GROUP BY COUNTRYID;
 
 #Avg growth post covid of India is 7.06% where as of China is 5.42% hence post covid India has recovered better

#PERCAPITA COMPARISON
SELECT COUNTRYID, GDP_PERCAPITA
FROM GDPDATA
ORDER BY YEAR, COUNTRYID;

#GROWTH VOLATALITY

SELECT COUNTRYID,
       STDDEV(GDP_GROWTH)
FROM GDPDATA
GROUP BY COUNTRYID;

#India's growth  volatality is 3.26 which is more than china's 2.66

#This project compares GDP growth patterns of India and China from 2000 to 2024 using World Bank data. The analysis shows that China achieved higher average growth and larger economic size over the period, particularly during the early 2000s. India’s growth has been more volatile, with a sharp contraction during the COVID-19 pandemic, but it has demonstrated a stronger post-pandemic recovery compared to China. Despite recent improvements in India’s growth performance, China continues to maintain a significant lead in GDP size and per-capita income, reflecting different stages of economic development.









