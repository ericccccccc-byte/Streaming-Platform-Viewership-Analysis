-- ============================================================
-- Project: Movie & Streaming Platform Viewership Analysis
-- Tool: MySQL
-- Description: Analysing streaming platform content performance,
--              viewer engagement, and genre trends using SQL.
-- ============================================================


-- ============================================================
-- SECTION 1: CREATE TABLES & INSERT DATA
-- ============================================================

CREATE DATABASE IF NOT EXISTS streaming_db;
USE streaming_db;

-- Content Table
CREATE TABLE content (
    content_id      INT PRIMARY KEY,
    title           VARCHAR(100),
    genre           VARCHAR(30),
    content_type    VARCHAR(10),   -- Movie / Series
    release_year    INT,
    avg_rating      DECIMAL(3,1),
    duration_mins   INT            -- for series: avg episode length
);

INSERT INTO content VALUES
(1,  'Dark Signal',         'Thriller',    'Movie',  2021, 8.2, 112),
(2,  'The Last Kingdom',    'Drama',       'Series', 2020, 8.7,  55),
(3,  'Neon Nights',         'Sci-Fi',      'Movie',  2022, 7.4,  98),
(4,  'Broken Compass',      'Drama',       'Movie',  2021, 7.9, 105),
(5,  'Wild Circuit',        'Action',      'Series', 2023, 8.1,  42),
(6,  'The Hollow Men',      'Thriller',    'Series', 2022, 7.6,  48),
(7,  'Orbit Zero',          'Sci-Fi',      'Movie',  2020, 8.5, 124),
(8,  'Sunken City',         'Drama',       'Movie',  2023, 7.2,  94),
(9,  'Iron Skies',          'Action',      'Movie',  2021, 7.8, 108),
(10, 'Cold Meridian',       'Thriller',    'Movie',  2022, 8.0, 116),
(11, 'Echo Chamber',        'Sci-Fi',      'Series', 2023, 8.3,  45),
(12, 'The Red Curtain',     'Drama',       'Series', 2020, 9.1,  52),
(13, 'Afterburn',           'Action',      'Movie',  2022, 7.5, 101),
(14, 'Pale River',          'Thriller',    'Series', 2021, 7.9,  50),
(15, 'Gravity Line',        'Sci-Fi',      'Movie',  2023, 8.6, 118),
(16, 'House of Wolves',     'Drama',       'Movie',  2020, 8.3, 132),
(17, 'Strike Protocol',     'Action',      'Series', 2022, 7.7,  40),
(18, 'Mirror Syndrome',     'Thriller',    'Movie',  2023, 8.1, 109),
(19, 'Binary Dawn',         'Sci-Fi',      'Series', 2021, 7.8,  47),
(20, 'The Quiet Storm',     'Drama',       'Movie',  2022, 8.8, 127),
(21, 'Flashpoint',          'Action',      'Movie',  2020, 7.6,  96),
(22, 'Shadowline',          'Thriller',    'Series', 2023, 8.4,  53),
(23, 'Pulse Horizon',       'Sci-Fi',      'Movie',  2022, 7.3, 103),
(24, 'Ember Falls',         'Drama',       'Series', 2021, 8.0,  49),
(25, 'Black Vector',        'Action',      'Movie',  2023, 8.2, 115),
(26, 'The Silent Grid',     'Sci-Fi',      'Series', 2020, 8.9,  58),
(27, 'Open Season',         'Action',      'Series', 2021, 7.4,  44),
(28, 'Crimson Tide Rising', 'Thriller',    'Movie',  2020, 7.7, 121),
(29, 'Last Signal',         'Drama',       'Movie',  2023, 8.5, 138),
(30, 'Fracture Point',      'Sci-Fi',      'Movie',  2021, 8.0, 107);


-- Viewing Logs Table
CREATE TABLE viewing_logs (
    log_id        INT PRIMARY KEY,
    user_id       VARCHAR(10),
    content_id    INT,
    watch_date    DATE,
    watch_mins    INT,         -- actual minutes watched in this session
    completed     TINYINT(1), -- 1 = finished, 0 = dropped
    FOREIGN KEY (content_id) REFERENCES content(content_id)
);

