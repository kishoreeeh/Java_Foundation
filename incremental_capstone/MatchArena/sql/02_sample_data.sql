USE MatchArenaDB;

-- 1. Player (15 rows)
INSERT INTO Player (Username, Region, SkillRating, Status) VALUES
('kishore_p', 'APAC', 1450, 'Online'),
('arun_k', 'APAC', 1320, 'Online'),
('priya_s', 'NA', 1580, 'Online'),
('rahul_m', 'EU', 1200, 'Offline'),
('meena_r', 'APAC', 1100, 'InMatch'),
('vikram_d', 'NA', 1650, 'Online'),
('divya_n', 'EU', 1400, 'Online'),
('surya_v', 'SA', 1050, 'Offline'),
('kavya_t', 'ME', 1280, 'Online'),
('rohan_g', 'NA', 1500, 'InMatch'),
('ananya_b', 'APAC', 1380, 'Online'),
('karthik_l', 'EU', 1150, 'Offline'),
('nisha_j', 'SA', 1260, 'Online'),
('deepak_s', 'ME', 1420, 'Online'),
('varun_c', 'NA', 1310, 'Offline');

-- 2. Matche (12 rows)
INSERT INTO Matche (Region, FormedAt, Status) VALUES
('APAC', '2026-12-20 10:00:00.100000', 'Completed'),
('APAC', '2026-12-20 10:15:00.200000', 'Completed'),
('NA', '2026-12-20 11:00:00.300000', 'Completed'),
('EU', '2026-12-20 12:00:00.400000', 'Completed'),
('APAC', '2026-12-21 09:30:00.500000', 'Completed'),
('NA', '2026-12-21 14:00:00.600000', 'Completed'),
('EU', '2026-12-21 16:45:00.700000', 'Completed'),
('SA', '2026-12-22 18:00:00.800000', 'Completed'),
('ME', '2026-12-22 19:20:00.900000', 'Completed'),
('APAC', '2026-12-23 20:00:00.000000', 'Completed'),
('NA', '2026-12-24 11:10:00.100000', 'InProgress'),
('EU', '2026-12-24 15:25:00.200000', 'InProgress');

-- 3. MatchParticipant (24 rows — 2 per match)
INSERT INTO MatchParticipant (MatchID, PlayerID, Team) VALUES
(1, 1, 1), (1, 2, 2),
(2, 5, 1), (2, 11, 2),
(3, 3, 1), (3, 6, 2),
(4, 4, 1), (4, 7, 2),
(5, 1, 1), (5, 11, 2),
(6, 3, 1), (6, 10, 2),
(7, 7, 1), (7, 12, 2),
(8, 8, 1), (8, 13, 2),
(9, 9, 1), (9, 14, 2),
(10, 5, 1), (10, 2, 2),
(11, 15, 1), (11, 6, 2),
(12, 4, 1), (12, 12, 2);

-- 4. MatchResult (10 rows for completed matches)
INSERT INTO MatchResult (MatchID, WinningTeam, RecordedAt) VALUES
(1, 1, '2026-12-20 10:12:00.000000'),
(2, 2, '2026-12-20 10:28:00.000000'),
(3, 2, '2026-12-20 11:18:00.000000'),
(4, 1, '2026-12-20 12:15:00.000000'),
(5, 1, '2026-12-21 09:44:00.000000'),
(6, 1, '2026-12-21 14:16:00.000000'),
(7, 2, '2026-12-21 16:59:00.000000'),
(8, 1, '2026-12-22 18:14:00.000000'),
(9, 2, '2026-12-22 19:35:00.000000'),
(10, 1, '2026-12-23 20:15:00.000000');

-- 5. LeaderboardEntry (15 rows)
INSERT INTO LeaderboardEntry (PlayerID, SkillRating, UpdatedAt) VALUES
(1, 1475, '2026-12-23 20:20:00.000000'),
(2, 1300, '2026-12-20 10:13:00.000000'),
(3, 1600, '2026-12-21 14:17:00.000000'),
(4, 1220, '2026-12-22 18:15:00.000000'),
(5, 1085, '2026-12-20 10:29:00.000000'),
(6, 1675, '2026-12-20 11:19:00.000000'),
(7, 1380, '2026-12-21 17:00:00.000000'),
(8, 1070, '2026-12-22 18:15:00.000000'),
(9, 1265, '2026-12-22 19:36:00.000000'),
(10, 1480, '2026-12-21 14:17:00.000000'),
(11, 1405, '2026-12-21 09:45:00.000000'),
(12, 1170, '2026-12-21 17:00:00.000000'),
(13, 1280, '2026-12-22 18:16:00.000000'),
(14, 1440, '2026-12-22 19:37:00.000000'),
(15, 1310, '2026-12-24 11:15:00.000000');

-- 6. MatchmakingQueue (220 rows)
DROP PROCEDURE IF EXISTS seed_queue_220;
DELIMITER $$
CREATE PROCEDURE seed_queue_220()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE v_pid INT;
    DECLARE v_region VARCHAR(20);
    DECLARE v_rating INT;
    DECLARE v_status VARCHAR(20);

    WHILE i <= 220 DO
        SET v_pid = ((i - 1) % 15) + 1;
        SET v_region = CASE (i % 5)
            WHEN 0 THEN 'APAC'
            WHEN 1 THEN 'NA'
            WHEN 2 THEN 'EU'
            WHEN 3 THEN 'SA'
            ELSE 'ME'
        END;
        SET v_rating = 1000 + ((i * 17) % 800);
        SET v_status = CASE (i % 3)
            WHEN 0 THEN 'Matched'
            WHEN 1 THEN 'Waiting'
            ELSE 'Cancelled'
        END;

        INSERT INTO MatchmakingQueue (PlayerID, Region, SkillRating, JoinedAt, Status)
        VALUES (v_pid, v_region, v_rating, DATE_ADD('2026-12-20 08:00:00.000000', INTERVAL i SECOND), v_status);

        SET i = i + 1;
    END WHILE;
END $$
DELIMITER ;

CALL seed_queue_220();
DROP PROCEDURE seed_queue_220;