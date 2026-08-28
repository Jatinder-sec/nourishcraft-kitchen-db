-- ============================================
-- NourishCraft Kitchen — Analytical Queries
-- ============================================

-- QUERY 1: Find all ingredients needed for a specific dish
SELECT
    i.ingredientName,
    di.quantity,
    di.unit
FROM dish_ingredients di
JOIN ingredients i ON di.ingredientID = i.ingredientID
JOIN dishes d ON di.dishID = d.dishID
WHERE d.dishName = 'High-Protein Salmon & Quinoa';

-- QUERY 2: Calculate total protein for a specific dish
SELECT
    d.dishName,
    ROUND(SUM((di.quantity * ctg.gramsEquivalent * i.protein) / 100), 2) AS totalProtein_g
FROM dish_ingredients di
JOIN dishes d ON di.dishID = d.dishID
JOIN ingredients i ON di.ingredientID = i.ingredientID
JOIN convert_to_grams ctg ON di.unit = ctg.unit
WHERE d.dishName = 'High-Protein Salmon & Quinoa';

-- QUERY 3: Find all dishes that use a primary protein ingredient (>20g protein per 100g)
SELECT DISTINCT
    d.dishName,
    d.cuisineType,
    d.mealType
FROM dishes d
JOIN dish_ingredients di ON d.dishID = di.dishID
JOIN ingredients i ON di.ingredientID = i.ingredientID
WHERE i.protein > 20.00
ORDER BY d.dishName;

-- QUERY 4: Full nutritional breakdown for every dish
SELECT
    d.dishName,
    d.mealType,
    ROUND(SUM((di.quantity * ctg.gramsEquivalent * i.calories) / 100), 2) AS totalCalories,
    ROUND(SUM((di.quantity * ctg.gramsEquivalent * i.protein) / 100), 2) AS totalProtein_g,
    ROUND(SUM((di.quantity * ctg.gramsEquivalent * i.carbohydrates) / 100), 2) AS totalCarbs_g,
    ROUND(SUM((di.quantity * ctg.gramsEquivalent * i.sodium) / 100), 2) AS totalSodium_mg,
    ROUND(SUM((di.quantity * ctg.gramsEquivalent * i.cholesterol) / 100), 2) AS totalCholesterol_mg
FROM dishes d
JOIN dish_ingredients di ON d.dishID = di.dishID
JOIN ingredients i ON di.ingredientID = i.ingredientID
JOIN convert_to_grams ctg ON di.unit = ctg.unit
GROUP BY d.dishID, d.dishName, d.mealType
ORDER BY totalCalories DESC;

-- QUERY 5: Find all allergen-safe dishes (no peanuts, no eggs)
SELECT DISTINCT
    d.dishName,
    d.cuisineType,
    d.mealType,
    d.description
FROM dishes d
WHERE d.dishID NOT IN (
    SELECT di.dishID
    FROM dish_ingredients di
    JOIN ingredients i ON di.ingredientID = i.ingredientID
    WHERE i.hasPeanuts = TRUE OR i.hasEggs = TRUE
)
ORDER BY d.mealType, d.dishName;

-- QUERY 6: Rank chefs by number of batch deliveries handled
SELECT
    c.chefName,
    c.specialization,
    COUNT(db.batchID) AS totalBatchesHandled
FROM chefs c
LEFT JOIN deliver_batch db ON c.chefID = db.chefID
GROUP BY c.chefID, c.chefName, c.specialization
ORDER BY totalBatchesHandled DESC;

-- QUERY 7: Rank dishes by total number of orders across all deliveries
SELECT
    d.dishName,
    d.cuisineType,
    SUM(bd.numOrdersForDish) AS totalOrders
FROM batch_dishes bd
JOIN dishes d ON bd.dishID = d.dishID
GROUP BY d.dishID, d.dishName, d.cuisineType
ORDER BY totalOrders DESC;

-- QUERY 8: Find all dishes matching a client's preferred diet plan
-- Example: FitLife Gym prefers High-Protein
SELECT
    cl.clientName,
    cl.clientType,
    dp.planName AS preferredPlan,
    d.dishName,
    d.cuisineType,
    d.mealType
FROM clients cl
JOIN diet_plans dp ON cl.preferredDietPlanID = dp.dietPlanID
JOIN dish_dietPlan ddp ON dp.dietPlanID = ddp.dietPlanID
JOIN dishes d ON ddp.dishID = d.dishID
WHERE cl.clientName = 'FitLife Gym'
ORDER BY d.mealType, d.dishName;

-- QUERY 9: Verify Keto-tagged dishes actually meet the 20g max-carb rule per ingredient
-- If this returns no rows, all Keto dishes are compliant with Business Rule 2
SELECT DISTINCT
    d.dishName,
    i.ingredientName,
    i.carbohydrates AS carbsPer100g
FROM dishes d
JOIN dish_dietPlan ddp ON d.dishID = ddp.dishID
JOIN diet_plans dp ON ddp.dietPlanID = dp.dietPlanID
JOIN dish_ingredients di ON d.dishID = di.dishID
JOIN ingredients i ON di.ingredientID = i.ingredientID
WHERE dp.planName = 'Keto'
  AND i.carbohydrates > dp.maxCarbs
ORDER BY d.dishName;

-- QUERY 10: Rank suppliers by how many distinct dishes use their ingredients
SELECT
    s.supplierName,
    s.region,
    COUNT(DISTINCT di.dishID) AS dishesSupplied
FROM suppliers s
JOIN ingredients i ON s.supplierID = i.supplierID
JOIN dish_ingredients di ON i.ingredientID = di.ingredientID
GROUP BY s.supplierID, s.supplierName, s.region
ORDER BY dishesSupplied DESC;
