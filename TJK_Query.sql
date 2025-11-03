create database TJK

-- 1. USERS TABLOSU
CREATE TABLE Users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) CHECK (role IN ('Admin', 'Viewer', 'BetUser'))
);

-- 2. OWNERS TABLOSU
CREATE TABLE Owners (
    owner_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100)
);

-- 3. TRAINERS TABLOSU
CREATE TABLE Trainers (
    trainer_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    experience_years INT CHECK (experience_years >= 0),
    phone VARCHAR(20)
);

-- 4. JOCKEYS TABLOSU
CREATE TABLE Jockeys (
    jockey_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    weight DECIMAL(5,2) CHECK (weight > 0),
    age INT CHECK (age > 0),
    experience_years INT CHECK (experience_years >= 0)
);

-- 5. RACETRACKS TABLOSU
CREATE TABLE RaceTracks (
    track_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    length_meters INT CHECK (length_meters > 0),
    surface_type VARCHAR(50)
);

-- 6. HORSES TABLOSU
CREATE TABLE Horses (
    horse_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age > 0),
    breed VARCHAR(50),
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    owner_id INT NOT NULL,
    trainer_id INT NOT NULL,
    FOREIGN KEY (owner_id) REFERENCES Owners(owner_id),
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id)
);

-- 7. RACES TABLOSU
CREATE TABLE Races (
    race_id INT IDENTITY(1,1) PRIMARY KEY,
    track_id INT NOT NULL,
    race_date DATE NOT NULL,
    prize_amount DECIMAL(10,2) CHECK (prize_amount >= 0),
    weather VARCHAR(50),
    FOREIGN KEY (track_id) REFERENCES RaceTracks(track_id)
);

-- 8. RACEENTRIES TABLOSU (yarýþta hangi at, hangi jokey ile yarýþýyor)
CREATE TABLE RaceEntries (
    entry_id INT IDENTITY(1,1) PRIMARY KEY,
    race_id INT NOT NULL,
    horse_id INT NOT NULL,
    jockey_id INT NOT NULL,
    position INT CHECK (position >= 1),
    time_seconds DECIMAL(6,2),
    prize_won DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (race_id) REFERENCES Races(race_id),
    FOREIGN KEY (horse_id) REFERENCES Horses(horse_id),
    FOREIGN KEY (jockey_id) REFERENCES Jockeys(jockey_id)
);

-- 9. BETS TABLOSU (bahis iþlemleri)
CREATE TABLE Bets (
    bet_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL,
    race_id INT NOT NULL,
    horse_id INT NOT NULL,
    amount DECIMAL(10,2) CHECK (amount > 0),
    result VARCHAR(20) CHECK (result IN ('Kazandý', 'Kaybetti', 'Beklemede')),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (race_id) REFERENCES Races(race_id),
    FOREIGN KEY (horse_id) REFERENCES Horses(horse_id)
);