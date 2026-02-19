-- =====================================================
-- TrailMate Database Schema
-- Run this in Supabase SQL Editor
-- =====================================================

-- 1. TRAILS TABLE
CREATE TABLE IF NOT EXISTS trails (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    difficulty TEXT,
    distance TEXT,
    duration TEXT,
    rating DECIMAL(2,1),
    participants INT DEFAULT 0,
    description TEXT,
    tags TEXT[],
    ai_recommendation TEXT,
    image_url TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- 2. PARTNERS TABLE
CREATE TABLE IF NOT EXISTS partners (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    age INT,
    location TEXT,
    rating DECIMAL(2,1),
    hike_count INT DEFAULT 0,
    experience TEXT,
    interests TEXT[],
    upcoming_hikes TEXT[],
    compatibility INT,
    last_active TEXT,
    bio TEXT,
    avatar TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- 3. GROUP HIKES TABLE
CREATE TABLE IF NOT EXISTS group_hikes (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    date TEXT,
    spots_available INT,
    organizer TEXT,
    organizer_avatar TEXT,
    organizer_rating DECIMAL(2,1),
    difficulty TEXT,
    location TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- 4. PRODUCTS TABLE
CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    brand TEXT,
    price DECIMAL(10,2),
    original_price DECIMAL(10,2),
    rating DECIMAL(2,1),
    reviews INT DEFAULT 0,
    category TEXT,
    condition TEXT,
    features TEXT[],
    seller_name TEXT,
    seller_type TEXT,
    seller_location TEXT,
    seller_rating DECIMAL(2,1),
    ai_recommendation TEXT,
    image_url TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- 5. EXTEND USERS TABLE WITH PROFILE FIELDS
ALTER TABLE users ADD COLUMN IF NOT EXISTS experience TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS level INT DEFAULT 1;
ALTER TABLE users ADD COLUMN IF NOT EXISTS location TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS member_since TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS avatar TEXT;

-- =====================================================
-- SAMPLE DATA
-- =====================================================

-- Insert Trails
INSERT INTO trails (name, location, difficulty, distance, duration, rating, participants, description, tags, ai_recommendation, image_url) VALUES
('Кокшетау Тауы', 'Акмола область, Казахстан', 'Moderate', '8.5', '3-4 часа', 4.8, 24, 'Красивый маршрут в горах с потрясающими видами.', ARRAY['Горные виды', 'Фотография', 'Дикая природа'], 'Отлично подходит для вашего среднего уровня подготовки!', 'https://images.unsplash.com/photo-1686644639739-9e22b9d49b1f?w=1080'),
('Тропа БАО', 'Алматы, Казахстан', 'Easy', '5.2', '2-3 часа', 4.6, 18, 'Семейный маршрут вокруг живописного озера.', ARRAY['Озеро', 'Семейный', 'Пикник'], 'Идеально для начинающих!', 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=1080'),
('Пик Талгар', 'Алматинская область, Казахстан', 'Hard', '12.8', '6-8 часов', 4.9, 8, 'Сложный маршрут на вершину.', ARRAY['Вершина', 'Вызов', 'Панорама'], 'Продвинутый маршрут для опытных туристов!', 'https://images.unsplash.com/photo-1464207687429-7505649dae38?w=1080');

-- Insert Partners
INSERT INTO partners (name, age, location, rating, hike_count, experience, interests, upcoming_hikes, compatibility, last_active, bio, avatar) VALUES
('Айгерім Телеуова', 28, 'Алматы, Казахстан', 4.9, 47, 'Advanced', ARRAY['Горные походы', 'Фотография'], ARRAY['Кокшетау Тауы'], 95, '2 часа назад', 'Энтузиаст гор и фотограф.', 'АТ'),
('Дмитрий Волков', 32, 'Астана, Казахстан', 4.8, 63, 'Intermediate', ARRAY['Альпинизм', 'Кемпинг'], ARRAY['Боровое'], 87, '1 день назад', 'Ищу компанию для походов.', 'ДВ'),
('Елена Смирнова', 25, 'Караганда, Казахстан', 4.7, 29, 'Beginner', ARRAY['Фотография природы', 'Птицы'], ARRAY['Каркаралы'], 82, 'Активна сейчас', 'Новичок в походах.', 'ЕС');

-- Insert Group Hikes
INSERT INTO group_hikes (title, date, spots_available, organizer, organizer_avatar, organizer_rating, difficulty, location) VALUES
('Восхождение на Кокшетау', '2-3 ноября 2024', 3, 'Айгерім Телеуова', 'АТ', 4.9, 'Hard', 'Акмола область'),
('Рассветный поход - БАО', '28 октября 2024', 5, 'Дмитрий Волков', 'ДВ', 4.8, 'Easy', 'Алматы');

-- Insert Products
INSERT INTO products (name, brand, price, original_price, rating, reviews, category, condition, features, seller_name, seller_type, seller_location, seller_rating, ai_recommendation, image_url) VALUES
('Рюкзак Summit Pro 40л', 'Mountain Gear', 159.99, 199.99, 4.8, 124, 'Рюкзаки', 'New', ARRAY['Водонепроницаемый', 'Легкий'], 'Магазин горного снаряжения', 'Shop', 'Алматы, Казахстан', 4.9, 'Идеальный размер для ваших походов!', 'https://images.unsplash.com/photo-1622260614927-2cd828a0ed69?w=1080'),
('Треккинговые ботинки', 'OutdoorX', 189.99, 249.99, 4.9, 89, 'Обувь', 'New', ARRAY['Водонепроницаемые', 'Vibram'], 'Магазин для туристов', 'Shop', 'Астана, Казахстан', 4.8, 'Отличная поддержка голеностопа!', 'https://images.unsplash.com/photo-1542834281-0de3e5c4e93f?w=1080'),
('Всепогодная куртка', 'Alpine', 129.99, NULL, 4.7, 56, 'Одежда', 'Like New', ARRAY['Дышащая', 'Водонепроницаемая'], 'Иван Петров', 'Individual', 'Караганда, Казахстан', 4.9, 'Отлично для горной погоды!', 'https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=1080');

-- Done! All tables created and sample data inserted.
