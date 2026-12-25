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

-- Show the model_name and provider of every LLM-type model, sorted by context_window from largest to smallest.
select model_name,Provider 
from models 
where model_type = 'LLM' 
order by context_window desc;

SELECT * FROM api_requests;
-- How many API requests are there in total?
select count(User_id) 
from api_requests;	

-- Find all API requests whose status is 'error'.
select * from api_requests where status ='error';


SELECT * FROM api_requests;
SELECT * FROM datasets;
SELECT * FROM experiments;
SELECT * FROM feedback;

SELECT * FROM users WHERE plan = "PRO";



