CREATE TABLE APP.PROFILE (
    STUDENTID VARCHAR(50) PRIMARY KEY,
    NAME VARCHAR(150) NOT NULL,
    PROGRAMME VARCHAR(100) NOT NULL,
    EMAIL VARCHAR(150) NOT NULL,
    HOBBIES VARCHAR(255),
    INTRODUCTION VARCHAR(1000)
);

INSERT INTO APP.PROFILE (STUDENTID, NAME, PROGRAMME, EMAIL, HOBBIES, INTRODUCTION) VALUES
('2025183931', 'AQIL ISAAC BIN ABDUL RAZAK', 'CDCS240', 'aqlisaacmail@gmail.com', 'Eating', 'Hi, I''m just existing');
('2026187954', 'Ally Waterson', 'AP120', 'a.waterson@gmail.com', 'Gaming', 'Hi! I love watching Gumball');
('789', 'Adam', 'FSR230', 'adam@gmail.com', 'Sleeping, Gaming', 'I want to become a streamer one day :D');
