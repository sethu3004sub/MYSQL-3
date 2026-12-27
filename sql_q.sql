CREATE DATABASE neuralhub;
USE neuralhub;

-- 1. USERS TABLE
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    country VARCHAR(30),
    signup_date DATE,
    plan VARCHAR(20)
);

-- 2. MODELS TABLE
CREATE TABLE models (
    model_id INT PRIMARY KEY,
    model_name VARCHAR(50),
    provider VARCHAR(30),
    model_type VARCHAR(20),
    context_window INT,
    cost_per_1k_tokens DECIMAL(8,5),
    release_date DATE
);

-- 3. API REQUESTS TABLE
CREATE TABLE api_requests (
    request_id INT PRIMARY KEY,
    user_id INT,
    model_id INT,
    request_ts TIMESTAMP,
    prompt_tokens INT,
    completion_tokens INT,
    latency_ms INT,
    status VARCHAR(10),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (model_id) REFERENCES models(model_id)
);

-- 4. DATASETS TABLE
CREATE TABLE datasets (
    dataset_id INT PRIMARY KEY,
    owner_id INT,
    name VARCHAR(60),
    domain VARCHAR(30),
    rows_count INT,
    created_at DATE,
    FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

-- 5. EXPERIMENTS TABLE
CREATE TABLE experiments (
    experiment_id INT PRIMARY KEY,
    user_id INT,
    model_id INT,
    dataset_id INT,
    started_at DATE,
    accuracy DECIMAL(4,3),
    f1_score DECIMAL(4,3),
    status VARCHAR(12),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (model_id) REFERENCES models(model_id),
    FOREIGN KEY (dataset_id) REFERENCES datasets(dataset_id)
);

-- 6. FEEDBACK TABLE
CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY,
    request_id INT,
    rating INT,
    comment VARCHAR(100),
    created_at DATE,
    FOREIGN KEY (request_id) REFERENCES api_requests(request_id)
);

INSERT INTO users VALUES
(1, 'Aarav Sharma', 'aarav@gmail.com', 'India', '2024-11-02', 'Pro'),
(2, 'Meera Iyer', 'meera.iyer@outlook.com', 'India', '2025-01-15', 'Free'),
(3, 'John Carter', 'john.c@gmail.com', 'USA', '2024-09-20', 'Enterprise'),
(4, 'Sofia Rossi', 'sofia@rossi.ai', 'Italy', '2025-03-08', 'Pro'),
(5, 'Liam Chen', 'liam.chen@gmail.com', 'Singapore', '2025-04-22', 'Free'),
(6, 'Priya Nair', 'priya.nair@techcorp.in', 'India', '2025-05-10', 'Enterprise'),
(7, 'Emma Wilson', 'emma.w@yahoo.com', 'UK', '2025-06-01', 'Free'),
(8, 'Arjun Patel', 'arjun.p@gmail.com', 'USA', '2024-12-12', 'Pro'),
(9, 'Kenji Tanaka', 'kenji.t@gmail.com', 'Japan', '2025-02-18', 'Free'),
(10, 'Aarav S', 'aarav@gmail.com', 'India', '2025-06-15', 'Free');

INSERT INTO models VALUES
(1, 'GPT-4o', 'OpenAI', 'LLM', 128000, 0.00500, '2024-05-13'),
(2, 'Claude 3.5 Sonnet', 'Anthropic', 'LLM', 200000, 0.00300, '2024-06-20'),
(3, 'Llama 3 70B', 'Meta', 'LLM', 8192, 0.00090, '2024-04-18'),
(4, 'text-embedding-3-large', 'OpenAI', 'Embedding', 8191, 0.00013, '2024-01-25'),
(5, 'Gemini 1.5 Pro', 'Google', 'LLM', 1000000, 0.00350, '2024-02-15'),
(6, 'CLIP ViT-L/14', 'OpenAI', 'Vision', 77, 0.00020, '2021-01-05');

