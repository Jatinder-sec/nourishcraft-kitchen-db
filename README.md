# NourishCraft Kitchen — Database Design

A relational database design for a health-focused meal prep catering company, built for CSCI-331 (Database Management) at Queens College, CUNY.

## Overview

NourishCraft Kitchen is a meal prep catering business that designs and delivers pre-cooked meals tailored to specific dietary goals (Keto, Vegan, High-Protein, Low-Sodium, Gluten-Free) to gyms, corporate offices, individual subscribers, and events. This project models the full workflow: ingredient sourcing, dish composition, nutritional tracking, and batch delivery logistics.

## Business Rules

The schema enforces the following rules through primary/foreign keys, `CHECK` constraints, and normalization:

1. Every dish must belong to at least one diet plan.
2. A dish cannot be marked Keto if any ingredient exceeds 20g of carbs per 100g.
3. Every ingredient is sourced from exactly one supplier; a supplier can provide many ingredients.
4. Nutritional values (calories, protein, carbs, cholesterol, sodium) are recorded per 100g for every ingredient.
5. Every ingredient has allergen flags for peanuts and eggs.
6. Every batch delivery is assigned to exactly one chef and one client.
7. A chef cannot be double-booked for the same date and time slot.
8. The same dish cannot appear more than once within a single batch delivery.
9. Every client has a preferred diet plan on record.
10. A dish cannot be deleted if it has appeared in a past delivery.

## ER Diagram

![ER Diagram](diagrams/er_diagram.png)

## Design Notes

**Entities:** Eight strong entities — `dishes`, `ingredients`, `convert_to_grams`, `deliver_batch`, `diet_plans`, `suppliers`, `clients`, `chefs`.

- `convert_to_grams` is a lookup table normalizing unit conversions, avoiding redundant gram-weight storage and the update anomalies that would come with it.
- `diet_plans` stores nutritional thresholds (max carbs, min protein, max sodium) so dietary constraints can be enforced programmatically rather than by convention.

**Weak entities** resolve the many-to-many relationships:
- `dish_ingredients` — links dishes to ingredients, storing quantity/unit per dish
- `batch_dishes` — links deliveries to dishes, storing order count per batch
- `dish_dietPlan` — links dishes to the (possibly multiple) diet plans they satisfy

**BCNF:** All tables are in Boyce-Codd Normal Form. Notably, `numOrdersForDish` was originally considered an attribute of `deliver_batch`, but since one delivery contains multiple dishes each with its own order count, that would have created a repeating group — it was moved to `batch_dishes`, keyed on `(batchID, dishID)`, to satisfy BCNF.

## Files

| File | Contents |
|---|---|
| `schema.sql` | DDL — table definitions, keys, constraints |
| `seed_data.sql` | DML — sample data (suppliers, ingredients, dishes, clients, deliveries) |
| `queries.sql` | 10 analytical queries (see below) |
| `diagrams/er_diagram.png` | Entity-relationship diagram |

## How to Run

```sql
-- In order:
psql -d your_database -f schema.sql
psql -d your_database -f seed_data.sql
psql -d your_database -f queries.sql
```
(Written and tested against standard SQL; should run on PostgreSQL or MySQL with minor syntax adjustments.)

## Example Queries

The `queries.sql` file includes 10 queries answering real business questions, including:

- Full nutritional breakdown (calories, protein, carbs, sodium, cholesterol) per dish
- Allergen-safe dish lookup (no peanuts, no eggs)
- Verifying every dish tagged "Keto" actually satisfies the 20g max-carb rule per ingredient
- Ranking chefs by delivery volume and dishes by total orders
- Matching dishes to a client's preferred diet plan
- Ranking suppliers by how many distinct dishes use their ingredients

## Note on this repo

This project was originally completed and tested via a browser-based SQL environment for coursework, so no local application code accompanies it — this repo contains the schema, data, and query design.
