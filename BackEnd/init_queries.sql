DROP DATABASE IF EXISTS ctf;
CREATE DATABASE IF NOT EXISTS ctf;
USE ctf;

CREATE TABLE admins(
    admin_id_pk INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(75) NOT NULL,
    email VARCHAR(75) NOT NULL,
    admin_password_hash VARCHAR(255) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE competitions(
    competition_id_pk INT AUTO_INCREMENT PRIMARY KEY,
    competition_name VARCHAR(75) NOT NULL,
    competition_description VARCHAR(255),
    admin_id_fk INT NOT NULL,
    start_time DATETIME,
    end_time DATETIME,
    competition_status VARCHAR(50) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(admin_id_fk) REFERENCES admins(admin_id_pk)
);
CREATE TABLE players(
    player_id_pk INT AUTO_INCREMENT PRIMARY KEY,
    player_name VARCHAR(50) NOT NULL,
    player_username VARCHAR(200) NOT NULL UNIQUE,
    player_passwd_hash VARCHAR(255),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE teams(
    team_id_pk INT AUTO_INCREMENT PRIMARY KEY,
    team_name VARCHAR(75) NOT NULL,
    team_password_hash VARCHAR(255) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members(
    team_id_cpfk INT,
    player_id_cpfk INT,
    PRIMARY KEY(team_id_cpfk,player_id_cpfk),
    FOREIGN KEY(team_id_cpfk) REFERENCES teams(team_id_pk),
    FOREIGN KEY(player_id_cpfk) REFERENCES players(player_id_pk)
);
CREATE TABLE scores(
    team_id_pfk INT NOT NULL,
    competition_id_fk INT NOT NULL,
    total_points INT NOT NULL DEFAULT 0,
    challenges_solved INT NOT NULL DEFAULT 0,
    PRIMARY KEY(team_id_pfk, competition_id_fk),
    CHECK(total_points >= 0),
    CHECK(challenges_solved >= 0),
    FOREIGN KEY(team_id_pfk) REFERENCES teams(team_id_pk)
);
CREATE TABLE categories(
    cat_id_pk INT AUTO_INCREMENT PRIMARY KEY,
    cat_name VARCHAR(75) NOT NULL UNIQUE
);
CREATE TABLE challenges(
    challenge_id_pk INT AUTO_INCREMENT PRIMARY KEY,
    competition_id_fk INT NOT NULL,
    title VARCHAR(50),
    challenge_description VARCHAR(255),
    cat_id_fk INT NOT NULL,
    difficulty VARCHAR(25) NOT NULL,
    points INT NOT NULL,
    hashed_flag VARCHAR(255) NOT NULL,
    admin_id_fk INT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(competition_id_fk) REFERENCES competitions(competition_id_pk),
    FOREIGN KEY(cat_id_fk) REFERENCES categories(cat_id_pk),
    FOREIGN KEY(admin_id_fk) REFERENCES admins(admin_id_pk)
);
CREATE TABLE hints(
    hint_id INT AUTO_INCREMENT PRIMARY KEY,
    challenge_id_fk INT NOT NULL,
    hint_text TEXT NOT NULL,
    cost INT NOT NULL,
    FOREIGN KEY(challenge_id_fk) REFERENCES challenges(challenge_id_pk)
);
CREATE TABLE submissions(
    submission_id INT AUTO_INCREMENT PRIMARY KEY,
    team_id_fk INT NOT NULL,
    challenge_id_fk INT NOT NULL,
    submitted_flag VARCHAR(255) NOT NULL,
    submitted_flag_hash VARCHAR(255),
    is_correct BOOLEAN NOT NULL,
    submitted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(team_id_fk) REFERENCES teams(team_id_pk),
    FOREIGN KEY(challenge_id_fk) REFERENCES challenges(challenge_id_pk)
);
CREATE TABLE ultimate_flags(
    flag_id INT AUTO_INCREMENT PRIMARY KEY,
    competition_id_fk INT,
    flag VARCHAR(255)
);
CREATE TABLE team_competitions(
    team_id_fk INT NOT NULL,
    competition_id_fk INT NOT NULL,
    joined_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY(team_id_fk,competition_id_fk),
    FOREIGN key(team_id_fk) REFERENCES teams(team_id_pk),
    FOREIGN key(competition_id_fk) REFERENCES competitions(competition_id_pk)
);
INSERT INTO admins(username,email,admin_password_hash)
VALUES ("admin","admin@ctf.com","8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918"); -- Default admin credentials
INSERT INTO ultimate_flags(flag_id,competition_id_fk,flag)
VALUES (0,NULL,"SV{8RJP+X8}"); -- Easter timee!!