INSERT INTO api_requests VALUES
(1, 1, 1, '2025-04-03 09:15:00', 850, 420, 1200, 'success'),
(2, 1, 2, '2025-04-10 14:02:00', 1200, 650, 980, 'success'),
(3, 3, 5, '2025-04-12 11:30:00', 5400, 1100, 2300, 'success'),
(4, 2, 3, '2025-04-18 16:45:00', 300, 150, 450, 'success'),
(5, 3, 1, '2025-04-25 10:05:00', 2200, 900, 1650, 'error'),
(6, 4, 2, '2025-05-02 13:20:00', 1500, 700, 890, 'success'),
(7, 1, 2, '2025-05-06 08:50:00', 950, 500, 760, 'success'),
(8, 8, 4, '2025-05-09 19:10:00', 4000, 0, 120, 'success'),
(9, 3, 2, '2025-05-14 15:35:00', 6100, 1800, 2100, 'success'),
(10, 5, 3, '2025-05-17 21:00:00', 400, 200, 30000, 'timeout'),
(11, 6, 5, '2025-05-21 10:40:00', 3300, 1200, 1900, 'success'),
(12, 2, 3, '2025-05-28 12:15:00', 350, 180, 420, 'success'),
(13, 4, 1, '2025-06-03 09:55:00', 1800, 800, 1400, 'success'),
(14, 1, 5, '2025-06-07 17:25:00', 2500, 1000, 1750, 'error'),
(15, 6, 2, '2025-06-11 11:10:00', 4200, 1500, 1300, 'success'),
(16, 7, 3, '2025-06-14 20:30:00', 250, 120, 8500, 'timeout'),
(17, 3, 1, '2025-06-18 14:45:00', 3900, 1300, 1550, 'success'),
(18, 8, 2, '2025-06-22 10:20:00', 1100, 600, 820, 'success'),
(19, 5, 6, '2025-06-25 18:05:00', 77, 0, 95, 'success'),
(20, 4, 2, '2025-06-29 16:00:00', 2000, 950, 1100, 'success');

INSERT INTO datasets VALUES
(1, 3, 'Customer Support Tickets', 'NLP', 250000, '2025-01-10'),
(2, 6, 'Medical Imaging Scans', 'Computer Vision', 48000, '2025-02-05'),
(3, 1, 'Product Reviews', 'NLP', 120000, '2025-03-12'),
(4, 4, 'Fraud Transactions', 'Tabular', 1500000, '2025-03-28'),
(5, 8, 'Legal Contracts QA', 'NLP', 9500, '2025-04-15'),
(6, 2, 'Stock Price History', 'Time Series', 730000, '2025-05-20');

INSERT INTO experiments VALUES
(1, 3, 1, 1, '2025-04-05', 0.872, 0.851, 'completed'),
(2, 3, 2, 1, '2025-05-15', 0.901, 0.889, 'completed'),
(3, 6, 6, 2, '2025-04-20', 0.934, 0.921, 'completed'),
(4, 1, 3, 3, '2025-04-28', 0.812, 0.795, 'completed'),
(5, 1, 2, 3, '2025-06-02', 0.788, 0.770, 'completed'),
(6, 4, 5, 4, '2025-05-10', 0.957, 0.940, 'completed'),
(7, 8, 4, 5, '2025-05-25', NULL, NULL, 'running'),
(8, 6, 5, 2, '2025-06-12', 0.948, 0.930, 'completed'),
(9, 3, 5, 1, '2025-06-20', NULL, NULL, 'failed'),
(10, 4, 1, 4, '2025-06-24', 0.962, 0.951, 'completed');

INSERT INTO feedback VALUES
(1, 1, 5, 'Accurate and concise', '2025-04-03'),
(2, 2, 4, 'Good reasoning', '2025-04-10'),
(3, 3, 3, 'Too verbose', '2025-04-12'),
(4, 5, 1, 'Request failed', '2025-04-25'),
(5, 6, 5, 'Excellent code output', '2025-05-02'),
(6, 9, 4, 'Handled long context well', '2025-05-14'),
(7, 10, 2, 'Timed out', '2025-05-17'),
(8, 13, 4, NULL, '2025-06-03'),
(9, 15, 5, 'Great summary', '2025-06-11'),
(10, 16, 1, 'Too slow', '2025-06-14');

-- Verify row counts
SELECT 'users' AS table_name, COUNT(*) AS total FROM users
UNION ALL SELECT 'models', COUNT(*) FROM models
UNION ALL SELECT 'api_requests', COUNT(*) FROM api_requests
UNION ALL SELECT 'datasets', COUNT(*) FROM datasets
UNION ALL SELECT 'experiments', COUNT(*) FROM experiments
UNION ALL SELECT 'feedback', COUNT(*) FROM feedback;

