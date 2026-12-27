
/*
========================================================
PROJECT: YOUTUBE TRENDING VIDEOS & AUDIENCE ENGAGEMENT
========================================================

PROJECT OVERVIEW:

Analyze YouTube trending video data to understand
video popularity, channel performance and audience
engagement patterns.

The project uses MySQL to clean, organize, manage and
analyze the dataset through relational database design
and SQL queries.

OBJECTIVE:

1. Identify trends in video popularity.
2. Analyze audience engagement through views, likes,
   dislikes and comments.
3. Compare video performance across categories.
4. Analyze channel performance and subscriber counts.
5. Identify countries with higher trending video activity.
6. Explore publishing dates and trending patterns.

DATASET:
- Total records: 10,000.
- Total 17 categories.
- Total 23 countries.
- Total 7 years (2020–2026).

DATABASE:
youtube_analytics

TOOLS:
MySQL and MySQL Workbench

TABLES USED:
1. fact_trending_videos
2. dim_video
3. dim_channel
4. dim_category
5. dim_country

ANALYSIS AREAS:
1. Video Performance
2. Category Analysis
3. Channel Performance
4. Country Analysis
5. Audience Engagement
6. Yearly Trends

========================================================
*/

/*
Q1. Which 10 videos received the highest number of views?

Q2. Which categories generate the highest total views?

Q3. Which channels have the highest total views?

Q4. Which countries have the highest total views?

Q5. Which categories perform best in each country?

Q6. Which categories have the highest average engagement?

Q7. Do verified channels receive higher average engagement
    than non-verified channels?

Q8. How does video duration relate to average views
    and engagement?

Q9. Which channels have the highest average engagement?

Q10. Which categories have the highest average
     likes-to-views ratio?
*/


-- ANALYSIS

/*
========================================================
Q1. Which 10 videos received the highest number of views?
========================================================
*/

SELECT
    v.video_id,
    v.title,
    f.views,
    c.channel_name,
    cat.category_name,
    co.country_name
FROM fact_trending_videos f
JOIN dim_video v
    ON f.video_key = v.video_key
JOIN dim_channel c
    ON f.channel_id = c.channel_id
JOIN dim_category cat
    ON f.category_id = cat.category_id
JOIN dim_country co
    ON f.country_id = co.country_id
ORDER BY f.views DESC
LIMIT 10;

/*
========================================================
Q1. Which 10 videos received the highest number of views?
========================================================

SYNTAX:
*/

SELECT
    v.video_id,
    v.title,
    f.views,
    c.channel_name,
    cat.category_name,
    co.country_name
FROM fact_trending_videos f
JOIN dim_video v
    ON f.video_key = v.video_key
JOIN dim_channel c
    ON f.channel_id = c.channel_id
JOIN dim_category cat
    ON f.category_id = cat.category_id
JOIN dim_country co
    ON f.country_id = co.country_id
ORDER BY f.views DESC
LIMIT 10;

/*
KEY INSIGHTS:
1. Kai Cenat's Minecraft video ranked first with
   2 billion views.
2. Ronaldo's football video ranked second with
   approximately 1.29 billion views.
3. Gaming, Sports and Entertainment appear multiple
   times among the top 10 videos.
4. The top 10 videos have view counts ranging from
   approximately 372 million to 2 billion.
5. The results show strong viewership across different
   content categories and countries.

RECOMMENDATIONS:
1. Study successful gaming and sports content strategies.
2. Analyze popular video formats and audience interests.
3. Explore high-performing content categories when
   planning future video content.

========================================================
*/


/*
========================================================
Q2. Which categories generate the highest total views?
========================================================
*/

SELECT
    cat.category_name,
    SUM(f.views) AS total_views,
    COUNT(*) AS total_videos,
    ROUND(AVG(f.views), 2) AS avg_views
FROM fact_trending_videos f
JOIN dim_category cat
    ON f.category_id = cat.category_id
GROUP BY cat.category_name
ORDER BY total_views DESC;


/*
========================================================
Q2. Which categories generate the highest total views?
========================================================

SYNTAX:
*/

SELECT
    cat.category_name,
    SUM(f.views) AS total_views,
    COUNT(*) AS total_videos,
    ROUND(AVG(f.views), 2) AS avg_views
