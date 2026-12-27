USE youtube_analytics;

SHOW TABLES;

/*
========================================================
YOUTUBE TRENDING VIDEOS - DATA QUALITY FINDINGS
========================================================

--------------------------------------------------------
1. TRENDING_VIDEOS
--------------------------------------------------------

- Total records: 10,000.
- No missing values found across all 34 columns.
- No duplicate video IDs found.
- No negative views, likes, dislikes or comments.
- No records where likes exceed views.
- No invalid dates found.
- No publish dates after trending dates.
- Binary columns contain only 0 and 1.
- Month values are within 1–12.
- Year, month and day of week match publish dates.
- Tags and tag counts are consistent.
- Days to trend values match calculated date differences.
- No missing or negative engagement scores.
- 41 records have engagement scores above 20 (0.41%);
  these were retained for analysis.
- Title length mismatches were found in 321 records,
  likely due to encoding issues. Title-related
  performance analysis will be excluded.

CONCLUSION:
The main table passed the checks performed. Title
encoding-related inconsistencies were identified and
will be excluded from relevant analysis.

--------------------------------------------------------
2. CATEGORY_SUMMARY
--------------------------------------------------------

- Total records: 17 categories.
- No missing values found.
- No duplicate categories found.
- No blank category names found.
- No negative or zero values in checked metrics.
- Verified percentage values are within 0–100.
- Average clickbait values are within 0–1.
- Numerical ranges were reviewed and appeared plausible.
- Total video count matches the main table (10,000).
- Category-wise video counts match the main table.
- All categories are represented in both tables.

CONCLUSION:
No data quality issues were identified in the
category_summary table during the checks performed.

--------------------------------------------------------
3. COUNTRY_SUMMARY
--------------------------------------------------------

- Total records: 23 countries.
- No missing values found.
- No duplicate countries found.
- No blank country names found.
- No negative or zero values in checked metrics.
- All top categories match valid categories in
  category_summary.
- Total video count matches the main table (10,000).
- Country-wise video counts match the main table.
- All countries are represented in both tables.
- Numerical ranges were reviewed and appeared plausible.

CONCLUSION:
No data quality issues were identified in the
country_summary table during the checks performed.

--------------------------------------------------------
4. YEARLY_TRENDS
--------------------------------------------------------

- Total records: 7 years (2020–2026).
- No missing values found.
- No duplicate years found.
- No negative or zero values in checked metrics.
- Verified percentage values are within 0–100.
- Average clickbait values are within 0–1.
- All years fall within the expected range (2020–2026).
- Numerical ranges were reviewed and appeared plausible.
- Total video count matches the main table (10,000).
- Year-wise video counts match the main table.
- All years are represented in both tables.
- Average likes do not exceed average views.

CONCLUSION:
No data quality issues were identified in the
yearly_trends table during the checks performed.

========================================================
OVERALL DATA QUALITY SUMMARY
========================================================

All four imported tables were inspected and validated
using SQL queries.

The checks covered missing values, duplicates,
invalid values, numerical ranges, consistency and
relationships between summary tables and the main table.

No records were deleted during the validation process.
The original imported data has been preserved.

========================================================
*/


SELECT 'trending_videos' AS table_name, COUNT(*) AS total_rows
FROM trending_videos

UNION ALL

SELECT 'category_summary', COUNT(*)
FROM category_summary

UNION ALL

SELECT 'country_summary', COUNT(*)
FROM country_summary

UNION ALL

SELECT 'yearly_trends', COUNT(*)
FROM yearly_trends;



-- Category Summary Table

DESCRIBE category_summary;
SELECT *
FROM category_summary
limit 10;

-- Check missing values-- 

SELECT
    COUNT(*) AS total_records,
    SUM(category IS NULL) AS missing_category,
    SUM(total_videos IS NULL) AS missing_total_videos,
    SUM(avg_views IS NULL) AS missing_avg_views,
    SUM(median_views IS NULL) AS missing_median_views,
    SUM(avg_likes IS NULL) AS missing_avg_likes,
    SUM(avg_comments IS NULL) AS missing_avg_comments,
    SUM(avg_engagement IS NULL) AS missing_avg_engagement,
    SUM(avg_duration_sec IS NULL) AS missing_duration,
    SUM(avg_subscriber_count IS NULL) AS missing_subscribers,
    SUM(pct_verified IS NULL) AS missing_verified,
    SUM(avg_clickbait IS NULL) AS missing_clickbait