SELECT * FROM users;
SELECT * FROM models;
SELECT * FROM api_requests;
SELECT * FROM datasets;
SELECT * FROM experiments;
SELECT * FROM feedback;

USE neuralhub;

-- ==========================================
-- SECTION 1: EASY (Q1-Q15)
-- ==========================================

-- Q1. List all users who are on the Pro plan.
SELECT *
FROM users
WHERE plan = 'Pro';

-- Q2. Show model_name and provider of every LLM model,
-- sorted by context_window from largest to smallest.
SELECT model_name, provider
FROM models
WHERE model_type = 'LLM'
ORDER BY context_window DESC;

-- Q3. How many API requests are there in total?
SELECT COUNT(*) AS total_requests
FROM api_requests;

-- Q4. Find all API requests whose status is 'error'.
SELECT *
FROM api_requests
WHERE status = 'error';

-- Q5. Show the distinct list of countries our users come from.
SELECT DISTINCT country
FROM users;

-- Q6. Find models whose cost is between 0.001 and 0.01.
SELECT *
FROM models
WHERE cost_per_1k_tokens BETWEEN 0.001 AND 0.01;

-- Q7. List datasets that have more than 100,000 rows.
SELECT *
FROM datasets
WHERE rows_count > 100000;

-- Q8. Find users whose email ends with @gmail.com.
SELECT *
FROM users
WHERE email LIKE '%@gmail.com';

-- Q9. Display the 5 slowest API requests.
SELECT *
FROM api_requests
ORDER BY latency_ms DESC
LIMIT 5;

-- Q10. Show request_id and total_tokens for each request.
SELECT
    request_id,
    prompt_tokens,
    completion_tokens,
    prompt_tokens + completion_tokens AS total_tokens
FROM api_requests;

-- Q11. Count the number of users on each plan.
SELECT
    plan,
    COUNT(*) AS total_users
FROM users
GROUP BY plan;

-- Q12. Find average feedback rating rounded to 2 decimals.
SELECT ROUND(AVG(rating), 2) AS average_rating
FROM feedback;

-- Q13. List experiments where accuracy is NULL.
SELECT *
FROM experiments
WHERE accuracy IS NULL;

-- Q14. Find models released in 2024.
SELECT *
FROM models
WHERE YEAR(release_date) = 2024;

-- Q15. Find users who signed up in the last 90 days
-- treating 2025-06-30 as today's date.
SELECT *
FROM users
WHERE signup_date BETWEEN
      DATE_SUB('2025-06-30', INTERVAL 90 DAY)
      AND '2025-06-30';


-- ==========================================
-- SECTION 2: MEDIUM (Q16-Q35)
-- ==========================================

-- Q16. For each model, show number of API requests
-- and average latency.
SELECT
    m.model_name,
    COUNT(a.request_id) AS total_requests,
    ROUND(AVG(a.latency_ms), 2) AS average_latency
FROM models m
LEFT JOIN api_requests a
    ON m.model_id = a.model_id
GROUP BY m.model_id, m.model_name;

-- Q17. Find users who have never made an API request.
-- Method 1: LEFT JOIN
SELECT u.*
FROM users u
LEFT JOIN api_requests a
    ON u.user_id = a.user_id
WHERE a.request_id IS NULL;

-- Method 2: NOT EXISTS
SELECT *
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM api_requests a
    WHERE a.user_id = u.user_id
);

-- Q18. Show total tokens used by each user,
-- returning only users who used more than 5,000.
SELECT
    u.user_id,
    u.name,
    SUM(a.prompt_tokens + a.completion_tokens) AS total_tokens
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.name
HAVING SUM(a.prompt_tokens + a.completion_tokens) > 5000;

