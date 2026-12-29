CREATE DATABASE IF NOT EXISTS MatchArenaDB;
USE MatchArenaDB;

-- 1. Player Table
CREATE TABLE Player (
    PlayerID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50) NOT NULL UNIQUE,
    Region VARCHAR(20) NOT NULL,
    SkillRating INT DEFAULT 1000,
    Status VARCHAR(20) DEFAULT 'Offline'
);

-- 2. MatchmakingQueue Table
CREATE TABLE MatchmakingQueue (
    QueueEntryID BIGINT AUTO_INCREMENT PRIMARY KEY,
    PlayerID INT NOT NULL,
    Region VARCHAR(20) NOT NULL,
    SkillRating INT NOT NULL,
    JoinedAt DATETIME(6) NOT NULL,
    Status VARCHAR(20) DEFAULT 'Waiting',
    FOREIGN KEY (PlayerID) REFERENCES Player(PlayerID),
    INDEX idx_region_status (Region, Status)
);

-- 3. Matche Table
CREATE TABLE Matche (
    MatchID INT AUTO_INCREMENT PRIMARY KEY,
    Region VARCHAR(20) NOT NULL,
    FormedAt DATETIME(6) NOT NULL,
    Status VARCHAR(20) DEFAULT 'InProgress'
);

-- 4. MatchParticipant Table
CREATE TABLE MatchParticipant (
    ParticipantID INT AUTO_INCREMENT PRIMARY KEY,
    MatchID INT NOT NULL,
    PlayerID INT NOT NULL,
    Team INT NOT NULL,
    FOREIGN KEY (MatchID) REFERENCES Matche(MatchID),
    FOREIGN KEY (PlayerID) REFERENCES Player(PlayerID)
);

-- 5. MatchResult Table
CREATE TABLE MatchResult (
    ResultID INT AUTO_INCREMENT PRIMARY KEY,
    MatchID INT NOT NULL,
    WinningTeam INT NOT NULL,
    RecordedAt DATETIME(6) NOT NULL,
    FOREIGN KEY (MatchID) REFERENCES Matche(MatchID)
);

-- 6. LeaderboardEntry Table
CREATE TABLE LeaderboardEntry (
    EntryID INT AUTO_INCREMENT PRIMARY KEY,
    PlayerID INT NOT NULL,
    SkillRating INT NOT NULL,
    UpdatedAt DATETIME(6) NOT NULL,
    FOREIGN KEY (PlayerID) REFERENCES Player(PlayerID)
);