FROM category_summary;

SELECT
    category,
    COUNT(*) AS occurrences
FROM category_summary
GROUP BY category
HAVING COUNT(*) > 1;

SELECT
    SUM(total_videos < 0) AS negative_videos,
    SUM(avg_views < 0) AS negative_views,
    SUM(median_views < 0) AS negative_median_views,
    SUM(avg_likes < 0) AS negative_likes,
    SUM(avg_comments < 0) AS negative_comments,
    SUM(avg_engagement < 0) AS negative_engagement,
    SUM(avg_duration_sec < 0) AS negative_duration,
    SUM(avg_subscriber_count < 0) AS negative_subscribers,
    SUM(pct_verified < 0) AS negative_verified,
    SUM(avg_clickbait < 0) AS negative_clickbait
FROM category_summary;

SELECT *
FROM category_summary
WHERE pct_verified < 0
   OR pct_verified > 100;
   
SELECT *
FROM category_summary
WHERE avg_clickbait < 0
   OR avg_clickbait > 1;
   
SELECT
    SUM(total_videos = 0) AS zero_videos,
    SUM(avg_views = 0) AS zero_views,
    SUM(median_views = 0) AS zero_median_views,
    SUM(avg_likes = 0) AS zero_likes,
    SUM(avg_comments = 0) AS zero_comments,
    SUM(avg_engagement = 0) AS zero_engagement,
    SUM(avg_duration_sec = 0) AS zero_duration,
    SUM(avg_subscriber_count = 0) AS zero_subscribers
FROM category_summary;

SELECT *
FROM category_summary
WHERE TRIM(category) = '';

SELECT
    MIN(avg_views) AS min_avg_views,
    MAX(avg_views) AS max_avg_views,
    MIN(median_views) AS min_median_views,
    MAX(median_views) AS max_median_views
FROM category_summary;

SELECT
    MIN(avg_likes), MAX(avg_likes),
    MIN(avg_comments), MAX(avg_comments),
    MIN(avg_engagement), MAX(avg_engagement),
    MIN(avg_duration_sec), MAX(avg_duration_sec),
    MIN(avg_subscriber_count), MAX(avg_subscriber_count),
    MIN(pct_verified), MAX(pct_verified),
    MIN(avg_clickbait), MAX(avg_clickbait)
FROM category_summary;

SELECT
    SUM(total_videos) AS category_video_total,
    (SELECT COUNT(*) FROM trending_videos) AS trending_video_total
FROM category_summary;



SELECT
    cs.category,
    cs.total_videos AS summary_count,
    COUNT(tv.video_id) AS actual_count
FROM category_summary cs
LEFT JOIN trending_videos tv
    ON cs.category = tv.category
GROUP BY cs.category, cs.total_videos
HAVING cs.total_videos <> COUNT(tv.video_id);


SELECT DISTINCT
    tv.category
FROM trending_videos tv
LEFT JOIN category_summary cs
    ON tv.category = cs.category
WHERE cs.category IS NULL;

-- Country summary table-- 

DESCRIBE country_summary;

SELECT
    COUNT(*) AS total_records,
    SUM(trending_country IS NULL) AS missing_country,
    SUM(total_videos IS NULL) AS missing_videos,
    SUM(avg_views IS NULL) AS missing_avg_views,
    SUM(median_views IS NULL) AS missing_median_views,
    SUM(avg_engagement IS NULL) AS missing_engagement,
    SUM(top_category IS NULL) AS missing_top_category,
    SUM(avg_duration_sec IS NULL) AS missing_duration
FROM country_summary;

SELECT
    trending_country,
    COUNT(*) AS occurrences
FROM country_summary
GROUP BY trending_country
HAVING COUNT(*) > 1;

SELECT
    SUM(total_videos < 0) AS negative_videos,
    SUM(avg_views < 0) AS negative_avg_views,
    SUM(median_views < 0) AS negative_median_views,
    SUM(avg_engagement < 0) AS negative_engagement,
    SUM(avg_duration_sec < 0) AS negative_duration
FROM country_summary;