-- Q19. Calculate error rate for each model.
SELECT
    m.model_name,
    COUNT(a.request_id) AS total_requests,
    SUM(CASE
        WHEN a.status <> 'success' THEN 1
        ELSE 0
    END) AS non_success_requests,
    ROUND(
        SUM(CASE
            WHEN a.status <> 'success' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(a.request_id),
        2
    ) AS error_rate_percentage
FROM models m
JOIN api_requests a
    ON m.model_id = a.model_id
GROUP BY m.model_id, m.model_name;

-- Q20. Calculate total spend per user.
SELECT
    u.user_id,
    u.name,
    ROUND(
        SUM(
            (a.prompt_tokens + a.completion_tokens)
            / 1000.0 * m.cost_per_1k_tokens
        ),
        5
    ) AS total_spend
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
JOIN models m
    ON a.model_id = m.model_id
GROUP BY u.user_id, u.name
ORDER BY total_spend DESC;

-- Q21. For each provider, show number of models
-- and average context window.
SELECT
    provider,
    COUNT(*) AS total_models,
    ROUND(AVG(context_window), 2) AS average_context_window
FROM models
GROUP BY provider;

-- Q22. List every experiment with user name,
-- model name and dataset name.
SELECT
    e.experiment_id,
    u.name AS user_name,
    m.model_name,
    d.name AS dataset_name,
    e.accuracy,
    e.f1_score,
    e.status
FROM experiments e
JOIN users u
    ON e.user_id = u.user_id
JOIN models m
    ON e.model_id = m.model_id
JOIN datasets d
    ON e.dataset_id = d.dataset_id;

-- Q23. Find the model with the highest average feedback rating.
SELECT
    m.model_name,
    ROUND(AVG(f.rating), 2) AS average_rating
FROM feedback f
JOIN api_requests a
    ON f.request_id = a.request_id
JOIN models m
    ON a.model_id = m.model_id
GROUP BY m.model_id, m.model_name
ORDER BY average_rating DESC
LIMIT 1;

-- Q24. Show API requests per month in YYYY-MM format.
SELECT
    DATE_FORMAT(request_ts, '%Y-%m') AS request_month,
    COUNT(*) AS total_requests
FROM api_requests
GROUP BY DATE_FORMAT(request_ts, '%Y-%m')
ORDER BY request_month;

-- Q25. Find users who used 2 or more distinct models.
SELECT
    u.user_id,
    u.name,
    COUNT(DISTINCT a.model_id) AS total_models
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.name
HAVING COUNT(DISTINCT a.model_id) >= 2;

-- Q26. Find datasets never used in any experiment.
SELECT d.*
FROM datasets d
LEFT JOIN experiments e
    ON d.dataset_id = e.dataset_id
WHERE e.experiment_id IS NULL;

-- Q27. Categorize API requests by latency and count each category.
SELECT
    CASE
        WHEN latency_ms < 500 THEN 'Fast'
        WHEN latency_ms BETWEEN 500 AND 1500 THEN 'Moderate'
        ELSE 'Slow'
    END AS latency_category,
    COUNT(*) AS total_requests
FROM api_requests
GROUP BY latency_category;

-- Q28. Find the second-highest distinct f1_score
-- among completed experiments without LIMIT or OFFSET.
SELECT MAX(f1_score) AS second_highest_f1
FROM experiments
WHERE status = 'completed'
AND f1_score < (
    SELECT MAX(f1_score)
    FROM experiments
    WHERE status = 'completed'
);

-- Q29. For each country, show number of users
-- and number of API requests, including zero requests.
SELECT
    u.country,
    COUNT(DISTINCT u.user_id) AS total_users,
    COUNT(a.request_id) AS total_requests
FROM users u
LEFT JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.country;

-- Q30. Find bad responses with feedback rating of 2 or below.
SELECT
    m.model_name,
    a.prompt_tokens,
    a.latency_ms,
    f.comment
FROM feedback f
JOIN api_requests a
    ON f.request_id = a.request_id
JOIN models m
    ON a.model_id = m.model_id
WHERE f.rating <= 2;

-- Q31. Find users whose total spend is higher
-- than the average spend per user.
WITH user_spend AS (
    SELECT
        u.user_id,
        u.name,
        COALESCE(
            SUM(
                (a.prompt_tokens + a.completion_tokens)
                / 1000.0 * m.cost_per_1k_tokens
            ), 0
        ) AS total_spend
    FROM users u
    LEFT JOIN api_requests a
        ON u.user_id = a.user_id
    LEFT JOIN models m
        ON a.model_id = m.model_id
    GROUP BY u.user_id, u.name
)
SELECT *
FROM user_spend
WHERE total_spend > (
    SELECT AVG(total_spend)
    FROM user_spend
)
ORDER BY total_spend DESC;

-- Q32. Find duplicate email addresses.
SELECT
    email,
    COUNT(*) AS occurrences
FROM users
GROUP BY email
HAVING COUNT(*) > 1;

-- Q33. For each user, show most recent request
-- and days since that request.
SELECT
    u.user_id,
    u.name,
    MAX(a.request_ts) AS last_request_time,
    DATEDIFF(
        '2025-06-30',
        DATE(MAX(a.request_ts))
    ) AS days_since_last_request
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.name;

-- Q34. Calculate percentage of API requests from each plan.
SELECT
    u.plan,
    COUNT(a.request_id) AS total_requests,
    ROUND(
        COUNT(a.request_id) * 100.0 /
        (SELECT COUNT(*) FROM api_requests),
        2
    ) AS request_percentage
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.plan;

-- Q35. Find users who own a dataset
-- but have never run an experiment on any dataset.
SELECT u.*
FROM users u
WHERE EXISTS (
    SELECT 1
    FROM datasets d
    WHERE d.owner_id = u.user_id
)
AND NOT EXISTS (
    SELECT 1
    FROM experiments e
    WHERE e.user_id = u.user_id
);


-- ==========================================
-- SECTION 3: HARD (Q36-Q50)
-- ==========================================

-- Q36. Rank models by total tokens within each provider.
-- Equal totals get the same rank without gaps.
WITH model_tokens AS (
    SELECT
        m.model_id,
        m.model_name,
        m.provider,
        COALESCE(
            SUM(a.prompt_tokens + a.completion_tokens), 0
        ) AS total_tokens
    FROM models m
    LEFT JOIN api_requests a
        ON m.model_id = a.model_id
    GROUP BY m.model_id, m.model_name, m.provider
)
SELECT
    model_name,
    provider,
    total_tokens,
    DENSE_RANK() OVER (
        PARTITION BY provider
        ORDER BY total_tokens DESC
    ) AS model_rank
FROM model_tokens;

-- Q37. Display every API request with running total of tokens
-- for each user, ordered by request timestamp.
SELECT
    user_id,
    request_id,
    request_ts,
    prompt_tokens,
    completion_tokens,
    prompt_tokens + completion_tokens AS total_tokens,
    SUM(prompt_tokens + completion_tokens) OVER (
        PARTITION BY user_id
        ORDER BY request_ts, request_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM api_requests;

-- Q38. Calculate 3-request moving average latency for each model.
SELECT
    model_id,
    request_id,
    request_ts,
    latency_ms,
    ROUND(
        AVG(latency_ms) OVER (
            PARTITION BY model_id
            ORDER BY request_ts, request_id
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS moving_average_latency
FROM api_requests;

-- Q39. Find the first model each user ever called.
WITH ranked_requests AS (
    SELECT
        u.user_id,
        u.name,
        m.model_name,
        a.request_ts,
        ROW_NUMBER() OVER (
            PARTITION BY u.user_id
            ORDER BY a.request_ts, a.request_id
        ) AS rn
    FROM users u
    JOIN api_requests a
        ON u.user_id = a.user_id
    JOIN models m
        ON a.model_id = m.model_id
)
SELECT
    user_id,
    name,
    model_name,
    request_ts
FROM ranked_requests
WHERE rn = 1;

-- Q40. Calculate gap in days between consecutive requests
-- and average gap for each user.
WITH request_gaps AS (
    SELECT
        user_id,
        request_id,
        request_ts,
        LAG(request_ts) OVER (
            PARTITION BY user_id
            ORDER BY request_ts, request_id
        ) AS previous_request
    FROM api_requests
),
gap_calculation AS (
    SELECT
        user_id,
        request_id,
        request_ts,
        previous_request,
        DATEDIFF(request_ts, previous_request) AS gap_days
    FROM request_gaps
)
SELECT
    user_id,
    request_id,
    request_ts,
    previous_request,
    gap_days,
    ROUND(
        AVG(gap_days) OVER (PARTITION BY user_id), 2
    ) AS average_gap_days
FROM gap_calculation;

-- Q41. Find top 2 experiments by f1_score in each dataset domain.
WITH ranked_experiments AS (
    SELECT
        e.experiment_id,
        d.domain,
        m.model_name,
        e.f1_score,
        DENSE_RANK() OVER (
            PARTITION BY d.domain
            ORDER BY e.f1_score DESC
        ) AS experiment_rank
    FROM experiments e
    JOIN datasets d
        ON e.dataset_id = d.dataset_id
    JOIN models m
        ON e.model_id = m.model_id
    WHERE e.status = 'completed'
      AND e.f1_score IS NOT NULL
)
SELECT *
FROM ranked_experiments
WHERE experiment_rank <= 2;

-- Q42. Find users who made API requests in two consecutive months.
WITH monthly_activity AS (
    SELECT DISTINCT
        user_id,
        DATE_FORMAT(request_ts, '%Y-%m') AS request_month
    FROM api_requests
),
previous_month AS (
    SELECT
        user_id,
        request_month,
        LAG(request_month) OVER (
            PARTITION BY user_id
            ORDER BY request_month
        ) AS previous_month
    FROM monthly_activity
)
SELECT DISTINCT user_id
FROM previous_month
WHERE TIMESTAMPDIFF(
    MONTH,
    CONCAT(previous_month, '-01'),
    CONCAT(request_month, '-01')
) = 1;

-- Q43. Identify requests whose latency is more than
-- twice the average latency of that model.
WITH latency_analysis AS (
    SELECT
        m.model_name,
        a.request_id,
        a.latency_ms,
        AVG(a.latency_ms) OVER (
            PARTITION BY a.model_id
        ) AS average_latency
    FROM api_requests a
    JOIN models m
        ON a.model_id = m.model_id
)
SELECT
    model_name,
    latency_ms,
    ROUND(average_latency, 2) AS average_latency
FROM latency_analysis
WHERE latency_ms > 2 * average_latency;

-- Q44. Calculate monthly total tokens and percentage growth.
WITH monthly_tokens AS (
    SELECT
        DATE_FORMAT(request_ts, '%Y-%m') AS request_month,
        SUM(prompt_tokens + completion_tokens) AS total_tokens
    FROM api_requests
    GROUP BY DATE_FORMAT(request_ts, '%Y-%m')
),
previous_month AS (
    SELECT
        request_month,
        total_tokens,
        LAG(total_tokens) OVER (
            ORDER BY request_month
        ) AS previous_tokens
    FROM monthly_tokens
)
SELECT
    request_month,
    total_tokens,
    previous_tokens,
    ROUND(
        (total_tokens - previous_tokens) * 100.0
        / NULLIF(previous_tokens, 0),
        2
    ) AS growth_percentage
FROM previous_month;

-- Q45. Pivot API requests for each user by status.
SELECT
    u.user_id,
    u.name,
    SUM(CASE
        WHEN a.status = 'success' THEN 1 ELSE 0
    END) AS success_count,
    SUM(CASE
        WHEN a.status = 'error' THEN 1 ELSE 0
    END) AS error_count,
    SUM(CASE
        WHEN a.status = 'timeout' THEN 1 ELSE 0
    END) AS timeout_count
FROM users u
LEFT JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.name;

-- Q46. Divide users into 4 spend quartiles.
-- Return only top quartile users.
WITH user_spend AS (
    SELECT
        u.user_id,
        u.name,
        COALESCE(
            SUM(
                (a.prompt_tokens + a.completion_tokens)
                / 1000.0 * m.cost_per_1k_tokens
            ), 0
        ) AS total_spend
    FROM users u
    LEFT JOIN api_requests a
        ON u.user_id = a.user_id
    LEFT JOIN models m
        ON a.model_id = m.model_id
    GROUP BY u.user_id, u.name
),
spend_quartiles AS (
    SELECT
        user_id,
        name,
        total_spend,
        NTILE(4) OVER (
            ORDER BY total_spend DESC
        ) AS spend_quartile
    FROM user_spend
)
SELECT *
FROM spend_quartiles
WHERE spend_quartile = 1;

-- Q47. Cohort analysis: users whose first API request
-- occurred within 30 days of signup.
WITH first_requests AS (
    SELECT
        user_id,
        MIN(request_ts) AS first_request
    FROM api_requests
    GROUP BY user_id
)
SELECT
    DATE_FORMAT(u.signup_date, '%Y-%m') AS signup_month,
    COUNT(*) AS users_within_30_days
FROM users u
JOIN first_requests f
    ON u.user_id = f.user_id
WHERE DATEDIFF(
    DATE(f.first_request),
    u.signup_date
) BETWEEN 0 AND 30
GROUP BY DATE_FORMAT(u.signup_date, '%Y-%m')
ORDER BY signup_month;

-- Q48. Generate every date in June 2025 and count requests,
-- including dates with zero requests.
WITH RECURSIVE june_dates AS (
    SELECT DATE('2025-06-01') AS request_date

    UNION ALL

    SELECT DATE_ADD(request_date, INTERVAL 1 DAY)
    FROM june_dates
    WHERE request_date < '2025-06-30'
)
SELECT
    j.request_date,
    COUNT(a.request_id) AS total_requests
FROM june_dates j
LEFT JOIN api_requests a
    ON DATE(a.request_ts) = j.request_date
GROUP BY j.request_date
ORDER BY j.request_date;

-- Q49. Compare each experiment's accuracy with the
-- previous experiment by the same user on the same dataset.
WITH experiment_comparison AS (
    SELECT
        experiment_id,
        user_id,
        dataset_id,
        started_at,
        accuracy,
        LAG(accuracy) OVER (
            PARTITION BY user_id, dataset_id
            ORDER BY started_at, experiment_id
        ) AS previous_accuracy
    FROM experiments
)
SELECT
    experiment_id,
    user_id,
    dataset_id,
    started_at,
    accuracy,
    previous_accuracy,
    CASE
        WHEN previous_accuracy IS NULL
            THEN 'No Previous Experiment'
        WHEN accuracy < previous_accuracy
            THEN 'Accuracy Decreased'
        ELSE 'No Decrease'
    END AS regression_status
FROM experiment_comparison;

-- Q50. Build model leaderboard using average rating,
-- error rate, average latency, min-max normalization,
-- composite score and model ranking.
WITH rating_data AS (
    SELECT
        a.model_id,
        AVG(f.rating) AS avg_rating
    FROM api_requests a
    JOIN feedback f
        ON a.request_id = f.request_id
    GROUP BY a.model_id
),
request_data AS (
    SELECT
        model_id,
        AVG(latency_ms) AS avg_latency,
        SUM(CASE
            WHEN status <> 'success' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*) AS error_rate
    FROM api_requests
    GROUP BY model_id
),
model_metrics AS (
    SELECT
        m.model_id,
        m.model_name,
        COALESCE(r.avg_rating, 0) AS avg_rating,
        COALESCE(d.error_rate, 0) AS error_rate,
        COALESCE(d.avg_latency, 0) AS avg_latency
    FROM models m
    LEFT JOIN rating_data r
        ON m.model_id = r.model_id
    LEFT JOIN request_data d
        ON m.model_id = d.model_id
),
normalized AS (
    SELECT
        *,
        CASE
            WHEN MAX(avg_rating) OVER() =
                 MIN(avg_rating) OVER()
            THEN 1
            ELSE
                (avg_rating - MIN(avg_rating) OVER())
                / NULLIF(
                    MAX(avg_rating) OVER() -
                    MIN(avg_rating) OVER(), 0
                )
        END AS normalized_rating,

        CASE
            WHEN MAX(error_rate) OVER() =
                 MIN(error_rate) OVER()
            THEN 1
            ELSE
                (MAX(error_rate) OVER() - error_rate)
                / NULLIF(
                    MAX(error_rate) OVER() -
                    MIN(error_rate) OVER(), 0
                )
        END AS normalized_error,

        CASE
            WHEN MAX(avg_latency) OVER() =
                 MIN(avg_latency) OVER()
            THEN 1
            ELSE
                (MAX(avg_latency) OVER() - avg_latency)
                / NULLIF(
                    MAX(avg_latency) OVER() -
                    MIN(avg_latency) OVER(), 0
                )
        END AS normalized_latency
    FROM model_metrics
),
leaderboard AS (
    SELECT
        *,
        (
            normalized_rating +
            normalized_error +
            normalized_latency
        ) / 3 AS composite_score
    FROM normalized
)
SELECT
    model_name,
    ROUND(avg_rating, 2) AS avg_rating,
    ROUND(error_rate, 2) AS error_rate,
    ROUND(avg_latency, 2) AS avg_latency,
    ROUND(normalized_rating, 3) AS normalized_rating,
    ROUND(normalized_error, 3) AS normalized_error,
    ROUND(normalized_latency, 3) AS normalized_latency,
    ROUND(composite_score, 3) AS composite_score,
    RANK() OVER (
        ORDER BY composite_score DESC
    ) AS model_rank
FROM leaderboard;


