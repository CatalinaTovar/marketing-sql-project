INSERT INTO clients VALUES (1, 'Nike', 'Sports');
INSERT INTO clients VALUES (2, 'Zara', 'Fashion');
INSERT INTO clients VALUES (3, 'Spotify', 'Tech');

INSERT INTO campaigns VALUES (1, 1, 'Nike Summer Run', 'Instagram', '2024-06-01', '2024-06-30', 5000.00);
INSERT INTO campaigns VALUES (2, 1, 'Nike Back to School', 'Facebook', '2024-08-01', '2024-08-31', 3000.00);
INSERT INTO campaigns VALUES (3, 2, 'Zara Fall Collection', 'Instagram', '2024-09-01', '2024-09-30', 4000.00);
INSERT INTO campaigns VALUES (4, 3, 'Spotify Wrapped Promo', 'TikTok', '2024-11-01', '2024-11-30', 6000.00);

INSERT INTO campaign_metrics VALUES (1, 1, '2024-06-01', 15000, 450, 30, 160.00);
INSERT INTO campaign_metrics VALUES (2, 1, '2024-06-02', 18000, 500, 35, 180.00);
INSERT INTO campaign_metrics VALUES (3, 2, '2024-08-01', 10000, 300, 20, 100.00);
INSERT INTO campaign_metrics VALUES (4, 3, '2024-09-01', 20000, 600, 50, 200.00);
INSERT INTO campaign_metrics VALUES (5, 4, '2024-11-01', 50000, 2000, 150, 300.00);
INSERT INTO campaign_metrics VALUES (6, 4, '2024-11-02', 55000, 2200, 170, 320.00);