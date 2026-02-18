CREATE TABLE clients (
    client_id   INT PRIMARY KEY,
    client_name VARCHAR(100),
    industry    VARCHAR(50)
);

CREATE TABLE campaigns (
    campaign_id   INT PRIMARY KEY,
    client_id     INT,
    campaign_name VARCHAR(100),
    platform      VARCHAR(50),
    start_date    DATE,
    end_date      DATE,
    budget        DECIMAL(10,2),
    FOREIGN KEY (client_id) REFERENCES clients(client_id)
);

CREATE TABLE campaign_metrics (
    metric_id    INT PRIMARY KEY,
    campaign_id  INT,
    metric_date  DATE,
    impressions  INT,
    clicks       INT,
    conversions  INT,
    spend        DECIMAL(10,2),
    FOREIGN KEY (campaign_id) REFERENCES campaigns(campaign_id)
);