FROM fact_trending_videos f
JOIN dim_category cat
    ON f.category_id = cat.category_id
GROUP BY cat.category_name
ORDER BY total_views DESC;

/*
KEY INSIGHTS:

1. Entertainment ranks first with approximately
   4.60 billion total views.

2. Gaming ranks second with approximately
   4.28 billion total views.

3. Sports has the highest average views per video,
   approximately 4.65 million.

4. Music has the highest number of videos (1,413),
   but its average views per video are approximately
   2.53 million.

5. Shows has a high average of approximately
   4.63 million views despite having only 207 videos.

RECOMMENDATIONS:

1. Entertainment and Gaming offer strong overall
   viewership and deserve attention from content creators.

2. Sports content is worth exploring because of its
   high average views per video.

3. Music creators should focus on improving individual
   video performance rather than relying only on
   a high number of uploads.

4. Smaller categories such as Shows should not be
   overlooked because they can achieve high average
   views per video.

========================================================
*/



/*
========================================================
Q3. Which 10 YouTube channels have the highest total views?
========================================================
*/

SELECT
    c.channel_name,
    COUNT(*) AS total_videos,
    SUM(f.views) AS total_views,
    ROUND(AVG(f.views), 2) AS avg_views
FROM fact_trending_videos f
JOIN dim_channel c
    ON f.channel_id = c.channel_id
GROUP BY c.channel_name
ORDER BY total_views DESC
LIMIT 10;


/*
KEY INSIGHTS:

1. DarkNetwork ranks first with approximately
   2.00 billion total views across 11 videos.

2. SunHub ranks second with approximately
   1.29 billion total views across 11 videos.

3. WildNetwork ranks third with approximately
   1.05 billion total views across 14 videos.

4. DarkNetwork has the highest average views per video,
   approximately 182 million.

5. GlobalExplains achieved approximately 520 million
   total views with only 7 videos.

RECOMMENDATIONS:

1. Study the content strategies of high-performing
   channels such as DarkNetwork and SunHub.

2. Analyze how channels like GlobalExplains achieve
   high viewership with fewer trending video records.

3. Focus on improving individual video performance
   rather than simply increasing upload frequency.

========================================================
*/



/*
========================================================
Q4. Which countries have the highest total video views?
========================================================
*/

SELECT
    co.country_name,
    COUNT(*) AS total_videos,
    SUM(f.views) AS total_views,
    ROUND(AVG(f.views), 2) AS avg_views
FROM fact_trending_videos f
JOIN dim_country co
    ON f.country_id = co.country_id
GROUP BY co.country_name
ORDER BY total_views DESC;

/*
KEY INSIGHTS:

1. The US ranks first with approximately 6.14 billion
   total views across 2,584 video records.

2. India ranks second with approximately 5.99 billion
   total views across 1,478 video records.

3. Russia has the highest average views per video,
   approximately 8.40 million.

4. Turkey ranks second in average views per video,
   with approximately 8.00 million.

5. The US has the highest number of trending video
   records, while India achieves higher average views
   per video than the US.

RECOMMENDATIONS:

1. Study content trends in the US and India because
   both generate high overall viewership.

2. Investigate audience preferences in Russia and
   Turkey to understand their high average views.

3. Consider country-specific content strategies
   instead of using the same approach across all markets.

========================================================
*/



/*
========================================================
Q5. Which video categories perform best in each country?
========================================================
*/

SELECT
    co.country_name,
    cat.category_name,
    COUNT(*) AS total_videos,
    SUM(f.views) AS total_views,
    ROUND(AVG(f.views), 2) AS avg_views
FROM fact_trending_videos f
JOIN dim_country co
    ON f.country_id = co.country_id
JOIN dim_category cat
    ON f.category_id = cat.category_id
GROUP BY
    co.country_name,
    cat.category_name
ORDER BY
    co.country_name,
    total_views DESC;