SELECT
    SUM(total_videos = 0) AS zero_videos,
    SUM(avg_views = 0) AS zero_avg_views,
    SUM(median_views = 0) AS zero_median_views,
    SUM(avg_engagement = 0) AS zero_engagement,
    SUM(avg_duration_sec = 0) AS zero_duration
FROM country_summary;

SELECT DISTINCT
    cs.trending_country,
    cs.top_category
FROM country_summary cs
LEFT JOIN category_summary cat
    ON cs.top_category = cat.category
WHERE cat.category IS NULL;

SELECT
    SUM(total_videos) AS country_video_total,
    (SELECT COUNT(*) FROM trending_videos) AS trending_video_total
FROM country_summary;

SELECT
    cs.trending_country,
    cs.total_videos AS summary_count,
    COUNT(tv.video_id) AS actual_count
FROM country_summary cs
LEFT JOIN trending_videos tv
    ON cs.trending_country = tv.trending_country
GROUP BY cs.trending_country, cs.total_videos
HAVING cs.total_videos <> COUNT(tv.video_id);

SELECT DISTINCT
    tv.trending_country
FROM trending_videos tv
LEFT JOIN country_summary cs
    ON tv.trending_country = cs.trending_country
WHERE cs.trending_country IS NULL;


SELECT
    MIN(avg_views) AS min_avg_views,
    MAX(avg_views) AS max_avg_views,
    MIN(median_views) AS min_median_views,
    MAX(median_views) AS max_median_views,
    MIN(avg_engagement) AS min_engagement,
    MAX(avg_engagement) AS max_engagement,
    MIN(avg_duration_sec) AS min_duration,
    MAX(avg_duration_sec) AS max_duration
FROM country_summary;

SELECT *
FROM country_summary
WHERE trending_country IS NULL
   OR TRIM(trending_country) = '';
   
SELECT DISTINCT trending_country
FROM trending_videos
WHERE trending_country NOT IN (
    SELECT trending_country
    FROM country_summary
);


-- Yearly Trends-- 

DESCRIBE yearly_trends;

SELECT
    COUNT(*) AS total_records,
    SUM(year IS NULL) AS missing_year,
    SUM(total_videos IS NULL) AS missing_videos,
    SUM(avg_views IS NULL) AS missing_avg_views,
    SUM(median_views IS NULL) AS missing_median_views,
    SUM(avg_likes IS NULL) AS missing_avg_likes,
    SUM(avg_comments IS NULL) AS missing_avg_comments,
    SUM(avg_engagement IS NULL) AS missing_engagement,
    SUM(avg_duration_sec IS NULL) AS missing_duration,
    SUM(avg_clickbait IS NULL) AS missing_clickbait,
    SUM(pct_verified IS NULL) AS missing_verified,
    SUM(avg_subscriber_count IS NULL) AS missing_subscribers
FROM yearly_trends;

SELECT
    year,
    COUNT(*) AS occurrences
FROM yearly_trends
GROUP BY year
HAVING COUNT(*) > 1;

SELECT
    SUM(total_videos < 0) AS negative_videos,
    SUM(avg_views < 0) AS negative_views,
    SUM(median_views < 0) AS negative_median_views,
    SUM(avg_likes < 0) AS negative_likes,
    SUM(avg_comments < 0) AS negative_comments,
    SUM(avg_engagement < 0) AS negative_engagement,
    SUM(avg_duration_sec < 0) AS negative_duration,
    SUM(avg_clickbait < 0) AS negative_clickbait,
    SUM(pct_verified < 0) AS negative_verified,
    SUM(avg_subscriber_count < 0) AS negative_subscribers
FROM yearly_trends;

SELECT
    SUM(total_videos = 0) AS zero_videos,
    SUM(avg_views = 0) AS zero_views,
    SUM(median_views = 0) AS zero_median_views,
    SUM(avg_likes = 0) AS zero_likes,
    SUM(avg_comments = 0) AS zero_comments,
    SUM(avg_engagement = 0) AS zero_engagement,
    SUM(avg_duration_sec = 0) AS zero_duration,
    SUM(avg_clickbait = 0) AS zero_clickbait,
    SUM(pct_verified = 0) AS zero_verified,
    SUM(avg_subscriber_count = 0) AS zero_subscribers
