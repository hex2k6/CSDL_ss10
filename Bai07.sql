CREATE DATABASE IF NOT EXISTS social_network_pro;
USE social_network_pro;

DROP TABLE IF EXISTS likes;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS friends;
DROP TABLE IF EXISTS messages;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS users;
DROP VIEW IF EXISTS view_user_activity_status;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50),
    full_name VARCHAR(100),
    email VARCHAR(100),
    gender ENUM('Nam', 'Nữ') DEFAULT 'Nam',
    hometown VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    content TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE comments (
    comment_id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT,
    user_id INT,
    content TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (post_id) REFERENCES posts(post_id)
);

INSERT INTO users (username, gender) VALUES 
('user_active_post', 'Nam'),
('user_active_comment', 'Nữ'),
('user_inactive', 'Nam'),
('user_active_both', 'Nữ');

INSERT INTO posts (user_id, content) VALUES 
(1, 'Bai viet 1'),
(4, 'Bai viet 2');

INSERT INTO comments (user_id, post_id, content) VALUES 
(2, 1, 'Binh luan dao'),
(4, 1, 'Binh luan 2');

CREATE VIEW view_user_activity_status AS
SELECT 
    u.user_id,
    u.username,
    u.gender,
    u.created_at,
    CASE 
        WHEN COUNT(DISTINCT p.post_id) > 0 OR COUNT(DISTINCT c.comment_id) > 0 THEN 'Active'
        ELSE 'Inactive'
    END AS status
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
LEFT JOIN comments c ON u.user_id = c.user_id
GROUP BY u.user_id, u.username, u.gender, u.created_at;

SELECT * FROM view_user_activity_status;

SELECT 
    status,
    COUNT(user_id) AS user_count
FROM view_user_activity_status
GROUP BY status
ORDER BY user_count DESC;