/*
KEY INSIGHTS:

1. Gaming leads in India with approximately
   2.55 billion total views.

2. Sports leads in Turkey (1.30 billion) and
   Russia (752 million).

3. Music leads in the US with approximately
   1.04 billion total views.

4. Entertainment leads in Brazil with approximately
   1.29 billion total views.

5. People & Blogs leads in Thailand with approximately
   609 million total views.

6. The leading categories vary across countries,
   showing different content performance patterns
   in the dataset.

7. Other leading categories include:
   - Gaming: Argentina and Japan.
   - Comedy: Canada.
   - Music: Colombia, Indonesia, Saudi Arabia
     and Vietnam.
   - News & Politics: Germany and Philippines.
   - Science & Technology: United Kingdom.
   - Film & Animation: France and Pakistan.
   - Autos & Vehicles: Nigeria.
   - Entertainment: Australia, South Korea and Mexico.
   - People & Blogs: Egypt.

RECOMMENDATIONS:

1. YouTube creators should research the leading
   content categories in their target countries
   before planning their content.

2. Creators targeting India should explore gaming
   content, while those targeting the US may study
   successful music content.

3. International creators should adapt their content
   strategies to regional audience interests rather
   than following a single global strategy.

4. Channel managers should investigate both total
   views and average views before choosing a category.

========================================================
*/


/*
========================================================
Q6. Which video categories have the highest average engagement?
========================================================
*/

SELECT
    cat.category_name,
    COUNT(*) AS total_videos,
    ROUND(AVG(f.engagement_score), 2) AS avg_engagement
FROM fact_trending_videos f
JOIN dim_category cat
    ON f.category_id = cat.category_id
GROUP BY cat.category_name
ORDER BY avg_engagement DESC;

/*
KEY INSIGHTS:
1. Autos & Vehicles has the highest average engagement score
   at 7.87, based on 295 video records.

2. Science & Technology ranks second with an average
   engagement score of 7.74.

3. Music ranks third with 7.70 and has the highest
   number of video records (1,413).

4. Gaming has an average engagement score of 7.60
   across 1,000 video records.

5. Shows has the lowest average engagement score
   at 7.13.

6. Engagement scores are relatively close across categories,
   ranging from 7.13 to 7.87.


RECOMMENDATIONS:
1. YouTube creators in Autos & Vehicles can study the
   engagement patterns of successful videos in their category.

2. Science & Technology creators can examine content formats
   that encourage stronger audience interaction.

3. Music creators should focus on maintaining engagement
   while managing their high volume of trending videos.

4. Creators in lower-scoring categories, such as Shows,
   should review audience feedback and experiment with
   more engaging content formats.

5. Channel managers should consider both average engagement
   and the number of video records before making decisions.

*/


/*
========================================================
Q7. Do verified channels receive higher average engagement?
========================================================
*/

SELECT
    CASE
        WHEN c.channel_verified = 1 THEN 'Verified'
        ELSE 'Not Verified'
    END AS verification_status,
    COUNT(*) AS total_videos,
    ROUND(AVG(f.engagement_score), 2) AS avg_engagement,
    ROUND(AVG(f.views), 2) AS avg_views
FROM fact_trending_videos f
JOIN dim_channel c
    ON f.channel_id = c.channel_id
GROUP BY c.channel_verified
ORDER BY avg_engagement DESC;

/*
KEY INSIGHTS:

1. Verified channels account for 9,977 video records,
   while non-verified channels account for only 23.

2. Non-verified channels have a higher average engagement
   score of 8.95 compared with 7.58 for verified channels.

3. Verified channels have a much higher average view count
   of approximately 3.12 million, compared with approximately
   302,000 for non-verified channels.

4. The non-verified group has a very small sample size
   of only 23 records, so its higher engagement score
   should be interpreted cautiously.

5. Verification status alone does not establish that
   a channel will receive higher audience engagement.


RECOMMENDATIONS:

1. YouTube creators should focus on content quality and
   audience interaction rather than relying on channel
   verification to improve engagement.

2. Non-verified creators can use this analysis to recognize
   that verification is not a requirement for achieving
   audience engagement.

3. Channel managers should evaluate engagement and views
   separately when measuring channel performance.

4. Avoid drawing strong conclusions about non-verified
   channels because the dataset contains only 23 records
   in that group.

*/


/*
========================================================
Q8. Which video duration group receives the highest
    average views?
========================================================
*/

