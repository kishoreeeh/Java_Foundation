USE MatchArenaDB;

-- 1. Row count check for all tables
SELECT 'Player' AS TableName, COUNT(*) AS TotalRows FROM Player
UNION ALL SELECT 'MatchmakingQueue', COUNT(*) FROM MatchmakingQueue
UNION ALL SELECT 'Matche', COUNT(*) FROM Matche
UNION ALL SELECT 'MatchParticipant', COUNT(*) FROM MatchParticipant
UNION ALL SELECT 'MatchResult', COUNT(*) FROM MatchResult
UNION ALL SELECT 'LeaderboardEntry', COUNT(*) FROM LeaderboardEntry;

-- 2. Inspect composite index on MatchmakingQueue
SHOW INDEX FROM MatchmakingQueue;

-- 3. Sample join verification: Match winners with username and score
SELECT m.MatchID, m.Region, p.Username AS Winner, r.Score
FROM MatchResult r
JOIN Matche m ON r.MatchID = m.MatchID
JOIN Player p ON r.WinnerPlayerID = p.PlayerID;

-- 4. Constraint test (Uncomment to test UNIQUE constraint error 1062)
-- INSERT INTO Player (Username, Email, Region, RankTier) VALUES ('kishore_p', 'dup@example.com', 'APAC', 'Bronze');