INSERT INTO viewing_logs VALUES
(1,  'U001', 7,  '2024-01-04', 124, 1),
(2,  'U002', 12, '2024-01-06',  52, 1),
(3,  'U003', 1,  '2024-01-09', 112, 1),
(4,  'U004', 15, '2024-01-11', 118, 1),
(5,  'U005', 20, '2024-01-14', 127, 1),
(6,  'U001', 12, '2024-01-17',  52, 1),
(7,  'U006', 26, '2024-01-19',  58, 1),
(8,  'U007', 3,  '2024-01-22',  60, 0),
(9,  'U008', 2,  '2024-01-25',  55, 1),
(10, 'U009', 11, '2024-01-28',  45, 1),
(11, 'U010', 7,  '2024-02-02', 124, 1),
(12, 'U002', 20, '2024-02-05', 127, 1),
(13, 'U003', 26, '2024-02-07',  58, 1),
(14, 'U004', 12, '2024-02-10',  52, 1),
(15, 'U005', 15, '2024-02-13', 118, 1),
(16, 'U006', 1,  '2024-02-16',  80, 0),
(17, 'U007', 22, '2024-02-19',  53, 1),
(18, 'U008', 29, '2024-02-22', 138, 1),
(19, 'U009', 5,  '2024-02-25',  42, 1),
(20, 'U010', 16, '2024-02-28', 132, 1),
(21, 'U001', 15, '2024-03-03', 118, 1),
(22, 'U002', 7,  '2024-03-06', 124, 1),
(23, 'U003', 12, '2024-03-08',  52, 1),
(24, 'U004', 20, '2024-03-11', 127, 1),
(25, 'U005', 26, '2024-03-14',  58, 1),
(26, 'U006', 29, '2024-03-17', 138, 1),
(27, 'U007', 11, '2024-03-20',  45, 1),
(28, 'U008', 18, '2024-03-23', 109, 1),
(29, 'U009', 25, '2024-03-26', 115, 1),
(30, 'U010', 4,  '2024-03-29', 105, 1),
(31, 'U001', 29, '2024-04-02', 138, 1),
(32, 'U002', 26, '2024-04-05',  58, 1),
(33, 'U003', 20, '2024-04-08', 100, 0),
(34, 'U004', 7,  '2024-04-11', 124, 1),
(35, 'U005', 12, '2024-04-14',  52, 1),
(36, 'U006', 15, '2024-04-17', 118, 1),
(37, 'U007', 10, '2024-04-20', 116, 1),
(38, 'U008', 26, '2024-04-23',  58, 1),
(39, 'U009', 22, '2024-04-26',  53, 1),
(40, 'U010', 29, '2024-04-29', 138, 1),
(41, 'U001', 26, '2024-05-03',  58, 1),
(42, 'U002', 15, '2024-05-06', 118, 1),
(43, 'U003', 7,  '2024-05-09', 124, 1),
(44, 'U004', 29, '2024-05-12', 138, 1),
(45, 'U005', 20, '2024-05-15', 127, 1),
(46, 'U006', 12, '2024-05-18',  52, 1),
(47, 'U007', 25, '2024-05-21', 115, 1),
(48, 'U008', 15, '2024-05-24', 118, 1),
(49, 'U009', 7,  '2024-05-27', 124, 1),
(50, 'U010', 11, '2024-05-30',  45, 1);


-- ============================================================
-- SECTION 2: BASIC EXPLORATION
-- ============================================================

-- Q1: All content sorted by rating
SELECT title, genre, content_type, release_year, avg_rating
FROM content
ORDER BY avg_rating DESC;

-- Q2: All viewing logs with content details
SELECT
    vl.log_id,
    vl.user_id,
    c.title,
    c.genre,
    vl.watch_date,
    vl.watch_mins,
    vl.completed
FROM viewing_logs vl
JOIN content c ON vl.content_id = c.content_id
ORDER BY vl.watch_date;

-- Q3: Content released in 2023
SELECT title, genre, content_type, avg_rating
FROM content
WHERE release_year = 2023
ORDER BY avg_rating DESC;

-- Q4: Sessions where viewer did not complete the content
SELECT
    vl.user_id,
    c.title,
    c.genre,
    vl.watch_mins,
    c.duration_mins,
    vl.watch_date
FROM viewing_logs vl
JOIN content c ON vl.content_id = c.content_id
WHERE vl.completed = 0
ORDER BY vl.watch_date;


-- ============================================================
-- SECTION 3: AGGREGATIONS
-- ============================================================

-- Q5: Total watch time and view count per genre
SELECT
    c.genre,
    COUNT(vl.log_id)           AS total_views,
    SUM(vl.watch_mins)         AS total_watch_mins,
    ROUND(SUM(vl.watch_mins) / 60.0, 1) AS total_watch_hours,
    ROUND(AVG(c.avg_rating), 2) AS avg_rating
FROM viewing_logs vl
JOIN content c ON vl.content_id = c.content_id
GROUP BY c.genre
ORDER BY total_watch_hours DESC;

-- Q6: Most watched titles by total views
SELECT
    c.title,
    c.genre,
    c.avg_rating,
    COUNT(vl.log_id)   AS total_views,
    SUM(vl.watch_mins) AS total_watch_mins
FROM viewing_logs vl
JOIN content c ON vl.content_id = c.content_id
GROUP BY c.content_id, c.title, c.genre, c.avg_rating
ORDER BY total_views DESC
LIMIT 10;