FROM yearly_trends;

SELECT *
FROM yearly_trends
WHERE pct_verified < 0
   OR pct_verified > 100
   OR avg_clickbait < 0
   OR avg_clickbait > 1;

SELECT *
FROM yearly_trends
WHERE year < 2020
   OR year > 2026;
   
SELECT
    MIN(avg_views) AS min_avg_views,
    MAX(avg_views) AS max_avg_views,
    MIN(median_views) AS min_median_views,
    MAX(median_views) AS max_median_views,
    MIN(avg_likes) AS min_avg_likes,
    MAX(avg_likes) AS max_avg_likes,
    MIN(avg_comments) AS min_avg_comments,
    MAX(avg_comments) AS max_avg_comments,
    MIN(avg_engagement) AS min_engagement,
    MAX(avg_engagement) AS max_engagement,
    MIN(avg_duration_sec) AS min_duration,
    MAX(avg_duration_sec) AS max_duration,
    MIN(avg_subscriber_count) AS min_subscribers,
    MAX(avg_subscriber_count) AS max_subscribers
FROM yearly_trends;

SELECT
    SUM(total_videos) AS yearly_video_total,
    (SELECT COUNT(*) FROM trending_videos) AS trending_video_total
FROM yearly_trends;


SELECT
    yt.year,
    yt.total_videos AS summary_count,
    COUNT(tv.video_id) AS actual_count
FROM yearly_trends yt
LEFT JOIN trending_videos tv
    ON yt.year = tv.year
GROUP BY yt.year, yt.total_videos
HAVING yt.total_videos <> COUNT(tv.video_id);


SELECT DISTINCT
    tv.year
FROM trending_videos tv
LEFT JOIN yearly_trends yt
    ON tv.year = yt.year
WHERE yt.year IS NULL;


SELECT *
FROM yearly_trends
WHERE avg_likes > avg_views;

SELECT
    SUM(total_videos) AS yearly_video_total,
    (SELECT COUNT(*) FROM trending_videos) AS trending_video_total
FROM yearly_trends;


SELECT
    yt.year,
    yt.total_videos AS summary_count,
    COUNT(tv.video_id) AS actual_count
FROM yearly_trends yt
LEFT JOIN trending_videos tv
    ON yt.year = tv.year
GROUP BY yt.year, yt.total_videos
HAVING yt.total_videos <> COUNT(tv.video_id);

SELECT DISTINCT tv.year
FROM trending_videos tv
LEFT JOIN yearly_trends yt
    ON tv.year = yt.year
WHERE yt.year IS NULL;


SELECT *
FROM yearly_trends
WHERE avg_likes > avg_views;


-- 1. Missing values
SELECT
    SUM(year IS NULL) AS missing_year,
    SUM(total_videos IS NULL) AS missing_total_videos,
    SUM(avg_views IS NULL) AS missing_avg_views,
    SUM(median_views IS NULL) AS missing_median_views,
    SUM(avg_likes IS NULL) AS missing_avg_likes,
    SUM(avg_comments IS NULL) AS missing_avg_comments,
    SUM(avg_engagement IS NULL) AS missing_avg_engagement,
    SUM(avg_duration_sec IS NULL) AS missing_avg_duration,
    SUM(avg_clickbait IS NULL) AS missing_avg_clickbait,
    SUM(pct_verified IS NULL) AS missing_pct_verified,
    SUM(avg_subscriber_count IS NULL) AS missing_avg_subscribers
FROM yearly_trends;

-- 2. Duplicate years
SELECT year, COUNT(*) AS occurrences
FROM yearly_trends
GROUP BY year
HAVING COUNT(*) > 1;

-- 3. Negative values
SELECT *
FROM yearly_trends
WHERE total_videos < 0 OR avg_views < 0 OR median_views < 0
   OR avg_likes < 0 OR avg_comments < 0 OR avg_engagement < 0
   OR avg_duration_sec < 0 OR avg_clickbait < 0
   OR pct_verified < 0 OR avg_subscriber_count < 0;

-- 4. Zero values
SELECT *
FROM yearly_trends
WHERE total_videos = 0 OR avg_views = 0 OR median_views = 0
   OR avg_likes = 0 OR avg_comments = 0 OR avg_engagement = 0
   OR avg_duration_sec = 0 OR avg_clickbait = 0
   OR pct_verified = 0 OR avg_subscriber_count = 0;

