/* =====================================================================
   Silver Fox: load the full menu into the database.

   Safe to run more than once and safe if you already have menu data:
   - a category is only added if no category with that name exists
   - a dish is only added if that category doesn't already have it
   - options (sizes / choices) are only added to dishes that have none
   Run AFTER 02-booking-orders-staff.sql.
   ===================================================================== */
USE SilverFoxDb;
GO
SET NOCOUNT ON;
DECLARE @cat INT, @item INT;
/* Use the drinks label your database already uses (e.g. 'Drink' or 'Drinks'), or 'Drink' if there are none yet. */
DECLARE @drinkType NVARCHAR(10) = ISNULL((SELECT TOP 1 MenuType FROM dbo.MenuCategories WHERE MenuType <> N'Food'), N'Drink');


/* ---- The Late Breakfast Club ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'The Late Breakfast Club')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'The Late Breakfast Club', N'Served 10:00–13:00. Every breakfast comes with a regular cappuccino or a glass of orange juice.', 1);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'The Late Breakfast Club';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Egg on Ciabatta')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Egg on Ciabatta', N'Scrambled or fried eggs on toasted ciabatta.', 50, 1, 0, 1);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Egg on Ciabatta';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Choice', N'Scrambled', NULL, 1), (@item, N'Choice', N'Fried', NULL, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Breakfast Bun')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Breakfast Bun', N'Egg, bacon & mozzarella.', 55, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'The Simple Fox')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'The Simple Fox', N'1 egg, 2 slices of bacon, fried tomato & 1 slice of ciabatta.', 55, 1, 0, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'The Big Fox')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'The Big Fox', N'2 eggs, 4 slices of bacon, mushrooms, fried tomato & 2 slices of ciabatta.', 85, 1, 0, 4);

/* ---- Starters ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Starters')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'Starters', N'Perfect to start, or to share.', 2);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Starters';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Peri-Peri Chicken Livers')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Peri-Peri Chicken Livers', N'Tender chicken livers in a creamy peri-peri sauce, served with ciabatta.', 69, 1, 0, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Creamy Mussels (starter)')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Creamy Mussels (starter)', N'Mussels in a garlic cream sauce, served with ciabatta.', 70, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Calamari (starter)')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Calamari (starter)', N'Tender strips, grilled or fried.', 75, 1, 0, 3);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Calamari (starter)';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Choice', N'Grilled', NULL, 1), (@item, N'Choice', N'Fried', NULL, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Jalapeño Poppers')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Jalapeño Poppers', N'Jalapeños stuffed with cheese.', 75, 1, 0, 4);

/* ---- Build a Platter ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Build a Platter')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'Build a Platter', N'Great to share. Served with chips. Minimum of 2 items per platter.', 3);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Build a Platter';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Cheese Grillers')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Cheese Grillers', NULL, 45, 1, 0, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Onion Rings')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Onion Rings', NULL, 45, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Mince Samoosa')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Mince Samoosa', NULL, 49, 1, 0, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Crumbed Chicken Strips')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Crumbed Chicken Strips', NULL, 65, 1, 0, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Crumbed Chicken Wings')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Crumbed Chicken Wings', NULL, 65, 1, 0, 5);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Crumbed Mushrooms')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Crumbed Mushrooms', NULL, 69, 1, 0, 6);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'3 Queen Prawns')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'3 Queen Prawns', NULL, 70, 1, 0, 7);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Calamari Strips')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Calamari Strips', NULL, 75, 1, 0, 8);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Steak Strips')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Steak Strips', NULL, 75, 1, 0, 9);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Pork Ribs')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Pork Ribs', NULL, 90, 1, 0, 10);

/* ---- The Main Event ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'The Main Event')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'The Main Event', NULL, 4);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'The Main Event';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Chicken Strips')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Chicken Strips', N'Tender chicken fillet in golden crumbs, served with chips or veg.', 75, 1, 0, 1);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Chicken Strips';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Choice', N'Chips', NULL, 1), (@item, N'Choice', N'Veg', NULL, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Peri-Peri Livers')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Peri-Peri Livers', N'Tender chicken livers in a rich creamy sauce, served with creamy mash.', 109, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Prego Roll')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Prego Roll', N'Sirloin or chicken in our signature marinade, on a fresh roll with chips.', 99, 1, 0, 3);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Prego Roll';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Size', N'Sirloin', 115, 1), (@item, N'Size', N'Chicken', 99, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Chicken Schnitzel')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Chicken Schnitzel', N'Crumbed fried chicken fillets topped with a sauce of your choice, with chips & veg.', 120, 1, 0, 4);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Chicken Schnitzel';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Choice', N'Cheese sauce', NULL, 1), (@item, N'Choice', N'Mushroom sauce', NULL, 2), (@item, N'Choice', N'Pepper sauce', NULL, 3), (@item, N'Choice', N'Garlic sauce', NULL, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Steak, Egg & Chips')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Steak, Egg & Chips', N'A proper steak with a fried egg and chips.', 109, 1, 0, 5);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Steak, Egg & Chips';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Size', N'200g Sirloin', 109, 1), (@item, N'Size', N'300g Rump', 139, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Saucy Pork Ribs')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Saucy Pork Ribs', N'Basted in our house sauce, with chips or veg.', 170, 1, 0, 6);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Saucy Pork Ribs';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Size', N'500g', 170, 1), (@item, N'Size', N'1kg', 280, 2), (@item, N'Choice', N'Chips', NULL, 3), (@item, N'Choice', N'Veg', NULL, 4);

/* ---- From the Sea ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'From the Sea')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'From the Sea', NULL, 5);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'From the Sea';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Creamy Mussels')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Creamy Mussels', N'Mussels in a garlic cream sauce, served with ciabatta.', 120, 1, 0, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Calamari Strips (main)')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Calamari Strips (main)', N'Tender calamari strips, grilled or fried, with chips or veg.', 130, 1, 0, 2);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Calamari Strips (main)';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Choice', N'Grilled, chips', NULL, 1), (@item, N'Choice', N'Grilled, veg', NULL, 2), (@item, N'Choice', N'Fried, chips', NULL, 3), (@item, N'Choice', N'Fried, veg', NULL, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Surf & Turf')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Surf & Turf', N'200g sirloin with 3 queen prawns, served with chips or rice & veg.', 175, 1, 0, 3);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Surf & Turf';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Choice', N'Chips', NULL, 1), (@item, N'Choice', N'Rice & veg', NULL, 2);

/* ---- The Burger Den ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'The Burger Den')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'The Burger Den', N'All burgers served with chips. Add a slice of cheese R10 or a sauce R15 under Extras.', 6);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'The Burger Den';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Pure Beef Burger')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Pure Beef Burger', N'Fresh bun with caramelised onions & pickles.', 79, 1, 0, 1);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Pure Beef Burger';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Size', N'125g', 79, 1), (@item, N'Size', N'200g', 130, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Chicken Burger')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Chicken Burger', N'Fresh bun with caramelised onions & pickles.', 99, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Asian Slaw Burger')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Asian Slaw Burger', N'Crumbed chicken fillet with tangy coleslaw & pickles.', 99, 1, 0, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Blue Cheese & Bacon Burger')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Blue Cheese & Bacon Burger', N'200g pure beef patty with blue cheese, bacon, caramelised onions & pickles.', 145, 1, 0, 4);

/* ---- Nacho Business ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Nacho Business')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'Nacho Business', N'Fully loaded nachos, because sharing is optional.', 7);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Nacho Business';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Mixed Cheese Crunch')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Mixed Cheese Crunch', NULL, 99, 1, 0, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Spicy Chicken Crunch')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Spicy Chicken Crunch', NULL, 119, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Mexican Beef Crunch')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Mexican Beef Crunch', NULL, 119, 1, 0, 3);

/* ---- Pizzas & Flatbreads ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Pizzas & Flatbreads')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'Pizzas & Flatbreads', NULL, 8);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Pizzas & Flatbreads';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'The Big Mozza')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'The Big Mozza', N'Classic Margherita.', 60, 1, 0, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Coastal Classic')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Coastal Classic', N'Hawaiian.', 75, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Regina Royale')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Regina Royale', N'Regina.', 75, 1, 0, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Garlic Groove')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Garlic Groove', N'Flatbread.', 80, 1, 0, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Chilli Kick')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Chilli Kick', N'Flatbread.', 85, 1, 0, 5);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Sweet Heat Salami')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Sweet Heat Salami', NULL, 100, 1, 0, 6);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Build Your Own Pizza')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Build Your Own Pizza', N'A large pizza with 16 free toppings to choose from (extras available). Tell us your toppings in the order notes.', 130, 1, 0, 7);

/* ---- Little Foxes ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Little Foxes')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'Little Foxes', N'Kiddies pizzas & plates.', 9);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Little Foxes';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Kiddies Pizza')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Kiddies Pizza', NULL, 55, 1, 0, 1);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Kiddies Pizza';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Choice', N'Margherita', NULL, 1), (@item, N'Choice', N'Hawaiian', NULL, 2), (@item, N'Choice', N'Regina', NULL, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Kids Chicken Strips & Chips')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Kids Chicken Strips & Chips', NULL, 55, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Kids Beef Burger & Chips')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Kids Beef Burger & Chips', NULL, 55, 1, 0, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Kids Cheese Griller & Chips')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Kids Cheese Griller & Chips', NULL, 55, 1, 0, 4);

/* ---- The Sweet Spot ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'The Sweet Spot')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'The Sweet Spot', N'Because life''s sweeter together.', 10);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'The Sweet Spot';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Choco Swirl Scoop')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Choco Swirl Scoop', N'Vanilla ice cream, chocolate sauce & sprinkles.', 60, 1, 0, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Waffle Wonder')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Waffle Wonder', N'Warm waffle, vanilla ice cream, chocolate sauce & sprinkles.', 70, 1, 0, 2);

/* ---- Extras & House Sauces ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Extras & House Sauces')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (N'Food', N'Extras & House Sauces', NULL, 11);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Extras & House Sauces';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'House Sauce')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'House Sauce', NULL, 30, 1, 0, 1);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'House Sauce';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Choice', N'Cheese', NULL, 1), (@item, N'Choice', N'Mushroom', NULL, 2), (@item, N'Choice', N'Pepper', NULL, 3), (@item, N'Choice', N'Garlic', NULL, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Blue Cheese Sauce')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Blue Cheese Sauce', NULL, 40, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Burger: add a sauce')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Burger: add a sauce', NULL, 15, 1, 0, 3);
SELECT @item = ItemId FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Burger: add a sauce';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItemOptions WHERE ItemId = @item)
    INSERT INTO dbo.MenuItemOptions (ItemId, OptionType, Label, Price, SortOrder) VALUES (@item, N'Choice', N'Cheese', NULL, 1), (@item, N'Choice', N'Mushroom', NULL, 2), (@item, N'Choice', N'Pepper', NULL, 3), (@item, N'Choice', N'Garlic', NULL, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Burger: add cheese slice')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Burger: add cheese slice', NULL, 10, 1, 0, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Large Chips')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Large Chips', NULL, 40, 1, 0, 5);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Onion Rings (side)')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Onion Rings (side)', NULL, 40, 1, 0, 6);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Creamy Spinach & Butternut')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Creamy Spinach & Butternut', NULL, 40, 1, 0, 7);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Coleslaw')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Coleslaw', NULL, 25, 1, 0, 8);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Bacon Bits')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Bacon Bits', NULL, 25, 1, 0, 9);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Jalapeños')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Jalapeños', NULL, 10, 1, 0, 10);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'2 Ciabatta Slices')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'2 Ciabatta Slices', NULL, 10, 1, 0, 11);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Cheese Slice')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Cheese Slice', NULL, 10, 1, 0, 12);

/* ---- On Tap ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'On Tap')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'On Tap', NULL, 20);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'On Tap';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Black Label / Castle Lite 300ml')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Black Label / Castle Lite 300ml', NULL, 28, 1, 1, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Black Label / Castle Lite 500ml')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Black Label / Castle Lite 500ml', NULL, 42, 1, 1, 2);

/* ---- Cold Ones ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Cold Ones')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'Cold Ones', NULL, 21);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Cold Ones';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Castle / Hansa / Tafel Lager / Black Label / Castle Lite / Castle Malt / Flying Fish')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Castle / Hansa / Tafel Lager / Black Label / Castle Lite / Castle Malt / Flying Fish', NULL, 32, 1, 1, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Lion Lager 500ml')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Lion Lager 500ml', NULL, 32, 1, 1, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Amstel / Amstel Radler / Castle 0%')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Amstel / Amstel Radler / Castle 0%', NULL, 35, 1, 1, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Castle Lite 500ml')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Castle Lite 500ml', NULL, 37, 1, 1, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Heineken / Heineken 0% / Corona Extra / Corona Zero / Stella Artois')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Heineken / Heineken 0% / Corona Extra / Corona Zero / Stella Artois', NULL, 39, 1, 1, 5);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Windhoek Draught / Windhoek Lager')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Windhoek Draught / Windhoek Lager', NULL, 42, 1, 1, 6);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Heineken Silver')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Heineken Silver', NULL, 44, 1, 1, 7);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Guinness')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Guinness', NULL, 45, 1, 1, 8);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Car Park John')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Car Park John', NULL, 56, 1, 1, 9);

/* ---- Cider House ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Cider House')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'Cider House', NULL, 22);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Cider House';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Bernini Classic / Mimosa / Blush')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Bernini Classic / Mimosa / Blush', NULL, 32, 1, 1, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Brutal Fruit / Smirnoff Spin / Smirnoff Ice')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Brutal Fruit / Smirnoff Spin / Smirnoff Ice', NULL, 34, 1, 1, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Black Crown Dry Lemon / Gin & Tonic / Hunters / Savanna')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Black Crown Dry Lemon / Gin & Tonic / Hunters / Savanna', NULL, 39, 1, 1, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Jane Doe Ginger / Lemonade')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Jane Doe Ginger / Lemonade', NULL, 65, 1, 1, 4);

/* ---- Fox Tails (cocktails) ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Fox Tails (cocktails)')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'Fox Tails (cocktails)', NULL, 23);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Fox Tails (cocktails)';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Rock Shandy / Steelworx Non-Alc')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Rock Shandy / Steelworx Non-Alc', NULL, 45, 1, 0, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Steelworx')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Steelworx', NULL, 60, 1, 1, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Aperol Spritz / Cosmopolitan / Mango Daiquiri / Sex on the Beach / Strawberry Daiquiri')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Aperol Spritz / Cosmopolitan / Mango Daiquiri / Sex on the Beach / Strawberry Daiquiri', NULL, 75, 1, 1, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Espresso Martini / Margarita')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Espresso Martini / Margarita', NULL, 80, 1, 1, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Bamboozled / Bloody Mary / Long Island')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Bamboozled / Bloody Mary / Long Island', NULL, 85, 1, 1, 5);

/* ---- Fox Tails Jugs ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Fox Tails Jugs')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'Fox Tails Jugs', NULL, 24);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Fox Tails Jugs';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Tequila Sunrise')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Tequila Sunrise', NULL, 75, 1, 1, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Sparkling Cosmo')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Sparkling Cosmo', NULL, 120, 1, 1, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Cranberry Margarita')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Cranberry Margarita', NULL, 140, 1, 1, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Taste The Rainbow')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Taste The Rainbow', NULL, 140, 1, 1, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Cape Sunset')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Cape Sunset', NULL, 150, 1, 1, 5);

/* ---- The Brandy Cabinet ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'The Brandy Cabinet')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'The Brandy Cabinet', NULL, 25);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'The Brandy Cabinet';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Klipdrift / KWV 3YO / Richelieu')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Klipdrift / KWV 3YO / Richelieu', NULL, 19, 1, 1, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Klipdrift Premium')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Klipdrift Premium', NULL, 22, 1, 1, 2);

/* ---- The Whisky Den ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'The Whisky Den')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'The Whisky Den', NULL, 26);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'The Whisky Den';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Black & White / Johnnie Walker Red / Southern Comfort')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Black & White / Johnnie Walker Red / Southern Comfort', NULL, 19, 1, 1, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Ballantine''s / Bells / J&B')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Ballantine''s / Bells / J&B', NULL, 20, 1, 1, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Tullamore Dew')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Tullamore Dew', NULL, 23, 1, 1, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Jack Daniel''s / Apple / Honey')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Jack Daniel''s / Apple / Honey', NULL, 25, 1, 1, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Gentleman Jack')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Gentleman Jack', NULL, 30, 1, 1, 5);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Jameson')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Jameson', NULL, 32, 1, 1, 6);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Johnnie Walker Black')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Johnnie Walker Black', NULL, 36, 1, 1, 7);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Jameson Select Reserve / Monkey Shoulder')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Jameson Select Reserve / Monkey Shoulder', NULL, 38, 1, 1, 8);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Glenfiddich')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Glenfiddich', NULL, 48, 1, 1, 9);

/* ---- The Gin Joint ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'The Gin Joint')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'The Gin Joint', NULL, 27);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'The Gin Joint';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Inagin Classic / Gordon''s')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Inagin Classic / Gordon''s', NULL, 20, 1, 1, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Cape to Rio')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Cape to Rio', NULL, 25, 1, 1, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Tanqueray')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Tanqueray', NULL, 25, 1, 1, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Bulldog Gin')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Bulldog Gin', NULL, 30, 1, 1, 4);

/* ---- Vodka Vault ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Vodka Vault')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'Vodka Vault', NULL, 28);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Vodka Vault';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Smirnoff')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Smirnoff', NULL, 20, 1, 1, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'SKYY Strawberry / SKYY Original')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'SKYY Strawberry / SKYY Original', NULL, 25, 1, 1, 2);

/* ---- Rum Runners ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Rum Runners')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'Rum Runners', NULL, 29);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Rum Runners';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Bacardi / Captain Morgan / Malibu / Spiced Gold')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Bacardi / Captain Morgan / Malibu / Spiced Gold', NULL, 19, 1, 1, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Stroh Rum')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Stroh Rum', NULL, 36, 1, 1, 2);

/* ---- Shot Clock ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Shot Clock')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'Shot Clock', NULL, 30);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Shot Clock';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Amarula')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Amarula', NULL, 20, 1, 1, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Banana / Cactus Jack / Peach Schnapps / Peppermint / Springbokkie / Strawberry Lips & more')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Banana / Cactus Jack / Peach Schnapps / Peppermint / Springbokkie / Strawberry Lips & more', NULL, 20, 1, 1, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Chappy / Frangelico / I.O.U / Jack Daniel''s Fire / Black Sambuca / Oyster')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Chappy / Frangelico / I.O.U / Jack Daniel''s Fire / Black Sambuca / Oyster', NULL, 25, 1, 1, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Jose Cuervo Silver / Gold / Ponchos')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Jose Cuervo Silver / Gold / Ponchos', NULL, 29, 1, 1, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Disaronno / Jägermeister / Kahlúa')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Disaronno / Jägermeister / Kahlúa', NULL, 30, 1, 1, 5);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Shanky''s Whip')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Shanky''s Whip', NULL, 32, 1, 1, 6);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'El Jimador Tequila')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'El Jimador Tequila', NULL, 34, 1, 1, 7);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Espolon Tequila')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Espolon Tequila', NULL, 48, 1, 1, 8);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Don Julio')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Don Julio', NULL, 75, 1, 1, 9);

/* ---- Soft Stuff ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Soft Stuff')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'Soft Stuff', NULL, 31);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Soft Stuff';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Still / Sparkling Water')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Still / Sparkling Water', NULL, 22, 1, 0, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Coke range / Cream Soda / Fanta / Sprite / Fitch & Leedes')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Coke range / Cream Soda / Fanta / Sprite / Fitch & Leedes', NULL, 25, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Cappy Breakfast Blend / Orange Juice')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Cappy Breakfast Blend / Orange Juice', NULL, 32, 1, 0, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Red Bull / Appletizer / Grapetiser')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Red Bull / Appletizer / Grapetiser', NULL, 38, 1, 0, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Tomato Cocktail')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Tomato Cocktail', NULL, 40, 1, 0, 5);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Coke / Coke Zero / Sprite (1L)')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Coke / Coke Zero / Sprite (1L)', NULL, 42, 1, 0, 6);

/* ---- The Coffee Corner ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'The Coffee Corner')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'The Coffee Corner', NULL, 32);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'The Coffee Corner';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Espresso Single')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Espresso Single', NULL, 24, 1, 0, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Americano / Tea / Espresso Double')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Americano / Tea / Espresso Double', NULL, 31, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Cappuccino / Red Cappuccino / Decaf')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Cappuccino / Red Cappuccino / Decaf', NULL, 35, 1, 0, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Latte')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Latte', NULL, 38, 1, 0, 4);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Hot Chocolate')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Hot Chocolate', NULL, 39, 1, 0, 5);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Jumbo Americano')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Jumbo Americano', NULL, 40, 1, 0, 6);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Jumbo Cappuccino')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Jumbo Cappuccino', NULL, 46, 1, 0, 7);

/* ---- Sweet Finish ---- */
IF NOT EXISTS (SELECT 1 FROM dbo.MenuCategories WHERE Name = N'Sweet Finish')
    INSERT INTO dbo.MenuCategories (MenuType, Name, Description, SortOrder) VALUES (@drinkType, N'Sweet Finish', NULL, 33);
SELECT @cat = CategoryId FROM dbo.MenuCategories WHERE Name = N'Sweet Finish';
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Milkshake, small (chocolate, vanilla, strawberry, salted caramel, bubblegum)')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Milkshake, small (chocolate, vanilla, strawberry, salted caramel, bubblegum)', NULL, 40, 1, 0, 1);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Milkshake, large')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Milkshake, large', NULL, 55, 1, 0, 2);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Don Pedro (J&B / Bells / Jameson)')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Don Pedro (J&B / Bells / Jameson)', NULL, 70, 1, 1, 3);
IF NOT EXISTS (SELECT 1 FROM dbo.MenuItems WHERE CategoryId = @cat AND Name = N'Irish Coffee (Kahlúa / Amarula / Frangelico)')
    INSERT INTO dbo.MenuItems (CategoryId, Name, Description, Price, IsAvailable, IsAlcohol, SortOrder) VALUES (@cat, N'Irish Coffee (Kahlúa / Amarula / Frangelico)', NULL, 70, 1, 1, 4);

GO
PRINT 'Silver Fox menu loaded.';
