# 📊 Bellabeat Case Study

# **Google Data Analytics Capstone Project - How does a bike -share navigate speedy success**
# About the company
Cyclistic: A bike-share program that features more than 5,800 bicycles and 600 docking stations. Cyclistic sets itself apart by also offering reclining bikes, hand tricycles, and cargo bikes, making bike-share more inclusive to people with disabilities and riders who can’t use a standard two-wheeled bike. The majority of riders opt for traditional bikes; about 8% of riders use the assistive options. Cyclistic users are more likely to ride for leisure, but about 30% use the bikes to commute to work each day.
---


## Table of Contents

- [1. Ask](#1-ask)
- [2. Prepare](#2-prepare)
- [3. Process](#3-process)
- [4. Analyze](#4-analyze)
- [5. Share](#5-share)
- [6. Act](#6-act)
---

## 1. Ask

**Business Task**\
Analyze and understand how casual riders and annual members use Cyclistic bikes differently. Use the resulting insights to **design a new marketing strategy** to **convert casual riders into annual members**.
**Stakeholders**

- **Lily Moreno** - Director of Marketing
- **Cyclistic marketing analytics team** - A team of data analysts who are responsible for collecting, analyzing, and reporting data that helps guide Cyclistic marketing strategy.
- **Cyclistic executive team** - The notoriously detail-oriented executive team will decide whether to approve the recommended marketing program

**Key Business Questions**

1. How do the activities of casual riders differ from those of annual members?
3. How can these behavioral insights support Cyclistic marketing , or segmentation strategy?

---

## 2. Prepare

**Data Source**\
This project uses the Cyclistic’s historical trip data (last 12 months from July 2024 to June 2025). The data is usable and is in .csv format. Available on  [here](https://divvybikes.com/system-data/)

**Limitations & Data Quality Considerations**

- Non-Real-Time Data Availability - Data is not available immediately after the end of the current month. There is typically a 1–2 month lag before the latest data is released.
- No demographic data (age and gender) - segmentation constrained.
- No external factors information available - external factors such as weather (rain/snow), public events (marathons, concerts), or other transportation are not immediately available.
- Separate data per month
- Limited Location in Chicago - Although station location data (latitude and longitude) is available, spatial analysis remains limited to the Chicago area.


These limitations will be acknowledged in interpretations and recommendations.

---

## 3. Process

 In the data source, there are 12 files in total following the naming convention of "YYYYMM-divvy-tripdata". Each file contains data for a specific month, including other details such as ride ID, bike type, start time, end time, start station, end station, start location, end location, and member status. The corresponding column names are:

- `ride_id`
- `rideable_type`
- `started_at`
- `ended_at`
- `start_station_name`
- `start_station_id`
- `end_station_name`
- `end_station_id`
- `start_lat`
- `start_lng`
- `end_lat`
- `end_lng`
- `member_casual`


I used RStudio with the tidyverse and lubridate packages to process the data. These tools were selected due to their flexibility and readability when handling structured datasets, as well as their robust support for date-time operations, which are essential for working with activity logs.


To prepare the data for analysis, we:

- Imported raw CSVs into R.
- Joining all dataset into one CSV file 
- created a clean version for each type of analysis by selecting the most relevant variables to reduce noise and improve readability


All transformation steps are scripted in  folder `scripts` . Cleaned data products are saved for reuse:

- `data/all_data.csv`
- `data/all_data_type_bike_clean.csv`
- `data/all_data_station_clean.csv`
- `data/all_data_started_clean.csv`
- `data/all_data_geo_clean.csv`
- `data/all_data_duration_clean.csv`


---

## 4. Analyze

Key Result of analytical findings supported by descriptive statistics, statistical tests, and exploratory visualizations.

After preparing the data, we explored behavioral patterns between members and casual riders by analyzing relationships across ride duration, routes, bike types, and the number of trips by month, day of the week, and hour.

### Highlights of Findings

- **Member riders tend to have shorter trip durations compared to casual riders:** This suggests that members typically use the service for regular, shorter, and possibly more purpose-driven rides (e.g., commuting), while casual riders are more likely to take longer rides, which could indicate leisure or recreational usage.
- **Route:** The analysis indicates a clear distinction between casual and member riders.Casual riders are mostly active in tourist and recreational zones such as Streeter Dr, DuSable Lake Shore Dr, and Michigan Ave & Oak St, where bike usage is primarily for leisure purposes.In contrast, members dominate residential and campus routes, particularly around the University of Chicago, reflecting a commuting-oriented riding pattern.

These findings show that while tourist areas generate high trip volume, they are less effective for building long-term membership. Commuting zones, however, attract users who ride regularly, presenting a stronger potential for membership conversion
- **Bike types:** Casual riders and members show similar preferences in bike type, meaning bike availability or type choice is not the barrier preventing membership conversion. 
- **Number of trips:** Casual riders behave very differently from members: they ride mostly during weekends, summer months, and midday hours, while members ride consistently throughout the year, especially on weekdays during commute hours. These differences indicate that casual riders are motivated by leisure, whereas members are motivated by daily commuting needs.


<h3>Representative Visuals (saved in <code>hasil_plot</code>)</h3>

<img src="hasil_plot/Trip_Duration_Distribution_20251025_144142.png" alt="Trip Duration Distribution" title="Trip Duration Distribution">
<img src="hasil_plot/Top_10_Most_Popular_Routes_20251025_143915.png" alt="Most Popular Routes" title="Most Popular Routes">
<img src="hasil_plot/Number of Trips by Bike Type and Membership Type_20251030_114708.png" alt="Number of Trips by Bike Type" title="Number of Trips by Bike Type">
<img src="hasil_plot/Total_trip_per_Month_20251025_143707.png" alt="Total trip per Month" title="Total trip per Month">
<img src="hasil_plot/Total_trip_per_Day_20251025_143702.png" alt="Total trip per Day" title="Total trip per Day">
<img src="hasil_plot/Total_trip_per_Hour_20251025_143658.png" alt="Total trip per Hour" title="Total trip per Hour">




## 5. Share

The results can be shared via:

- **GitHub README (this file)** – narrative + embedded visuals.
- **HTML report (R Markdown)** – reproducible document with live code + output.
- **Slide deck (PowerPoint / Google Slides)** – executive summary for stakeholders.

---

## 6. Act


### Strategic Recommendations


**To effectively increase the number of members**\
The company should focus its efforts on commuting and residential areas, where potential long-term users are located.
Recommended strategies include:
- Targeted offers: Identify casual riders who frequently ride in campus or residential areas and provide personalized membership discounts or loyalty programs.
- Operational improvements: Increase bike and dock availability in commuting zones to support consistent daily use.
- Promotional campaigns: Run on-site and digital campaigns near universities, office districts, and transit stations that highlight cost savings and convenience of being a member.
- From a marketing perspective, prioritizing promotions in member-dominated areas supports sustainable, long-term growth, while tourist zones can still be used for short-term visibility and brand awareness campaigns.

---


