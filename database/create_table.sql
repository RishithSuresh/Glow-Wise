CREATE TABLE IF NOT EXISTS meal_calories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    total_calories DECIMAL(10, 2) NOT NULL,
    timestamp DATETIME NOT NULL
);