-- 5. Percentage and clickbait ranges
SELECT *
FROM yearly_trends
WHERE pct_verified NOT BETWEEN 0 AND 100
   OR avg_clickbait NOT BETWEEN 0 AND 1;

-- 6. Valid year range
SELECT *
FROM yearly_trends
WHERE year NOT BETWEEN 2020 AND 2026;



-- Trending videos table-- 
SELECT *
FROM trending_videos
LIMIT 10;

SELECT COUNT(*) AS total_records
FROM trending_videos;

DESCRIBE trending_videos;

-- Q1: Check missing values in important columns

SELECT
    COUNT(*) AS total_records,
    SUM(video_id IS NULL) AS missing_video_id,
    SUM(title IS NULL) AS missing_title,
    SUM(channel_name IS NULL) AS missing_channel,
    SUM(category IS NULL) AS missing_category,
    SUM(views IS NULL) AS missing_views,
    SUM(likes IS NULL) AS missing_likes,
    SUM(dislikes IS NULL) AS missing_dislikes,
    SUM(comments IS NULL) AS missing_comments,
    SUM(trending_date IS NULL) AS missing_trending_date,
    SUM(publish_date IS NULL) AS missing_publish_date
FROM trending_videos;

-- Q2: Identify duplicate records

SELECT
    video_id,
    trending_date,
    trending_country,
    COUNT(*) AS duplicate_count
FROM trending_videos
GROUP BY
    video_id,
    trending_date,
    trending_country
HAVING COUNT(*) > 1;

-- Q3: Identify records with negative engagement values

SELECT *
FROM trending_videos
WHERE
    views < 0
    OR likes < 0
    OR dislikes < 0
    OR comments < 0;
    
-- SELECT
--     publish_date,
--     trending_date
-- FROM trending_videos
-- LIMIT 10;

-- Q5: Identify videos published after their trending date

SELECT
    video_id,
    title,
    publish_date,
    trending_date
FROM trending_videos
WHERE STR_TO_DATE(publish_date, '%Y-%m-%d')
    > STR_TO_DATE(trending_date, '%Y-%m-%d');
    
    
-- Q6: Count records with zero engagement values

SELECT
    SUM(views = 0) AS zero_views,
    SUM(likes = 0) AS zero_likes,
    SUM(dislikes = 0) AS zero_dislikes,
    SUM(comments = 0) AS zero_comments
FROM trending_videos;

-- Q7: Identify invalid binary values

SELECT
    SUM(made_for_kids NOT IN (0,1)) AS invalid_made_for_kids,
    SUM(has_question_title NOT IN (0,1)) AS invalid_question_title,
    SUM(has_links_description NOT IN (0,1)) AS invalid_links,
    SUM(has_emoji_title NOT IN (0,1)) AS invalid_emoji,
    SUM(has_caps_title NOT IN (0,1)) AS invalid_caps,
    SUM(comments_enabled NOT IN (0,1)) AS invalid_comments_enabled,
    SUM(channel_verified NOT IN (0,1)) AS invalid_verified,
    SUM(caption_available NOT IN (0,1)) AS invalid_caption
FROM trending_videos;

-- Q8: Count unique videos

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT video_id) AS unique_videos
FROM trending_videos;

-- Q9: Check invalid date formats

SELECT
    SUM(STR_TO_DATE(publish_date, '%Y-%m-%d') IS NULL)
        AS invalid_publish_dates,
    SUM(STR_TO_DATE(trending_date, '%Y-%m-%d') IS NULL)
        AS invalid_trending_dates
FROM trending_videos;

-- Q11: Check missing values in remaining columns

