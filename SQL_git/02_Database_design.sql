/*
ORIGINAL IMPORTED TABLES:
1. trending_videos
2. category_summary
3. country_summary
4. yearly_trends

CREATED FACT AND DIMENSION TABLES:
5. fact_trending_videos
6. dim_video
7. dim_channel
8. dim_category
9. dim_country

TOTAL TABLES: 9
*/

USE youtube_analytics;

CREATE TABLE dim_category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO dim_category (category_name)
SELECT DISTINCT category
FROM trending_videos;

SELECT * FROM dim_category;


CREATE TABLE dim_country (
    country_id INT AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO dim_country (country_name)
SELECT DISTINCT trending_country
FROM trending_videos;

SELECT * FROM dim_country;


CREATE TABLE dim_channel (
    channel_id INT AUTO_INCREMENT PRIMARY KEY,
    channel_name VARCHAR(255) NOT NULL UNIQUE,
    subscriber_count INT,
    channel_verified TINYINT
);

INSERT INTO dim_channel (
    channel_name,
    subscriber_count,
    channel_verified
)
SELECT
    channel_name,
    MAX(subscriber_count),
    MAX(channel_verified)
FROM trending_videos
GROUP BY channel_name;

SELECT *
FROM dim_channel;

CREATE TABLE dim_video (
    video_key INT AUTO_INCREMENT PRIMARY KEY,
    video_id VARCHAR(100) NOT NULL UNIQUE,
    title TEXT,
    tags TEXT,
    tag_count INT,
    publish_date DATE,
    language VARCHAR(50),
    duration_seconds INT,
    made_for_kids TINYINT,
    caption_available TINYINT
);

INSERT INTO dim_video (
    video_id,
    title,
    tags,
    tag_count,
    publish_date,
    language,
    duration_seconds,
    made_for_kids,
    caption_available
)
SELECT
    video_id,
    title,
    tags,
    tag_count,
    STR_TO_DATE(publish_date, '%Y-%m-%d'),
    language,
    duration_seconds,
    made_for_kids,
    caption_available
FROM trending_videos;

SELECT * FROM dim_video;


CREATE TABLE fact_trending_videos (
    fact_id INT AUTO_INCREMENT PRIMARY KEY,
    video_key INT NOT NULL,
    channel_id INT NOT NULL,
    category_id INT NOT NULL,
    country_id INT NOT NULL,

    trending_date DATE,
    year INT,
    views INT,
    likes INT,
    dislikes INT,
    comments INT,
    engagement_score DOUBLE,
    like_view_ratio_pct DOUBLE,
    comment_view_ratio_pct DOUBLE,
    days_to_trend INT,

    FOREIGN KEY (video_key) REFERENCES dim_video(video_key),
    FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id),
    FOREIGN KEY (category_id) REFERENCES dim_category(category_id),
    FOREIGN KEY (country_id) REFERENCES dim_country(country_id)
);

INSERT INTO fact_trending_videos (
    video_key,
    channel_id,
    category_id,
    country_id,
    trending_date,
    year,
    views,
    likes,
    dislikes,
    comments,
    engagement_score,
    like_view_ratio_pct,
    comment_view_ratio_pct,
    days_to_trend
)
SELECT
    dv.video_key,
    dc.channel_id,
    dcat.category_id,
    dco.country_id,
    STR_TO_DATE(tv.trending_date, '%Y-%m-%d'),
    tv.year,
    tv.views,
    tv.likes,
    tv.dislikes,
    tv.comments,
    tv.engagement_score,
    tv.like_view_ratio_pct,
    tv.comment_view_ratio_pct,
    tv.days_to_trend
FROM trending_videos tv
JOIN dim_video dv
    ON tv.video_id = dv.video_id
JOIN dim_channel dc
    ON tv.channel_name = dc.channel_name
JOIN dim_category dcat
    ON tv.category = dcat.category_name
JOIN dim_country dco
    ON tv.trending_country = dco.country_name;
    
SELECT * FROM fact_trending_videos;

SELECT
    f.fact_id,
    v.video_id,
    c.channel_name,
    cat.category_name,
    co.country_name,
    f.views,
    f.likes,
    f.comments
FROM fact_trending_videos f
JOIN dim_video v
    ON f.video_key = v.video_key
JOIN dim_channel c
    ON f.channel_id = c.channel_id
JOIN dim_category cat
    ON f.category_id = cat.category_id
JOIN dim_country co
    ON f.country_id = co.country_id
LIMIT 10;



-- VERIFICATION

-- SELECT COUNT(*) AS unmatched_records
-- FROM fact_trending_videos f
-- LEFT JOIN dim_video v
--     ON f.video_key = v.video_key
-- LEFT JOIN dim_channel c
--     ON f.channel_id = c.channel_id
-- LEFT JOIN dim_category cat
--     ON f.category_id = cat.category_id
-- LEFT JOIN dim_country co
--     ON f.country_id = co.country_id
-- WHERE v.video_key IS NULL
--    OR c.channel_id IS NULL
--    OR cat.category_id IS NULL
--    OR co.country_id IS NULL;

-- Foreign key relationship validation
-- Result: 0 unmatched records.
-- All 10,000 fact records successfully match their
-- corresponding video, channel, category and country.

-- SELECT 'dim_category' AS table_name, COUNT(*) AS total_records
-- FROM dim_category

-- UNION ALL

-- SELECT 'dim_country', COUNT(*)
-- FROM dim_country

-- UNION ALL

-- SELECT 'dim_channel', COUNT(*)
-- FROM dim_channel

-- UNION ALL

-- SELECT 'dim_video', COUNT(*)
-- FROM dim_video

-- UNION ALL

-- SELECT 'fact_trending_videos', COUNT(*)
-- FROM fact_trending_videos;

/*
KEY FINDINGS:
- All five newly created tables contain the expected
  number of records.
- 17 categories, 23 countries and 895 channels verified.
- 10,000 videos successfully stored in dim_video.
- 10,000 records successfully stored in fact_trending_videos.
*/

-- TABLES

SELECT * FROM dim_category;
SELECT * FROM dim_country;
SELECT * FROM dim_channel;
SELECT * FROM dim_video;
SELECT * FROM fact_trending_videos;

-- VIVA
SELECT
    YEAR(trending_date) AS year,
    SUM(dislikes) AS total_dislikes
FROM fact_trending_videos
GROUP BY Year(trending_date)
ORDER BY year;

