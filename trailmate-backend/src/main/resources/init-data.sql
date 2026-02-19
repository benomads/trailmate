-- TrailMate Database Initialization Script
-- Run this script to create the database and initial data

-- Create database (run as superuser)
-- CREATE DATABASE trailmate;

-- Connect to trailmate database and run the following:

-- Users table (will be auto-created by JPA, but here for reference)
-- CREATE TABLE IF NOT EXISTS users (
--     id SERIAL PRIMARY KEY,
--     name VARCHAR(255) NOT NULL,
--     email VARCHAR(255) NOT NULL UNIQUE,
--     password VARCHAR(255) NOT NULL,
--     experience VARCHAR(100),
--     level INTEGER DEFAULT 1,
--     location VARCHAR(255),
--     bio TEXT,
--     avatar VARCHAR(500),
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- Sample trails data
INSERT INTO trails (name, location, difficulty, distance, duration, rating, participants, description, ai_recommendation, image_url)
VALUES 
    ('Mountain Peak Trail', 'Rocky Mountains, CO', 'Hard', '12.5 km', '6 hours', 4.8, 156, 'A challenging trail with stunning summit views', 'Best for experienced hikers. Bring plenty of water.', 'https://images.unsplash.com/photo-1454496522488-7a8e488e8606'),
    ('Forest Loop', 'Redwood National Park, CA', 'Easy', '5.2 km', '2 hours', 4.5, 423, 'Peaceful walk through ancient redwood forest', 'Great for families. Shaded path, comfortable year-round.', 'https://images.unsplash.com/photo-1448375240586-882707db888b'),
    ('Lakeside Path', 'Lake Tahoe, NV', 'Moderate', '8.7 km', '3.5 hours', 4.7, 289, 'Beautiful trail along the crystal-clear lake', 'Perfect for photography. Early morning offers best lighting.', 'https://images.unsplash.com/photo-1439066615861-d1af74d74000'),
    ('Desert Canyon', 'Grand Canyon, AZ', 'Hard', '15.3 km', '8 hours', 4.9, 98, 'Epic canyon views with steep descents', 'Start before sunrise. Not recommended in summer.', 'https://images.unsplash.com/photo-1474044159687-1ee9f3a51722'),
    ('Coastal Bluffs', 'Big Sur, CA', 'Moderate', '6.8 km', '3 hours', 4.6, 312, 'Dramatic ocean views along rugged coastline', 'Watch for wildlife. Whale watching possible in winter.', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e')
ON CONFLICT DO NOTHING;

-- Sample trail tags
INSERT INTO trail_tags (trail_id, tag)
SELECT id, tag FROM trails, unnest(ARRAY['Mountains', 'Summit', 'Views']) as tag WHERE name = 'Mountain Peak Trail'
ON CONFLICT DO NOTHING;

INSERT INTO trail_tags (trail_id, tag)
SELECT id, tag FROM trails, unnest(ARRAY['Forest', 'Family', 'Easy']) as tag WHERE name = 'Forest Loop'
ON CONFLICT DO NOTHING;

-- Sample partners
INSERT INTO partners (name, experience, location, distance, avatar, shared_trails, mutual_friends, preferred_difficulty, verified)
VALUES 
    ('Alex Chen', 'Advanced', 'Denver, CO', 2.5, 'https://randomuser.me/api/portraits/men/1.jpg', 12, 5, 'Hard', true),
    ('Sarah Johnson', 'Intermediate', 'San Francisco, CA', 5.0, 'https://randomuser.me/api/portraits/women/2.jpg', 8, 3, 'Moderate', true),
    ('Mike Wilson', 'Beginner', 'Los Angeles, CA', 8.2, 'https://randomuser.me/api/portraits/men/3.jpg', 3, 1, 'Easy', false)
ON CONFLICT DO NOTHING;

-- Sample group hikes
INSERT INTO group_hikes (title, trail_name, date, time, difficulty, current_participants, max_participants, organizer_avatar, image_url)
VALUES 
    ('Weekend Summit Adventure', 'Mountain Peak Trail', '2026-02-15', '06:00 AM', 'Hard', 8, 15, 'https://randomuser.me/api/portraits/men/1.jpg', 'https://images.unsplash.com/photo-1454496522488-7a8e488e8606'),
    ('Family Forest Walk', 'Forest Loop', '2026-02-20', '10:00 AM', 'Easy', 12, 20, 'https://randomuser.me/api/portraits/women/2.jpg', 'https://images.unsplash.com/photo-1448375240586-882707db888b'),
    ('Sunset Lake Hike', 'Lakeside Path', '2026-02-22', '04:00 PM', 'Moderate', 6, 10, 'https://randomuser.me/api/portraits/men/3.jpg', 'https://images.unsplash.com/photo-1439066615861-d1af74d74000')
ON CONFLICT DO NOTHING;

SELECT 'Database initialized successfully!' as status;