SELECT
    COUNT(*) AS total_records,
    COUNT(tags) AS tags_present,
    COUNT(title_length) AS title_length_present,
    COUNT(tag_count) AS tag_count_present,
    COUNT(subscriber_count) AS subscribers_present,
    COUNT(month) AS month_present,
    COUNT(made_for_kids) AS kids_present,
    COUNT(likes) AS likes_present,
    COUNT(like_view_ratio_pct) AS like_ratio_present,
    COUNT(language) AS language_present,
    COUNT(has_question_title) AS question_title_present,
    COUNT(has_links_description) AS links_present,
    COUNT(has_emoji_title) AS emoji_present,
    COUNT(has_caps_title) AS caps_present,
    COUNT(engagement_score) AS engagement_present,
    COUNT(duration_seconds) AS duration_present,
    COUNT(dislikes) AS dislikes_present,
    COUNT(description_length) AS description_present,
    COUNT(days_to_trend) AS days_to_trend_present,
    COUNT(day_of_week) AS day_present,
    COUNT(comments_enabled) AS comments_enabled_present,
    COUNT(comments) AS comments_present,
    COUNT(comment_view_ratio_pct) AS comment_ratio_present,
    COUNT(clickbait_score) AS clickbait_present,
    COUNT(channel_verified) AS verified_present,
    COUNT(caption_available) AS caption_present
FROM trending_videos;

-- Q12: Identify invalid month values

SELECT *
FROM trending_videos
WHERE month NOT BETWEEN 1 AND 12;

-- Q13: Display all unique weekday values

SELECT DISTINCT day_of_week
FROM trending_videos;

/*
Q14: Identify records where the year column
does not match the publishing date year.
*/

SELECT
    video_id,
    publish_date,
    year
FROM trending_videos
WHERE year <> YEAR(
    STR_TO_DATE(publish_date, '%Y-%m-%d')
);



/*
Q15: Identify records where the month column
does not match the publishing date month.
*/

SELECT
    video_id,
    publish_date,
    month
FROM trending_videos
WHERE month <> MONTH(
    STR_TO_DATE(publish_date, '%Y-%m-%d')
);


/*
Q16: Identify records where day_of_week
does not match publish_date.
*/

SELECT
    video_id,
    publish_date,
    day_of_week,
    DAYNAME(STR_TO_DATE(publish_date, '%Y-%m-%d')) AS actual_day
FROM trending_videos
WHERE LOWER(day_of_week) <>
      LOWER(DAYNAME(STR_TO_DATE(publish_date, '%Y-%m-%d')));



/*
Q17: Identify records where title_length
does not match the actual title length.
*/

SELECT
    video_id,
    title,
    title_length,
    CHAR_LENGTH(title) AS actual_title_length
FROM trending_videos
WHERE title_length <> CHAR_LENGTH(title);
/*
DATA QUALITY FINDINGS:
- 321 records have mismatches between title_length
  and the actual title character count.
- Inspection indicates incorrectly encoded emoji
  characters in video titles.
*/

-- Q18:
SELECT
    video_id,
    tags,
    tag_count
FROM trending_videos
LIMIT 10;


SELECT COUNT(*) AS mismatch_count1
FROM trending_videos
WHERE tag_count <>
    (CHAR_LENGTH(tags) - CHAR_LENGTH(REPLACE(tags, '|', '')) + 1);
    
/*
DATA QUALITY FINDINGS:
- All records have accurate tag_count values.
- The stored tag counts match the actual number of
  pipe-separated tags.
*/


-- Q19:
SELECT COUNT(*) AS mismatch_count2
FROM trending_videos
WHERE days_to_trend <>
      DATEDIFF(
          STR_TO_DATE(trending_date, '%Y-%m-%d'),
          STR_TO_DATE(publish_date, '%Y-%m-%d')
      );

/*
DATA QUALITY FINDINGS:
- All days_to_trend values match the actual date difference.
*/


-- Q20:
SELECT
    COUNT(*) AS total_records,
    SUM(engagement_score IS NULL) AS null_values,
    SUM(engagement_score < 0) AS negative_values
FROM trending_videos;

/*
DATA QUALITY FINDINGS:
- No NULL engagement_score values.
- No negative engagement_score values.
*/

-- Q21:
SELECT
    MIN(engagement_score) AS minimum_score,
    MAX(engagement_score) AS maximum_score,
    AVG(engagement_score) AS average_score
FROM trending_videos;

SELECT COUNT(*) AS high_score_records
FROM trending_videos
WHERE engagement_score > 20;


/*
DATA QUALITY FINDINGS:
- Minimum engagement score: 0.3183.
- Maximum engagement score: 28.1824.
- Average engagement score: 7.58195.
- 41 records have scores above 20.
- No negative or NULL values were found.
*/
