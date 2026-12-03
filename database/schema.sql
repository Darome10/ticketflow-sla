-- Database for Ticketflow SLA

CREATE DATABASE IF NOT EXISTS ticketflow
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE ticketflow;

-- Users
CREATE TABLE IF NOT EXISTS users (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR (150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('client', 'agent', 'admin') NOT NULL DEFAULT 'client',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Tickets with priority control.
CREATE TABLE IF NOT EXISTS tickets(
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    status ENUM ('open', 'in_progress', 'waiting', 'resolved', 'closed') NOT NULL DEFAULT 'open',
    priority ENUM ('low', 'medium', 'high', 'critical') NOT NULL default 'medium',
    sla_due_at DATETIME NOT NULL,
    user_id INT UNSIGNED NOT NULL,
    assigned_to INT UNSIGNED NULL,
    creeated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

CONSTRAINT fk_tickets_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE RESTRICT,

CONSTRAINT fk_tickets_agent
    FOREIGN KEY (assigned_to) REFERENCES users(id)
    ON DELETE SET NULL,

INDEX idx_tickets_status (status),
INDEX idx_tickets_sla_due (sla_due_at)
) Engine=InnoDB;

-- Comments
CREATE TABLE IF NOT EXISTS ticket_comments (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ticket_id INT UNSIGNED NOT NULL,
    user_id INT UNSIGNED NOT NULL,
    body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
CONSTRAINT fk_comments_ticket
    FOREIGN KEY (ticket_id) REFERENCES tickets(id)
    ON DELETE CASCADE,

CONSTRAINT fk_comments_user
    FOREIGN KEY (user_id) REFERENCES users(id)
    ON DELETE RESTRICT
) ENGINE=InnoDB;