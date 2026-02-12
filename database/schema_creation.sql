-- 1. Categories Table
CREATE TABLE Categories (
    category_id VARCHAR(50) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

-- 2. Competitions Table
CREATE TABLE Competitions (
    competition_id VARCHAR(50) PRIMARY KEY,
    competition_name VARCHAR(100) NOT NULL,
    parent_id VARCHAR(50) NULL,
    type VARCHAR(20) NOT NULL,
    gender VARCHAR(10),
    category_id VARCHAR(50) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id),
    FOREIGN KEY (parent_id) REFERENCES Competitions(competition_id)
);

-- 3. Complexes Table
CREATE TABLE Complexes (
    complex_id VARCHAR(50) PRIMARY KEY,
    complex_name VARCHAR(100) NOT NULL
);

-- 4. Venues Table
CREATE TABLE Venues (
    venue_id VARCHAR(50) PRIMARY KEY,
    venue_name VARCHAR(100) NOT NULL,
    city_name VARCHAR(100) NOT NULL,
    country_name VARCHAR(100) NOT NULL,
    country_code CHAR(3),
    timezone VARCHAR(100) NOT NULL,
    complex_id VARCHAR(50) NOT NULL,
    FOREIGN KEY (complex_id) REFERENCES Complexes(complex_id)
);

-- 5. Competitors Table
CREATE TABLE Competitors (
    competitor_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    country_code CHAR(3) ,
    abbreviation VARCHAR(10) NOT NULL
);

-- 6. Competitor_Rankings Table
CREATE TABLE Competitor_Rankings (
    rank_id INT IDENTITY(1,1) PRIMARY KEY,
    rank INT NOT NULL,
    movement INT NOT NULL,
    points INT NOT NULL,
    competitions_played INT NOT NULL,
    competitor_id VARCHAR(50) NOT NULL,
    FOREIGN KEY (competitor_id) REFERENCES Competitors(competitor_id)
);

-- Create Indexes for Performance
CREATE INDEX idx_competitions_category ON Competitions(category_id);
CREATE INDEX idx_competitions_type ON Competitions(type);
CREATE INDEX idx_venues_complex ON Venues(complex_id);
CREATE INDEX idx_rankings_competitor ON Competitor_Rankings(competitor_id);
CREATE INDEX idx_competitors_country ON Competitors(country);