-- Q7: Monthly viewership trend
SELECT
    DATE_FORMAT(watch_date, '%b %Y') AS month,
    COUNT(log_id)                     AS total_views,
    SUM(watch_mins)                   AS total_watch_mins,
    ROUND(SUM(watch_mins)/60.0, 1)   AS total_watch_hours
FROM viewing_logs
GROUP BY DATE_FORMAT(watch_date, '%Y-%m'),
         DATE_FORMAT(watch_date, '%b %Y')
ORDER BY DATE_FORMAT(watch_date, '%Y-%m');

-- Q8: Completion rate by genre
SELECT
    c.genre,
    COUNT(vl.log_id)                             AS total_views,
    SUM(vl.completed)                            AS completed_views,
    ROUND(SUM(vl.completed) / COUNT(vl.log_id) * 100, 1) AS completion_rate_pct
FROM viewing_logs vl
JOIN content c ON vl.content_id = c.content_id
GROUP BY c.genre
ORDER BY completion_rate_pct DESC;

-- Q9: Most active users by total watch time
SELECT
    user_id,
    COUNT(log_id)                    AS total_sessions,
    SUM(watch_mins)                  AS total_watch_mins,
    ROUND(SUM(watch_mins)/60.0, 1)  AS total_watch_hours
FROM viewing_logs
GROUP BY user_id
ORDER BY total_watch_hours DESC;


-- ============================================================
-- SECTION 4: SUBQUERIES
-- ============================================================

-- Q10: Genre with highest average rating
SELECT genre, avg_rating
FROM (
    SELECT genre, ROUND(AVG(avg_rating), 2) AS avg_rating
    FROM content
    GROUP BY genre
) AS genre_ratings
ORDER BY avg_rating DESC
LIMIT 1;

-- Q11: Titles with above-average ratings
SELECT title, genre, avg_rating
FROM content
WHERE avg_rating > (SELECT AVG(avg_rating) FROM content)
ORDER BY avg_rating DESC;

-- Q12: Users who watched more than the average number of sessions
SELECT user_id, total_sessions
FROM (
    SELECT user_id, COUNT(log_id) AS total_sessions
    FROM viewing_logs
    GROUP BY user_id
) AS user_sessions
WHERE total_sessions > (
    SELECT AVG(session_count)
    FROM (
        SELECT COUNT(log_id) AS session_count
        FROM viewing_logs
        GROUP BY user_id
    ) AS avg_sessions
)
ORDER BY total_sessions DESC;


-- ============================================================
-- SECTION 5: WINDOW FUNCTIONS
-- ============================================================

-- Q13: Rank titles by total views within each genre
SELECT
    c.genre,
    c.title,
    COUNT(vl.log_id) AS total_views,
    RANK() OVER (
        PARTITION BY c.genre
        ORDER BY COUNT(vl.log_id) DESC
    ) AS genre_rank
FROM viewing_logs vl
JOIN content c ON vl.content_id = c.content_id
GROUP BY c.genre, c.content_id, c.title
ORDER BY c.genre, genre_rank;

-- Q14: Running total of watch hours across months
SELECT
    DATE_FORMAT(watch_date, '%b %Y')             AS month,
    ROUND(SUM(watch_mins)/60.0, 1)              AS monthly_hours,
    ROUND(SUM(SUM(watch_mins)/60.0) OVER (
        ORDER BY DATE_FORMAT(watch_date, '%Y-%m')
    ), 1)                                        AS running_total_hours
FROM viewing_logs
GROUP BY DATE_FORMAT(watch_date, '%Y-%m'),
         DATE_FORMAT(watch_date, '%b %Y')
ORDER BY DATE_FORMAT(watch_date, '%Y-%m');


-- ============================================================
-- SECTION 6: VIEW FOR POWER BI
-- ============================================================

-- Create a flat view combining all key fields
-- Import this into Power BI as the data source

CREATE OR REPLACE VIEW vw_streaming_dashboard AS
SELECT
    vl.log_id,
    vl.user_id,
    c.content_id,
    c.title,
    c.genre,
    c.content_type,
    c.release_year,
    c.avg_rating,
    c.duration_mins,
    vl.watch_date,
    MONTH(vl.watch_date)                        AS watch_month,
    MONTHNAME(vl.watch_date)                    AS month_name,
    YEAR(vl.watch_date)                         AS watch_year,
    vl.watch_mins,
    ROUND(vl.watch_mins / 60.0, 2)             AS watch_hours,
    vl.completed,
    CASE WHEN vl.completed = 1
         THEN 'Completed' ELSE 'Dropped' END    AS completion_status
FROM viewing_logs vl
JOIN content c ON vl.content_id = c.content_id;

-- Preview the view
SELECT * FROM vw_streaming_dashboard
ORDER BY watch_date;
