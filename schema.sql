-- ============================================
-- NourishCraft Kitchen — Schema (DDL)
-- ============================================

-- STRONG ENTITIES (no foreign keys first)

CREATE TABLE convert_to_grams (
    unit VARCHAR(20) NOT NULL,
    gramsEquivalent DECIMAL(8,2) NOT NULL CHECK (gramsEquivalent > 0),
    PRIMARY KEY (unit)
);

CREATE TABLE suppliers (
    supplierID INT NOT NULL,
    supplierName VARCHAR(100) NOT NULL,
    contactEmail VARCHAR(100) NOT NULL UNIQUE,
    region VARCHAR(50) NOT NULL,
    PRIMARY KEY (supplierID)
);

CREATE TABLE diet_plans (
    dietPlanID INT NOT NULL,
    planName VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255) NOT NULL,
    maxCarbs DECIMAL(6,2),
    minProtein DECIMAL(6,2),
    maxSodium DECIMAL(6,2),
    PRIMARY KEY (dietPlanID)
);

CREATE TABLE chefs (
    chefID INT NOT NULL,
    chefName VARCHAR(100) NOT NULL,
    specialization VARCHAR(50) NOT NULL,
    PRIMARY KEY (chefID)
);

CREATE TABLE ingredients (
    ingredientID INT NOT NULL,
    ingredientName VARCHAR(100) NOT NULL UNIQUE,
    calories DECIMAL(7,2) NOT NULL CHECK (calories >= 0),
    cholesterol DECIMAL(7,2) NOT NULL CHECK (cholesterol >= 0),
    sodium DECIMAL(7,2) NOT NULL CHECK (sodium >= 0),
    protein DECIMAL(7,2) NOT NULL CHECK (protein >= 0),
    carbohydrates DECIMAL(7,2) NOT NULL CHECK (carbohydrates >= 0),
    hasPeanuts BOOLEAN NOT NULL DEFAULT FALSE,
    hasEggs BOOLEAN NOT NULL DEFAULT FALSE,
    supplierID INT NOT NULL,
    PRIMARY KEY (ingredientID),
    FOREIGN KEY (supplierID) REFERENCES suppliers(supplierID)
);

CREATE TABLE dishes (
    dishID INT NOT NULL,
    dishName VARCHAR(100) NOT NULL UNIQUE,
    cuisineType VARCHAR(50) NOT NULL,
    mealType VARCHAR(20) NOT NULL CHECK (mealType IN ('starter', 'entree', 'dessert')),
    servingSize DECIMAL(7,2) NOT NULL CHECK (servingSize > 0),
    description VARCHAR(255),
    PRIMARY KEY (dishID)
);

CREATE TABLE clients (
    clientID INT NOT NULL,
    clientName VARCHAR(100) NOT NULL,
    clientType VARCHAR(50) NOT NULL CHECK (clientType IN ('gym', 'corporate', 'individual', 'event')),
    preferredDietPlanID INT,
    PRIMARY KEY (clientID),
    FOREIGN KEY (preferredDietPlanID) REFERENCES diet_plans(dietPlanID)
);

CREATE TABLE deliver_batch (
    batchID VARCHAR(30) NOT NULL,
    batchDate DATE NOT NULL,
    timeSlot VARCHAR(30) NOT NULL,
    driverName VARCHAR(100) NOT NULL,
    chefID INT NOT NULL,
    clientID INT NOT NULL,
    PRIMARY KEY (batchID),
    FOREIGN KEY (chefID) REFERENCES chefs(chefID),
    FOREIGN KEY (clientID) REFERENCES clients(clientID),
    UNIQUE (chefID, batchDate, timeSlot)
);

-- WEAK ENTITIES

CREATE TABLE dish_ingredients (
    dishID INT NOT NULL,
    ingredientID INT NOT NULL,
    quantity DECIMAL(8,2) NOT NULL CHECK (quantity > 0),
    unit VARCHAR(20) NOT NULL,
    PRIMARY KEY (dishID, ingredientID),
    FOREIGN KEY (dishID) REFERENCES dishes(dishID),
    FOREIGN KEY (ingredientID) REFERENCES ingredients(ingredientID),
    FOREIGN KEY (unit) REFERENCES convert_to_grams(unit)
);

CREATE TABLE batch_dishes (
    batchID VARCHAR(30) NOT NULL,
    dishID INT NOT NULL,
    numOrdersForDish INT NOT NULL CHECK (numOrdersForDish >= 1),
    PRIMARY KEY (batchID, dishID),
    FOREIGN KEY (batchID) REFERENCES deliver_batch(batchID),
    FOREIGN KEY (dishID) REFERENCES dishes(dishID)
);

CREATE TABLE dish_dietPlan (
    dishID INT NOT NULL,
    dietPlanID INT NOT NULL,
    PRIMARY KEY (dishID, dietPlanID),
    FOREIGN KEY (dishID) REFERENCES dishes(dishID),
    FOREIGN KEY (dietPlanID) REFERENCES diet_plans(dietPlanID)
);
