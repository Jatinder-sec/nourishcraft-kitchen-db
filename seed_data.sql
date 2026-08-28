-- ============================================
-- NourishCraft Kitchen — Sample Data (DML)
-- ============================================

INSERT INTO convert_to_grams (unit, gramsEquivalent) VALUES
('cup', 240.00),
('tbsp', 15.00),
('tsp', 5.00),
('ounce', 28.35),
('gram', 1.00),
('lb', 453.59);

INSERT INTO suppliers (supplierID, supplierName, contactEmail, region) VALUES
(1, 'GreenRoots Farm', 'contact@greenroots.com', 'Northeast'),
(2, 'PureProtein Co.', 'orders@pureprotein.com', 'Midwest'),
(3, 'OliveGrove Imports', 'info@olivegrove.com', 'Southeast'),
(4, 'NutriGrain Supply', 'sales@nutrigrain.com', 'West Coast'),
(5, 'FreshDairy Direct', 'hello@freshdairy.com', 'Midwest');

INSERT INTO diet_plans (dietPlanID, planName, description, maxCarbs, minProtein, maxSodium) VALUES
(1, 'Keto', 'Very low carb, high fat diet to promote ketosis.', 20.00, NULL, NULL),
(2, 'Vegan', 'Plant-based diet with no animal products.', NULL, NULL, NULL),
(3, 'High-Protein', 'Diet focused on high protein intake for muscle building.', NULL, 25.00, NULL),
(4, 'Low-Sodium', 'Reduced sodium diet for heart health.', NULL, NULL, 1.50),
(5, 'Gluten-Free', 'Diet free of gluten for celiac or gluten sensitivity.', NULL, NULL, NULL);

INSERT INTO chefs (chefID, chefName, specialization) VALUES
(1, 'Marcus Reid', 'Keto'),
(2, 'Priya Sharma', 'Vegan'),
(3, 'James Okafor', 'High-Protein'),
(4, 'Sofia Delgado', 'Low-Sodium'),
(5, 'Aiden Park', 'Gluten-Free');

INSERT INTO ingredients (ingredientID, ingredientName, calories, cholesterol, sodium, protein, carbohydrates, hasPeanuts, hasEggs, supplierID) VALUES
(1, 'Chicken Thigh', 209.00, 85.00, 75.00, 26.00, 0.00, FALSE, FALSE, 2),
(2, 'Brown Rice', 216.00, 0.00, 10.00, 5.00, 45.00, FALSE, FALSE, 4),
(3, 'Avocado', 160.00, 0.00, 7.00, 2.00, 9.00, FALSE, FALSE, 1),
(4, 'Olive Oil', 884.00, 0.00, 2.00, 0.00, 0.00, FALSE, FALSE, 3),
(5, 'Spinach', 23.00, 0.00, 79.00, 2.90, 3.60, FALSE, FALSE, 1),
(6, 'Eggs', 155.00, 373.00, 124.00, 13.00, 1.10, FALSE, TRUE, 5),
(7, 'Peanut Butter', 588.00, 0.00, 59.00, 25.00, 20.00, TRUE, FALSE, 4),
(8, 'Salmon Fillet', 208.00, 63.00, 59.00, 20.00, 0.00, FALSE, FALSE, 2),
(9, 'Chickpeas', 164.00, 0.00, 24.00, 8.60, 27.00, FALSE, FALSE, 4),
(10, 'Almond Milk', 17.00, 0.00, 72.00, 0.60, 1.40, FALSE, FALSE, 5),
(11, 'Sweet Potato', 86.00, 0.00, 55.00, 1.60, 20.00, FALSE, FALSE, 1),
(12, 'Ground Turkey', 189.00, 84.00, 82.00, 27.00, 0.00, FALSE, FALSE, 2),
(13, 'Quinoa', 120.00, 0.00, 7.00, 4.40, 21.00, FALSE, FALSE, 4),
(14, 'Coconut Oil', 862.00, 0.00, 0.00, 0.00, 0.00, FALSE, FALSE, 3),
(15, 'Kale', 49.00, 0.00, 38.00, 4.30, 8.80, FALSE, FALSE, 1);

INSERT INTO dishes (dishID, dishName, cuisineType, mealType, servingSize, description) VALUES
(1, 'Keto Avocado Chicken Bowl', 'American', 'entree', 350.00, 'Grilled chicken thigh over greens with fresh avocado and olive oil drizzle.'),
(2, 'Vegan Chickpea Curry', 'Indian', 'entree', 400.00, 'Slow-cooked chickpeas in a rich tomato-coconut curry sauce.'),
(3, 'High-Protein Salmon & Quinoa', 'Mediterranean', 'entree', 420.00, 'Pan-seared salmon served over fluffy quinoa with sauteed kale.'),
(4, 'Low-Sodium Turkey Stir Fry', 'Asian Fusion', 'entree', 380.00, 'Lean ground turkey stir-fried with sweet potato and spinach.'),
(5, 'Gluten-Free Egg & Kale Scramble', 'American', 'starter', 250.00, 'Free-range eggs scrambled with fresh kale and a drizzle of olive oil.'),
(6, 'Vegan Peanut Noodle Bowl', 'Asian Fusion', 'entree', 370.00, 'Rice noodles tossed in a creamy peanut sauce with spinach and chickpeas.'),
(7, 'Keto Salmon Spinach Bake', 'Mediterranean', 'entree', 400.00, 'Baked salmon over a bed of spinach with coconut oil and seasoning.'),
(8, 'High-Protein Turkey & Rice', 'American', 'entree', 450.00, 'Ground turkey with brown rice and kale, high protein meal prep staple.');

