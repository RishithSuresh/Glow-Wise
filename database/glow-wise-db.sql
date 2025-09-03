Show databases;
create database user_db;
use user_db;

-- Create Users Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender ENUM('male', 'female') NOT NULL,
    height FLOAT NOT NULL,
    weight FLOAT NOT NULL,
    activity_level FLOAT NOT NULL
);

-- Create Calorie Data Table
CREATE TABLE calorie_data (
    calorie_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    bmr FLOAT NOT NULL,
    daily_calories FLOAT NOT NULL,
    ideal_weight_min FLOAT NOT NULL,
    ideal_weight_max FLOAT NOT NULL,
    desired_weight FLOAT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Create Meals Table
CREATE TABLE meals (
    meal_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    meal_name VARCHAR(100) NOT NULL,
    quantity FLOAT NOT NULL,
    calories FLOAT NOT NULL,
    date_logged TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Create Food Items Table
CREATE TABLE food_items (
    food_id INT AUTO_INCREMENT PRIMARY KEY,
    food_name VARCHAR(100) UNIQUE NOT NULL,
    calories_per_unit FLOAT NOT NULL,
    unit VARCHAR(50) NOT NULL
);

-- Create Medication & Supplements Table
CREATE TABLE medication_supplements (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    medication_name VARCHAR(100) NOT NULL,
    medication_time TIME NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Create Appointments Table
CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    appointment_type VARCHAR(100) NOT NULL,
    appointment_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Create Lab Tests Table
CREATE TABLE lab_tests (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    test_name VARCHAR(100) NOT NULL,
    test_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Create Health Monitoring Table
CREATE TABLE health_monitoring (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    weight DECIMAL(5,2) NOT NULL,
    blood_pressure VARCHAR(20) NOT NULL,
    fetal_movements INT NOT NULL,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Create Menstrual Cycle Data Table
CREATE TABLE menstrual_cycle (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    last_period_date DATE NOT NULL,
    cycle_length INT NOT NULL,
    ovulation_date DATE NOT NULL,
    fertile_window_start DATE NOT NULL,
    fertile_window_end DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Create Sleep Logs Table
CREATE TABLE sleep_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    bedtime TIME NOT NULL,
    waketime TIME NOT NULL,
    sleep_duration FLOAT NOT NULL,
    sleep_quality VARCHAR(20) NOT NULL,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Mood Logs Table
CREATE TABLE mood_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mood VARCHAR(50) NOT NULL,
    intensity INT NOT NULL,
    note TEXT,
    log_date DATE NOT NULL
);

desc mood_logs;
select * from food_items;
drop table sleep_logs;

CREATE TABLE login (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

ALTER TABLE mood_logs
DROP COLUMN user_id;
truncate TABLE food_items;

INSERT INTO food_items (food_name, calories_per_unit, unit)
VALUES 
    ('potato', 77, '100 grams'),
    ('rice', 130, '100 grams'),
    ('apple', 52, '1 piece'),
    ('banana', 89, '1 piece'),
    ('Watermelon', 24, '100 grams'),
    ('Strawberries', 16, '100 grams'),
    ('Orange', 62, '100 grams'),
    ('Grapes', 69, '100 grams'),
    ('Mango', 60, '100 grams'),
    ('Pineapple', 50, '100 grams'),
    ('Avocado',	160, '100 grams'),
    ('Sweet Potato', 298, '100 grams'),
    ('Broccoli', 28, '100 grams'),
    ('Spinach', 7, '100 grams'),
    ('Carrots',	50, '100 grams'),
    ('Cucumber', 15, '100 grams'),
    ('Bell Peppers', 31, '100 grams'),
    ('Mushrooms', 22, '100 grams'),
    ('Cabbage', 25, '100 grams'),
    ('Tuna', 82, '100 grams'),
    ('Salmon', 206, '100 grams'),
    ('Shrimp', 99, '100 grams'),
    ('Chicken Breast', 164, '100 grams'),
    ('Egg', 65, '100 grams'),
    ('Chickpeas', 106, '100 grams'),
    ('Green Lentils', 96, '100 grams'),
    ('Red Lentils', 103, '100 grams'),
    ('Butter Bean', 96, '100 grams'),
    ('Kidney Bean', 98, '100 grams'),
    ('Black Beans', 132, '100 grams'),
    ('Soybeans', 446, '100 grams'),
    ('Peanuts', 570, '100 grams'),
    ('Cashews', 616, '100 grams'),
    ('Almonds', 616, '100 grams'),
    ('Walnuts', 693, '100 grams'),
    ('Pine Nuts', 700, '100 grams'),
    ('Brown Rice', 128, '100 grams'),
    ('White Rice', 134, '100 grams'),
    ('Quinoa', 96, '100 grams'),
    ('Barley', 354, '100 grams'),
    ('Cornmeal', 362, '100 grams'),
    ('Oats', 129, '100 grams'),
    ('Butter', 139, '100 grams'),
    ('Ricotta Cheese', 32, '100 grams'),
    ('Mozzarella Cheese', 71, '100 grams'),
    ('Blue Cheese', 92, '100 grams'),
    ('Parmesan Cheese', 99, '100 grams'),
    ('Cream', 86, '100 grams'),
    ('Natural Yoghurt', 91, '100 grams'),
    ('Pear', 57, '100 grams'),
    ('Papaya', 43, '100 grams'),
    ('Lychee', 66, '100 grams'),
    ('Guava', 68, '100 grams'),
    ('Dragon Fruit', 50, '100 grams'),
    ('Coconut Flesh', 354, '100 grams'),
    ('Passion Fruit', 97, '100 grams'),
    ('Artichoke', 47, '100 grams'),
    ('Eggplant', 25, '100 grams'),
    ('Turnip', 28, '100 grams'),
    ('Peas', 81, '100 grams'),
    ('Butternut Squash', 45, '100 grams'),
    ('Okra', 33, '100 grams'),
    ('Radishes', 16, '100 grams'),
    ('Cod', 82, '100 grams'),
    ('Mackerel', 205, '100 grams'),
    ('Anchovies', 210, '100 grams'),
    ('Octopus', 164, '100 grams'),
    ('Scallops', 111, '100 grams'),
    ('Duck', 337, '100 grams'),
    ('Veal', 172, '100 grams'),
    ('Bacon', 541, '100 grams'),
    ('Ham', 145, '100 grams'),
    ('Goose', 369, '100 grams'),
    ('Lima Beans', 113, '100 grams'),
    ('Adzuki Beans', 128, '100 grams'),
    ('Green Peas', 81, '100 grams'),
    ('Lentils (Yellow)', 116, '100 grams'),
    ('Black-eyed Peas', 84, '100 grams'),
    ('Pinto Beans', 143, '100 grams'),
    ('Pistachios', 562, '100 grams'),
    ('Flax Seeds', 534, '100 grams'),
    ('Sesame Seeds', 573, '100 grams'),
    ('Pumpkin Seeds', 559, '100 grams'),
    ('Hemp Seeds', 553, '100 grams'),
    ('Sorghum', 339, '100 grams'),
    ('Farro', 355, '100 grams'),
    ('Spelt', 338, '100 grams'),
    ('Wheat Germ', 360, '100 grams'),
    ('Polenta', 70, '100 grams'),
    ('Rice Noodles', 364, '100 grams'),
    ('Brie Cheese', 334, '100 grams'),
    ('Gouda Cheese', 356, '100 grams'),
    ('Swiss Cheese', 380, '100 grams'),
    ('Cream Cheese', 342, '100 grams'),
    ('Yogurt (Low-Fat)', 63, '100 grams'),
    ('Dates', 282, '100 grams'),
    ('Cherries', 50, '100 grams'),
    ('Blackberries', 43, '100 grams'),
    ('Cranberries', 46, '100 grams'),
    ('Persimmons', 70, '100 grams'),
    ('Rambutan', 82, '100 grams'),
    ('Jackfruit', 95, '100 grams'),
    ('Asparagus', 20, '100 grams'),
    ('Sprouts', 43, '100 grams'),
    ('Bok Choy', 13, '100 grams'),
    ('Celery', 14, '100 grams'),
    ('Collard Greens', 32, '100 grams'),
    ('Beets', 43, '100 grams'),
    ('Leeks', 31, '100 grams'),
    ('Haddock', 90, '100 grams'),
    ('Halibut', 176, '100 grams'),
    ('Clams', 148, '100 grams'),
    ('Mussels', 172, '100 grams'),
    ('Oysters', 68, '100 grams'),
    ('Quail', 227, '100 grams'),
    ('Venison', 158, '100 grams'),
    ('Liver (Beef)', 165, '100 grams'),
    ('Meatballs', 290, '100 grams'),
    ('Sausages', 301, '100 grams'),
    ('Mung Beans', 347, '100 grams'),
    ('White Beans', 139, '100 grams'),
    ('Cannellini Beans', 144, '100 grams'),
    ('Edamame', 121, '100 grams'),
    ('Broad Beans', 88, '100 grams'),
    ('Macadamia Nuts', 718, '100 grams'),
    ('Brazil Nuts', 659, '100 grams'),
    ('Pecan Nuts', 691, '100 grams'),
    ('Watermelon Seeds', 557, '100 grams'),
    ('Poppy Seeds', 525, '100 grams'),
    ('Couscous', 112, '100 grams'),
    ('Bulgur Wheat', 83, '100 grams'),
    ('Amaranth', 371, '100 grams'),
    ('Freekeh', 325, '100 grams'),
    ('Teff', 367, '100 grams'),
    ('Mascarpone Cheese', 429, '100 grams'),
    ('Camembert Cheese', 300, '100 grams'),
    ('Halloumi', 321, '100 grams'),
    ('Kefir', 41, '100 grams'),
    ('Heavy Cream', 340, '100 grams'),
    ('Pizza Margherita', 266, '100 grams'),
    ('Spaghetti Carbonara', 155, '100 grams'),
    ('Lasagna', 135, '100 grams'),
    ('Risotto', 130, '100 grams'),
    ('Butter Chicken', 150, '100 grams'),
    ('Dal Tadka', 120, '100 grams'),
    ('Paneer Tikka', 200, '100 grams'),
    ('Biryani', 180, '100 grams'),
    ('Sushi (California Roll)', 93, '100 grams'),
    ('Ramen', 436, '100 grams'),
    ('Tempura', 175, '100 grams'),
    ('Teriyaki Chicken', 130, '100 grams'),
    ('Sweet & Sour Chicken', 250, '100 grams'),
    ('Kung Pao Chicken', 129, '100 grams'),
    ('Fried Rice', 181, '100 grams'),
    ('Spring Rolls', 146, '100 grams'),
    ('Tacos (Beef)', 226, '100 grams'),
    ('Enchiladas', 210, '100 grams'),
    ('Guacamole', 160, '100 grams'),
    ('Quesadillas', 270, '100 grams'),
    ('French Ratatouille', 60, '100 grams'),
    ('Quiche Lorraine', 293, '100 grams'),
    ('Croissant', 406, '100 grams'),
    ('Beef Bourguignon', 151, '100 grams'),
    ('Hummus', 166, '100 grams'),
    ('Greek Salad', 95, '100 grams'),
    ('Falafel', 333, '100 grams'),
    ('Tzatziki', 54, '100 grams'),
    ('Cheeseburger', 295, '100 grams'),
    ('BBQ Ribs', 234, '100 grams'),
    ('Clam Chowder', 162, '100 grams'),
    ('Apple Pie', 237, '100 grams'),
    ('Korean Kimchi', 15, '100 grams'),
    ('Bibimbap', 120, '100 grams'),
    ('Bulgogi (Beef)', 186, '100 grams'),
    ('Japchae', 140, '100 grams'),
    ('Pad Thai', 200, '100 grams'),
    ('Green Curry', 190, '100 grams'),
    ('Tom Yum Soup', 90, '100 grams'),
    ('Mango Sticky Rice', 190, '100 grams'),
    ('Butter Naan', 297, '100 grams'),
    ('Paneer Butter Masala', 215, '100 grams'),
    ('Chole (Chickpea Curry)', 	140, '100 grams'),
    ('Dal Makhani', 120, '100 grams'),
    ('Aloo Paratha', 260, '100 grams'),
    ('Rajma (Kidney Beans Curry)', 120, '100 grams'),
    ('Tandoori Chicken', 150, '100 grams'),
    ('Kadhai Paneer', 190, '100 grams'),
    ('Dosa', 168,'100 grams'),
    ('Idli', 97, '100 grams'),
    ('Sambar', 60, '100 grams'),
    ('Pongal', 120, '100 grams'),
    ('Appam', 110, '100 grams'),
    ('Kerala Fish Curry', 120, '100 grams'),
    ('Momos (Veg)', 160, '100 grams'),
    ('Fish Curry (Bengali)', 120, '100 grams'),
    ('Rasgulla', 186, '100 grams'),
    ('Mishti Doi', 150, '100 grams'),
    ('Pakhala Bhata (Fermented Rice)', 100, '100 grams'),
    ('Litti Chokha', 180, '100 grams'),
    ('Pav Bhaji', 170, '100 grams'),
    ('Dhokla', 160, '100 grams'),
    ('Thepla', 190, '100 grams'),
    ('Goan Prawn Curry', 120, '100 grams'),
    ('Shrikhand', 200, '100 grams'),
    ('Malpua', 300, '100 grams'),
    ('Pani Puri', 200, '100 grams'),
    ('Bhel Puri', 120, '100 grams'),
    ('Vada Pav', 286, '100 grams'),
    ('Sev Puri', 250, '100 grams'),
    ('Kachori', 350, '100 grams'),
    ('Samosa', 308, '100 grams'),
    ('Pakora', 300, '100 grams'),
    ('Masala Papad', 200, '100 grams'),
    ('Bhujia', 550, '100 grams'),
    ('Namak Pare', 250, '100 grams'),
    ('Banana Chips', 530, '100 grams'),
    ('Gulab Jamun', 150, '100 grams'),
    ('Jalebi', 300, '100 grams'),
    ('Barfi', 450, '100 grams'),
    ('Kheer (Rice Pudding)', 134, '100 grams'),
    ('Motichoor Laddoo', 210, '100 grams'),
    ('Mysore Pak', 416, '100 grams'),
    ('Oats (Cooked)', 71, '100 grams'),
    ('Poha (Flattened Rice)', 30, '100 grams'),
    ('Porridge', 67, '100 grams'),
    ('Chole Bhature', 290, '100 grams'),
    ('Upma', 120, '100 grams'),
    ('Uttapam', 190,'100 grams'),
    ('Mango Pickle', 250, '100 grams'),
    ('Lemon Pickle', 150, '100 grams'),
    ('Tamarind Chutney', 120, '100 grams'),
    ('Mint Chutney', 70, '100 grams'),
    ('Peanut Chutney', 180, '100 grams'),
    ('Masala Peanuts', 580, '100 grams'),
    ('Mathri', 490, '100 grams'),
    ('Chakli', 500, '100 grams'),
    ('Puffed Rice', 90, '100 grams'),
    ('Makhana (Fox Nuts)', 347, '100 grams'),
    ('Smoothie Bowl', 95, '100 grams'),
    ('Quinoa Salad', 120, '100 grams'),
    ('Roasted Chickpeas', 180, '100 grams'),
    ('Steamed Vegetables', 45, '100 grams'),
    ('Masala Chai', 70, '100 grams'),
    ('Lassi (Sweet)', 150, '100 grams'),
    ('Buttermilk', 40, '100 grams'),
    ('Jaljeera', 15, '100 grams'),
    ('Filter Coffee', 45, '100 grams'),
    ('Modak', 170, '100 grams'),
    ('Puran Poli', 350, '100 grams'),
    ('Gujiya', 330, '100 grams'),
    ('Ariselu', 400, '100 grams'),
    ('Sandesh', 250, '100 grams');
    
    CREATE TABLE meal_calories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    total_calories DECIMAL(10, 2) NOT NULL,
    timestamp DATETIME NOT NULL
);
