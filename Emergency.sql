CREATE DATABASE Emergency;
USE Emergency;

CREATE TABLE dept (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('admin', 'user', 'operator')),
    dept_id INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES dept(dept_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE incident (
    incident_id INT AUTO_INCREMENT PRIMARY KEY,
    incident_name VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(150) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'in_progress', 'resolved', 'closed')),
    reported_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    dept_id INT NOT NULL,
    user_id INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES dept(dept_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
CREATE TABLE ai (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    urgency VARCHAR(20) NOT NULL CHECK (urgency IN ('low', 'medium', 'high', 'critical')),
    category VARCHAR(100) NOT NULL,
    reason TEXT NOT NULL,
    source VARCHAR(100) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    incident_id INT NOT NULL UNIQUE,
    FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (incident_id) REFERENCES incident(incident_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);