INSERT INTO clients (clientID, clientName, clientType, preferredDietPlanID) VALUES
(1, 'FitLife Gym', 'gym', 3),
(2, 'TechCorp Office', 'corporate', 4),
(3, 'Green Plate Events', 'event', 2),
(4, 'John Wellness', 'individual', 1),
(5, 'Sunrise Yoga Studio', 'gym', 5);

INSERT INTO deliver_batch (batchID, batchDate, timeSlot, driverName, chefID, clientID) VALUES
('Batch-2026-05-01', '2026-05-01', '10am-12pm', 'Carlos Diaz', 3, 1),
('Batch-2026-05-02', '2026-05-02', '1pm-3pm', 'Linda Marsh', 4, 2),
('Batch-2026-05-05', '2026-05-05', '10am-12pm', 'Tony Reyes', 2, 3),
('Batch-2026-05-08', '2026-05-08', '3pm-5pm', 'Carlos Diaz', 1, 4),
('Batch-2026-05-10', '2026-05-10', '1pm-3pm', 'Linda Marsh', 5, 5);

-- Dish 1: Keto Avocado Chicken Bowl
INSERT INTO dish_ingredients (dishID, ingredientID, quantity, unit) VALUES
(1, 1, 200.00, 'gram'),
(1, 3, 1.00, 'cup'),
(1, 4, 1.00, 'tbsp'),
(1, 5, 1.00, 'cup');

-- Dish 2: Vegan Chickpea Curry
INSERT INTO dish_ingredients (dishID, ingredientID, quantity, unit) VALUES
(2, 9, 1.50, 'cup'),
(2, 14, 1.00, 'tbsp'),
(2, 5, 0.50, 'cup'),
(2, 10, 0.50, 'cup');

-- Dish 3: High-Protein Salmon & Quinoa
INSERT INTO dish_ingredients (dishID, ingredientID, quantity, unit) VALUES
(3, 8, 6.00, 'ounce'),
(3, 13, 1.00, 'cup'),
(3, 15, 1.00, 'cup'),
(3, 4, 1.00, 'tbsp');

-- Dish 4: Low-Sodium Turkey Stir Fry
INSERT INTO dish_ingredients (dishID, ingredientID, quantity, unit) VALUES
(4, 12, 200.00, 'gram'),
(4, 11, 1.00, 'cup'),
(4, 5, 1.00, 'cup'),
(4, 4, 1.00, 'tbsp');

-- Dish 5: Gluten-Free Egg & Kale Scramble
INSERT INTO dish_ingredients (dishID, ingredientID, quantity, unit) VALUES
(5, 6, 3.00, 'ounce'),
(5, 15, 1.00, 'cup'),
(5, 4, 1.00, 'tsp');

-- Dish 6: Vegan Peanut Noodle Bowl
INSERT INTO dish_ingredients (dishID, ingredientID, quantity, unit) VALUES
(6, 7, 2.00, 'tbsp'),
(6, 9, 1.00, 'cup'),
(6, 5, 1.00, 'cup'),
(6, 10, 0.50, 'cup');

-- Dish 7: Keto Salmon Spinach Bake
INSERT INTO dish_ingredients (dishID, ingredientID, quantity, unit) VALUES
(7, 8, 8.00, 'ounce'),
(7, 5, 2.00, 'cup'),
(7, 14, 1.00, 'tbsp');

-- Dish 8: High-Protein Turkey & Rice
INSERT INTO dish_ingredients (dishID, ingredientID, quantity, unit) VALUES
(8, 12, 200.00, 'gram'),
(8, 2, 1.00, 'cup'),
(8, 15, 1.00, 'cup'),
(8, 4, 1.00, 'tbsp');

INSERT INTO batch_dishes (batchID, dishID, numOrdersForDish) VALUES
('Batch-2026-05-01', 3, 40),
('Batch-2026-05-01', 8, 35),
('Batch-2026-05-02', 4, 50),
('Batch-2026-05-02', 5, 30),
('Batch-2026-05-05', 2, 60),
('Batch-2026-05-05', 6, 45),
('Batch-2026-05-08', 1, 20),
('Batch-2026-05-08', 7, 15),
('Batch-2026-05-10', 5, 25),
('Batch-2026-05-10', 3, 30);

INSERT INTO dish_dietPlan (dishID, dietPlanID) VALUES
(1, 1), (1, 3),
(2, 2), (2, 5),
(3, 3), (3, 5),
(4, 4), (4, 5),
(5, 5), (5, 4),
(6, 2),
(7, 1), (7, 3),
(8, 3);
