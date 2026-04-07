-- NutriTrack Database Schema
-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS nutritrack;
USE nutritrack;

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    weight DECIMAL(5,2),
    height INT,
    daily_calorie_goal INT DEFAULT 2000,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Food table (for food database)
CREATE TABLE food (
    id INT AUTO_INCREMENT PRIMARY KEY,
    food_name VARCHAR(100) NOT NULL,
    calories INT NOT NULL,
    protein DECIMAL(5,2) NOT NULL,
    carbs DECIMAL(5,2) NOT NULL,
    fats DECIMAL(5,2) NOT NULL,
    category VARCHAR(50)
);

-- Daily logs table
CREATE TABLE daily_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    food_id INT NOT NULL,
    quantity DECIMAL(5,2) NOT NULL, -- in grams
    log_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (food_id) REFERENCES food(id) ON DELETE CASCADE
);

-- Goals table
CREATE TABLE goals (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    goal_type VARCHAR(20) NOT NULL, -- weight_loss, weight_gain, muscle_gain, maintenance
    target_weight DECIMAL(5,2) NOT NULL,
    target_calories INT NOT NULL,
    target_protein DECIMAL(5,2) NOT NULL,
    target_carbs DECIMAL(5,2) NOT NULL,
    target_fats DECIMAL(5,2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Recipes table
CREATE TABLE recipes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    recipe_name VARCHAR(100) NOT NULL,
    instructions TEXT,
    total_calories INT NOT NULL,
    total_protein DECIMAL(5,2) NOT NULL,
    total_carbs DECIMAL(5,2) NOT NULL,
    total_fats DECIMAL(5,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Insert sample food data
INSERT INTO food (food_name, calories, protein, carbs, fats, category) VALUES
('Apple', 52, 0.3, 14.0, 0.2, 'Fruit'),
('Banana', 89, 1.1, 22.8, 0.3, 'Fruit'),
('Chicken Breast', 165, 31.0, 0.0, 3.6, 'Protein'),
('Rice (White)', 130, 2.7, 28.0, 0.3, 'Grains'),
('Eggs', 155, 13.0, 1.1, 11.0, 'Protein'),
('Milk', 42, 3.4, 5.0, 1.0, 'Dairy'),
('Bread (Whole Wheat)', 247, 13.0, 41.0, 4.2, 'Grains'),
('Broccoli', 34, 2.8, 7.0, 0.4, 'Vegetable'),
('Salmon', 208, 20.0, 0.0, 13.0, 'Protein'),
('Oats', 389, 16.9, 66.3, 6.9, 'Grains'),
('Almonds', 579, 21.0, 22.0, 50.0, 'Nuts'),
('Greek Yogurt', 59, 10.0, 3.6, 0.4, 'Dairy'),
('Sweet Potato', 86, 1.6, 20.0, 0.1, 'Vegetable'),
('Tuna', 144, 30.0, 0.0, 1.0, 'Protein'),
('Quinoa', 120, 4.4, 21.0, 1.9, 'Grains'),
('Avocado', 160, 2.0, 9.0, 15.0, 'Fruit'),
('Spinach', 23, 2.9, 3.6, 0.4, 'Vegetable'),
('Turkey Breast', 135, 30.0, 0.0, 1.0, 'Protein'),
('Brown Rice', 111, 2.6, 23.0, 0.9, 'Grains'),
('Cottage Cheese', 98, 11.0, 3.4, 4.3, 'Dairy');

-- Create indexes for better performance
CREATE INDEX idx_daily_logs_user_date ON daily_logs(user_id, log_date);
CREATE INDEX idx_goals_user_active ON goals(user_id, is_active);
CREATE INDEX idx_recipes_user ON recipes(user_id);
CREATE INDEX idx_food_name ON food(food_name);

-- Show the created tables
SHOW TABLES;
