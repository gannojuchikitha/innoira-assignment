CREATE DATABASE innoira_assignment;
USE innoira_assignment;
SELECT DATABASE();

CREATE TABLE sessions (
    id VARCHAR(255) PRIMARY KEY,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP 
                  ON UPDATE CURRENT_TIMESTAMP
);
CREATE TABLE messages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    session_id VARCHAR(255) NOT NULL,
    role ENUM('user', 'assistant') NOT NULL,
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_session
        FOREIGN KEY (session_id) 
        REFERENCES sessions(id)
        ON DELETE CASCADE
);
SHOW TABLES;
DESCRIBE sessions;

DESCRIBE messages;



INSERT INTO sessions (id)
VALUES ('session_001');
INSERT INTO messages (session_id, role, content)
VALUES 
('session_001', 'user', 'Hello'),
('session_001', 'assistant', 'Hi! How can I help you?');
SELECT * FROM sessions;
SELECT * FROM messages;
SELECT 
    s.id AS session_id,
    m.role,
    m.content,
    m.created_at
FROM sessions s
JOIN messages m 
ON s.id = m.session_id;
SELECT COUNT(*) FROM sessions;
SELECT COUNT(*) FROM messages;
