
DROP TABLE IF EXISTS likes, comments, posts, users CASCADE;

CREATE TABLE users (
    user_id    SERIAL PRIMARY KEY,
    username   VARCHAR(50)  NOT NULL UNIQUE,
    email      VARCHAR(100) NOT NULL UNIQUE,
    full_name  VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
    post_id    SERIAL PRIMARY KEY,
    user_id    INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    content    TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE comments (
    comment_id   SERIAL PRIMARY KEY,
    post_id      INTEGER NOT NULL REFERENCES posts(post_id) ON DELETE CASCADE,
    user_id      INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    comment_text TEXT,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE likes (
    like_id    SERIAL PRIMARY KEY,
    post_id    INTEGER NOT NULL REFERENCES posts(post_id) ON DELETE CASCADE,
    user_id    INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, full_name, created_at) VALUES
('austine',  'austine@example.com',  'austine Wanjiru',   '2025-01-05 09:00:00'),
('amos',   'amos@example.com',   'Amos Otieno',     '2025-01-10 10:30:00'),
('bri',  'bri@example.com',  'Bri Kau',     '2025-02-01 14:15:00'),
('carol',  'carol@example.com',  'Carol Njeri',     '2025-02-14 08:45:00'),
('david',  'david@example.com',  'David Mwangi',    '2025-03-02 16:20:00'),
('frankline',  'frank@example.com',  'Frankline Mutiso',    '2025-03-15 12:00:00');


INSERT INTO posts (user_id, content, created_at) VALUES
(1, 'Hello Guys!.',          						'2025-03-20 09:00:00'),
(1, 'Loving PostgreSQL so far.',                    '2025-04-01 11:30:00'),
(2, 'Anyone up for a weekend hike in Nyeri?',       '2025-04-05 07:45:00'),
(3, 'Just deployed my first Node.js backend.',      '2025-04-10 18:20:00'),
(3, 'Tips for learning SQL joins?',                 '2025-04-15 13:10:00'),
(4, 'Coffee in Nairobi is the best.',               '2025-05-01 08:05:00'),
(4, 'Working on a delivery app project.',           '2025-05-12 15:40:00'),
(5, 'Async and promises finally make sense!',       '2025-05-20 20:00:00'),
(2, 'Sharing photos from my trip to Nanyuki.',      '2025-06-01 10:00:00'),
(5, 'This post will be deleted in Task 6.',         '2025-06-05 09:30:00');


INSERT INTO comments (post_id, user_id, comment_text, created_at) VALUES
(1, 2, 'Welcome to the platform!',                  '2025-03-20 10:00:00'),
(1, 3, 'Great start, Austine.',                       '2025-03-20 11:00:00'),
(2, 4, 'Postgres is awesome.',                      '2025-04-01 12:00:00'),
(3, 1, 'Count me in!',                              '2025-04-05 09:00:00'),
(3, 5, 'What time are we leaving?',                 '2025-04-05 09:30:00'),
(4, 1, 'Congrats on the deployment!',               '2025-04-10 19:00:00'),
(5, 2, 'Practice with real tables, it helps.',      '2025-04-15 14:00:00'),
(6, 3, 'Agreed, try Kenyan coffee.',                '2025-05-01 09:00:00'),
(7, 5, 'Sounds interesting, share more.',           '2025-05-12 16:00:00'),
(8, 1, 'Same here, took me a while.',               '2025-05-20 21:00:00'),
(9, 4, 'Beautiful photos!',                         '2025-06-01 11:00:00'),
(10, 1, 'This comment will be removed with the post.', '2025-06-05 10:00:00');

INSERT INTO likes (post_id, user_id, created_at) VALUES
(1, 2, '2025-03-20 09:30:00'),
(1, 3, '2025-03-20 10:15:00'),
(1, 4, '2025-03-20 11:00:00'),
(2, 3, '2025-04-01 12:30:00'),
(3, 1, '2025-04-05 08:30:00'),
(3, 4, '2025-04-05 09:00:00'),
(4, 5, '2025-04-10 19:30:00'),
(4, 1, '2025-04-10 20:00:00'),
(6, 2, '2025-05-01 09:15:00'),
(8, 3, '2025-05-20 21:30:00'),
(9, 1, '2025-06-01 12:00:00'),
(10, 2, '2025-06-05 10:15:00');


SELECT * FROM users;


SELECT * FROM posts;

SELECT * FROM comments;

SELECT * FROM posts WHERE user_id = 1;

SELECT * FROM users WHERE username ILIKE 'a%';

SELECT * FROM posts WHERE created_at > '2025-05-01';

SELECT * FROM posts ORDER BY created_at DESC;

SELECT COUNT(*) AS total_users FROM users;

SELECT COUNT(*) AS total_posts FROM posts;

SELECT COUNT(*) AS total_comments FROM comments;

SELECT p.post_id, p.content, u.username
FROM posts p
JOIN users u ON p.user_id = u.user_id;

SELECT c.comment_id, c.comment_text, u.username
FROM comments c
JOIN users u ON c.user_id = u.user_id;

SELECT c.comment_id, c.comment_text, p.post_id, p.content AS post_content
FROM comments c
JOIN posts p ON c.post_id = p.post_id;

SELECT p.post_id, p.content, c.comment_id, c.comment_text
FROM posts p
LEFT JOIN comments c ON p.post_id = c.post_id
ORDER BY p.post_id;

SELECT p.post_id, p.content, COUNT(l.like_id) AS like_count
FROM posts p
LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content
ORDER BY p.post_id;

SELECT u.username, p.post_id, p.content
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
ORDER BY u.username;

UPDATE users
SET full_name = 'Alice Wanjiru Kimani'
WHERE user_id = 1;

UPDATE posts
SET content = 'Hello world! This is my first post.'
WHERE post_id = 1;

DELETE FROM comments WHERE comment_id = 11;

DELETE FROM posts WHERE post_id = 10;

ALTER TABLE users ADD COLUMN bio TEXT;

ALTER TABLE users ADD COLUMN profile_picture VARCHAR(255);

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);

CREATE INDEX idx_posts_user_id ON posts(user_id);

SELECT u.username, COUNT(p.post_id) AS total_posts
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
GROUP BY u.user_id, u.username
ORDER BY total_posts DESC;

SELECT p.content, u.username, COUNT(l.like_id) AS like_count
FROM posts p
JOIN users u ON p.user_id = u.user_id
LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content, u.username
ORDER BY like_count DESC
LIMIT 5;

SELECT u.user_id, u.username
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
WHERE p.post_id IS NULL;

SELECT u.username, p.content, c.comment_text
FROM posts p
JOIN users u    ON p.user_id = u.user_id
JOIN comments c ON p.post_id = c.post_id
ORDER BY p.post_id;