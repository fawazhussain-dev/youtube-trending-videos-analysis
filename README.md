<!-- <p align="center">
  <img src="https://raw.githubusercontent.com/fawazhussain-dev/fawazhussain-dev/main/assets/mysql.svg" width="100" alt="Database icon"/>
  <!-- <br/><b>MySQL</b> -->
<!-- </p> --> -->
<p align="center">
  <img src="youtube-icon.png" width="170" height="90" alt="YouTube icon"/>
</p>


<h1 align="center">YouTube Trending Videos & Audience Engagement Analysis</h1>

<p align="center">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=20&pause=1000&color=FF0000&center=true&vCenter=true&width=600&lines=10%2C000+Records;17+Categories+%7C+23+Countries;10+Analytical+Questions" alt="10,000 records, 17 categories, 23 countries, 10 analytical questions"/>
</p>

SQL analysis of a YouTube trending videos dataset using MySQL.

## Objective
To explore how views and engagement differ across categories, countries, channels and video duration.

## Dataset
- Source: Kaggle (I did not collect the original data)
- 10,000 records, 34 columns, 2020–2026
- 895 channels, 17 categories, 23 countries

## Tools
MySQL, MySQL Workbench

## Files (run in order)
1. `SQL_git/01_Data_cleaning.sql`: data quality checks
2. `SQL_git/02_Database_design.sql`: fact and dimension tables with keys
3. `SQL_git/03_Data_analysis.sql`: ten analytical questions

## Key Findings
- Entertainment had the highest total views (about 4.60 billion).
- Sports had the highest average views by category (about 4.65 million).
- The United States had the highest total views by country (about 6.14 billion).
- Long videos had the highest average views (about 3.61 million).
- Medium videos had the highest average engagement score (7.62).
- Autos & Vehicles had the highest average likes-to-views ratio (5.99%).

## Limitations
- Results describe this dataset only, not all of YouTube.
- The duration results do not show cause and effect.
- The engagement score's scale has not been verified.

## How to Run
Download the dataset, import it into MySQL as `trending_videos` in a database named `youtube_analytics`, then run the files in order.

