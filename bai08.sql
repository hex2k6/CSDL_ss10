CREATE DATABASE IF NOT EXISTS social_network_pro;
USE social_network_pro;

DROP TABLE IF EXISTS likes;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS friends;
DROP TABLE IF EXISTS messages;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS users;
DROP VIEW IF EXISTS view_highly_interactive_users;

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
('super_commenter', 'Nam'), 
('normal_user', 'Nữ'),
('famous_blogger', 'Nữ');

INSERT INTO posts (user_id, content) VALUES 
(3, 'Bai viet cua Blogger'), 
(1, 'Bai viet cua Super Commenter'); 

INSERT INTO comments (user_id, post_id, content) VALUES 
(1, 1, 'Cmt 1'), (1, 1, 'Cmt 2'), (1, 1, 'Cmt 3'), 
(1, 1, 'Cmt 4'), (1, 1, 'Cmt 5'), (1, 1, 'Cmt 6'), 
(2, 1, 'Cmt dao'),
(2, 2, 'Cmt cho user 1'); 

CREATE INDEX idx_user_gender ON users(gender);

CREATE VIEW view_highly_interactive_users AS
SELECT 
    u.user_id,
    u.username,
    COUNT(c.comment_id) AS comment_count
FROM users u
JOIN comments c ON u.user_id = c.user_id
GROUP BY u.user_id, u.username
HAVING comment_count > 5;

SELECT * FROM view_highly_interactive_users;

SELECT 
    v.username,
    COUNT(c.comment_id) AS sum_comment_user
FROM view_highly_interactive_users v
JOIN posts p ON v.user_id = p.user_id
JOIN comments c ON p.post_id = c.post_id
GROUP BY v.user_id, v.username
ORDER BY sum_comment_user DESC;