SELECT
    CASE
        WHEN v.duration_seconds < 180 THEN 'Short'
        WHEN v.duration_seconds <= 600 THEN 'Medium'
        ELSE 'Long'
    END AS duration_group,
    COUNT(*) AS total_videos,
    ROUND(AVG(f.views), 2) AS avg_views,
    ROUND(AVG(f.engagement_score), 2) AS avg_engagement
FROM fact_trending_videos f
JOIN dim_video v
    ON f.video_key = v.video_key
GROUP BY duration_group
ORDER BY avg_views DESC;

/*
KEY INSIGHTS:

1. Long videos have the highest average views at approximately
   3.61 million per video, across 3,962 records.

2. Medium videos rank second with approximately 2.91 million
   average views across 4,686 records.

3. Short videos have the lowest average views at approximately
   2.39 million across 1,352 records.

4. Medium videos have the highest average engagement score
   of 7.62, slightly above long videos at 7.57.

5. The results suggest that longer videos receive more average
   views in this dataset, while medium videos have slightly
   higher average engagement.


RECOMMENDATIONS:

1. Creators can explore long-form content to understand
   what drives higher average views.

2. Creators should consider medium-length videos when
   aiming to encourage audience engagement.

3. Avoid assuming that longer videos always perform better.
   Content quality, topic and audience interest also matter.

4. Channel managers should evaluate both views and engagement
   instead of judging performance using video duration alone.

*/


/*
========================================================
Q9. Which 10 channels have the highest average engagement?
========================================================
*/

SELECT
    c.channel_name,
    COUNT(*) AS total_videos,
    ROUND(AVG(f.engagement_score), 2) AS avg_engagement,
    ROUND(AVG(f.views), 2) AS avg_views
FROM fact_trending_videos f
JOIN dim_channel c
    ON f.channel_id = c.channel_id
GROUP BY c.channel_name
HAVING COUNT(*) >= 5
ORDER BY avg_engagement DESC
LIMIT 10;

/*
KEY INSIGHTS:

1. TeamShorts ranks first with an average engagement score
   of 12.46 across 7 video records.

2. CoolShow ranks second with 11.34, followed by
   BestCentral with 11.07.

3. TeamShorts has the highest average engagement but
   relatively low average views of approximately 349K.

4. MaxNetwork has the highest average views among the
   top 10 channels, at approximately 38.84 million,
   with an average engagement score of 10.81.

5. The results show that high average engagement does
   not necessarily mean high average views.

6. All selected channels have at least 5 video records,
   but their sample sizes are still relatively small.


RECOMMENDATIONS:

1. YouTube creators should study channels such as
   TeamShorts to understand strategies that encourage
   audience engagement.

2. Creators aiming for higher views can examine the
   content performance of channels such as MaxNetwork.

3. Channel managers should track views and engagement
   separately because they measure different aspects
   of video performance.

4. Creators should avoid copying another channel's
   strategy without considering their own audience
   and content category.

*/


/*
========================================================
Q10. Which categories have the highest average
     likes-to-views ratio?
========================================================
*/

SELECT
    cat.category_name,
    COUNT(*) AS total_videos,
    ROUND(AVG(f.like_view_ratio_pct), 2) AS avg_like_ratio
FROM fact_trending_videos f
JOIN dim_category cat
    ON f.category_id = cat.category_id
GROUP BY cat.category_name
ORDER BY avg_like_ratio DESC;

/*
KEY INSIGHTS:

1. Autos & Vehicles has the highest average like-to-view
   ratio at 5.99%, across 295 video records.

2. Music ranks second at 5.73%, with the highest number
   of video records (1,413).

3. Education ranks third at 5.68%.

4. Nonprofits & Activism has the lowest average ratio
   at 5.31%.

5. The difference between the highest and lowest
   categories is only 0.68 percentage points.

6. Autos & Vehicles performs well in both average
   engagement score (7.87) and average like ratio (5.99%).


RECOMMENDATIONS:

1. Creators in Autos & Vehicles can study successful
   content formats that encourage viewers to like videos.

2. Music and Education creators can examine ways to
   maintain strong audience appreciation.

3. Creators in lower-ranking categories can experiment
   with content formats and calls to action that encourage
   genuine audience interaction.

4. Channel managers should compare like ratios alongside
   views and engagement scores for a broader performance
   assessment.

*/