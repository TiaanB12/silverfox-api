namespace SilverFox.Api.Data;

// The Silver Fox menu, used to fill the database the first time the API runs.
// (Generated from the website's js/menu.js.) After that, change the menu in the staff dashboard.
public record SeedOption(string Type, string Label, decimal? Price);
public record SeedItem(string Name, string? Description, decimal Price, bool IsAlcohol, SeedOption[] Options);
public record SeedCategory(string MenuType, string Name, string? Description, SeedItem[] Items);

public static class MenuSeedData
{
    public static readonly SeedCategory[] Categories =
    {
        new("Food", "The Late Breakfast Club", "Served 10:00–13:00. Every breakfast comes with a regular cappuccino or a glass of orange juice.", new SeedItem[]
        {
            new("Egg on Ciabatta", "Scrambled or fried eggs on toasted ciabatta.", 50m, false, new SeedOption[] { new("Choice", "Scrambled", null), new("Choice", "Fried", null) }),
            new("Breakfast Bun", "Egg, bacon & mozzarella.", 55m, false, System.Array.Empty<SeedOption>()),
            new("The Simple Fox", "1 egg, 2 slices of bacon, fried tomato & 1 slice of ciabatta.", 55m, false, System.Array.Empty<SeedOption>()),
            new("The Big Fox", "2 eggs, 4 slices of bacon, mushrooms, fried tomato & 2 slices of ciabatta.", 85m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Food", "Starters", "Perfect to start, or to share.", new SeedItem[]
        {
            new("Peri-Peri Chicken Livers", "Tender chicken livers in a creamy peri-peri sauce, served with ciabatta.", 69m, false, System.Array.Empty<SeedOption>()),
            new("Creamy Mussels (starter)", "Mussels in a garlic cream sauce, served with ciabatta.", 70m, false, System.Array.Empty<SeedOption>()),
            new("Calamari (starter)", "Tender strips, grilled or fried.", 75m, false, new SeedOption[] { new("Choice", "Grilled", null), new("Choice", "Fried", null) }),
            new("Jalapeño Poppers", "Jalapeños stuffed with cheese.", 75m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Food", "Build a Platter", "Great to share. Served with chips. Minimum of 2 items per platter.", new SeedItem[]
        {
            new("Cheese Grillers", null, 45m, false, System.Array.Empty<SeedOption>()),
            new("Onion Rings", null, 45m, false, System.Array.Empty<SeedOption>()),
            new("Mince Samoosa", null, 49m, false, System.Array.Empty<SeedOption>()),
            new("Crumbed Chicken Strips", null, 65m, false, System.Array.Empty<SeedOption>()),
            new("Crumbed Chicken Wings", null, 65m, false, System.Array.Empty<SeedOption>()),
            new("Crumbed Mushrooms", null, 69m, false, System.Array.Empty<SeedOption>()),
            new("3 Queen Prawns", null, 70m, false, System.Array.Empty<SeedOption>()),
            new("Calamari Strips", null, 75m, false, System.Array.Empty<SeedOption>()),
            new("Steak Strips", null, 75m, false, System.Array.Empty<SeedOption>()),
            new("Pork Ribs", null, 90m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Food", "The Main Event", null, new SeedItem[]
        {
            new("Chicken Strips", "Tender chicken fillet in golden crumbs, served with chips or veg.", 75m, false, new SeedOption[] { new("Choice", "Chips", null), new("Choice", "Veg", null) }),
            new("Peri-Peri Livers", "Tender chicken livers in a rich creamy sauce, served with creamy mash.", 109m, false, System.Array.Empty<SeedOption>()),
            new("Prego Roll", "Sirloin or chicken in our signature marinade, on a fresh roll with chips.", 99m, false, new SeedOption[] { new("Size", "Sirloin", 115m), new("Size", "Chicken", 99m) }),
            new("Chicken Schnitzel", "Crumbed fried chicken fillets topped with a sauce of your choice, with chips & veg.", 120m, false, new SeedOption[] { new("Choice", "Cheese sauce", null), new("Choice", "Mushroom sauce", null), new("Choice", "Pepper sauce", null), new("Choice", "Garlic sauce", null) }),
            new("Steak, Egg & Chips", "A proper steak with a fried egg and chips.", 109m, false, new SeedOption[] { new("Size", "200g Sirloin", 109m), new("Size", "300g Rump", 139m) }),
            new("Saucy Pork Ribs", "Basted in our house sauce, with chips or veg.", 170m, false, new SeedOption[] { new("Size", "500g", 170m), new("Size", "1kg", 280m), new("Choice", "Chips", null), new("Choice", "Veg", null) }),
        }),
        new("Food", "From the Sea", null, new SeedItem[]
        {
            new("Creamy Mussels", "Mussels in a garlic cream sauce, served with ciabatta.", 120m, false, System.Array.Empty<SeedOption>()),
            new("Calamari Strips (main)", "Tender calamari strips, grilled or fried, with chips or veg.", 130m, false, new SeedOption[] { new("Choice", "Grilled, chips", null), new("Choice", "Grilled, veg", null), new("Choice", "Fried, chips", null), new("Choice", "Fried, veg", null) }),
            new("Surf & Turf", "200g sirloin with 3 queen prawns, served with chips or rice & veg.", 175m, false, new SeedOption[] { new("Choice", "Chips", null), new("Choice", "Rice & veg", null) }),
        }),
        new("Food", "The Burger Den", "All burgers served with chips. Add a slice of cheese R10 or a sauce R15 under Extras.", new SeedItem[]
        {
            new("Pure Beef Burger", "Fresh bun with caramelised onions & pickles.", 79m, false, new SeedOption[] { new("Size", "125g", 79m), new("Size", "200g", 130m) }),
            new("Chicken Burger", "Fresh bun with caramelised onions & pickles.", 99m, false, System.Array.Empty<SeedOption>()),
            new("Asian Slaw Burger", "Crumbed chicken fillet with tangy coleslaw & pickles.", 99m, false, System.Array.Empty<SeedOption>()),
            new("Blue Cheese & Bacon Burger", "200g pure beef patty with blue cheese, bacon, caramelised onions & pickles.", 145m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Food", "Nacho Business", "Fully loaded nachos, because sharing is optional.", new SeedItem[]
        {
            new("Mixed Cheese Crunch", null, 99m, false, System.Array.Empty<SeedOption>()),
            new("Spicy Chicken Crunch", null, 119m, false, System.Array.Empty<SeedOption>()),
            new("Mexican Beef Crunch", null, 119m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Food", "Pizzas & Flatbreads", null, new SeedItem[]
        {
            new("The Big Mozza", "Classic Margherita.", 60m, false, System.Array.Empty<SeedOption>()),
            new("Coastal Classic", "Hawaiian.", 75m, false, System.Array.Empty<SeedOption>()),
            new("Regina Royale", "Regina.", 75m, false, System.Array.Empty<SeedOption>()),
            new("Garlic Groove", "Flatbread.", 80m, false, System.Array.Empty<SeedOption>()),
            new("Chilli Kick", "Flatbread.", 85m, false, System.Array.Empty<SeedOption>()),
            new("Sweet Heat Salami", null, 100m, false, System.Array.Empty<SeedOption>()),
            new("Build Your Own Pizza", "A large pizza with 16 free toppings to choose from (extras available). Tell us your toppings in the order notes.", 130m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Food", "Little Foxes", "Kiddies pizzas & plates.", new SeedItem[]
        {
            new("Kiddies Pizza", null, 55m, false, new SeedOption[] { new("Choice", "Margherita", null), new("Choice", "Hawaiian", null), new("Choice", "Regina", null) }),
            new("Kids Chicken Strips & Chips", null, 55m, false, System.Array.Empty<SeedOption>()),
            new("Kids Beef Burger & Chips", null, 55m, false, System.Array.Empty<SeedOption>()),
            new("Kids Cheese Griller & Chips", null, 55m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Food", "The Sweet Spot", "Because life's sweeter together.", new SeedItem[]
        {
            new("Choco Swirl Scoop", "Vanilla ice cream, chocolate sauce & sprinkles.", 60m, false, System.Array.Empty<SeedOption>()),
            new("Waffle Wonder", "Warm waffle, vanilla ice cream, chocolate sauce & sprinkles.", 70m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Food", "Extras & House Sauces", null, new SeedItem[]
        {
            new("House Sauce", null, 30m, false, new SeedOption[] { new("Choice", "Cheese", null), new("Choice", "Mushroom", null), new("Choice", "Pepper", null), new("Choice", "Garlic", null) }),
            new("Blue Cheese Sauce", null, 40m, false, System.Array.Empty<SeedOption>()),
            new("Burger: add a sauce", null, 15m, false, new SeedOption[] { new("Choice", "Cheese", null), new("Choice", "Mushroom", null), new("Choice", "Pepper", null), new("Choice", "Garlic", null) }),
            new("Burger: add cheese slice", null, 10m, false, System.Array.Empty<SeedOption>()),
            new("Large Chips", null, 40m, false, System.Array.Empty<SeedOption>()),
            new("Onion Rings (side)", null, 40m, false, System.Array.Empty<SeedOption>()),
            new("Creamy Spinach & Butternut", null, 40m, false, System.Array.Empty<SeedOption>()),
            new("Coleslaw", null, 25m, false, System.Array.Empty<SeedOption>()),
            new("Bacon Bits", null, 25m, false, System.Array.Empty<SeedOption>()),
            new("Jalapeños", null, 10m, false, System.Array.Empty<SeedOption>()),
            new("2 Ciabatta Slices", null, 10m, false, System.Array.Empty<SeedOption>()),
            new("Cheese Slice", null, 10m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "On Tap", null, new SeedItem[]
        {
            new("Black Label / Castle Lite 300ml", null, 28m, true, System.Array.Empty<SeedOption>()),
            new("Black Label / Castle Lite 500ml", null, 42m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "Cold Ones", null, new SeedItem[]
        {
            new("Castle / Hansa / Tafel Lager / Black Label / Castle Lite / Castle Malt / Flying Fish", null, 32m, true, System.Array.Empty<SeedOption>()),
            new("Lion Lager 500ml", null, 32m, true, System.Array.Empty<SeedOption>()),
            new("Amstel / Amstel Radler / Castle 0%", null, 35m, true, System.Array.Empty<SeedOption>()),
            new("Castle Lite 500ml", null, 37m, true, System.Array.Empty<SeedOption>()),
            new("Heineken / Heineken 0% / Corona Extra / Corona Zero / Stella Artois", null, 39m, true, System.Array.Empty<SeedOption>()),
            new("Windhoek Draught / Windhoek Lager", null, 42m, true, System.Array.Empty<SeedOption>()),
            new("Heineken Silver", null, 44m, true, System.Array.Empty<SeedOption>()),
            new("Guinness", null, 45m, true, System.Array.Empty<SeedOption>()),
            new("Car Park John", null, 56m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "Cider House", null, new SeedItem[]
        {
            new("Bernini Classic / Mimosa / Blush", null, 32m, true, System.Array.Empty<SeedOption>()),
            new("Brutal Fruit / Smirnoff Spin / Smirnoff Ice", null, 34m, true, System.Array.Empty<SeedOption>()),
            new("Black Crown Dry Lemon / Gin & Tonic / Hunters / Savanna", null, 39m, true, System.Array.Empty<SeedOption>()),
            new("Jane Doe Ginger / Lemonade", null, 65m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "Fox Tails (cocktails)", null, new SeedItem[]
        {
            new("Rock Shandy / Steelworx Non-Alc", null, 45m, false, System.Array.Empty<SeedOption>()),
            new("Steelworx", null, 60m, true, System.Array.Empty<SeedOption>()),
            new("Aperol Spritz / Cosmopolitan / Mango Daiquiri / Sex on the Beach / Strawberry Daiquiri", null, 75m, true, System.Array.Empty<SeedOption>()),
            new("Espresso Martini / Margarita", null, 80m, true, System.Array.Empty<SeedOption>()),
            new("Bamboozled / Bloody Mary / Long Island", null, 85m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "Fox Tails Jugs", null, new SeedItem[]
        {
            new("Tequila Sunrise", null, 75m, true, System.Array.Empty<SeedOption>()),
            new("Sparkling Cosmo", null, 120m, true, System.Array.Empty<SeedOption>()),
            new("Cranberry Margarita", null, 140m, true, System.Array.Empty<SeedOption>()),
            new("Taste The Rainbow", null, 140m, true, System.Array.Empty<SeedOption>()),
            new("Cape Sunset", null, 150m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "The Brandy Cabinet", null, new SeedItem[]
        {
            new("Klipdrift / KWV 3YO / Richelieu", null, 19m, true, System.Array.Empty<SeedOption>()),
            new("Klipdrift Premium", null, 22m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "The Whisky Den", null, new SeedItem[]
        {
            new("Black & White / Johnnie Walker Red / Southern Comfort", null, 19m, true, System.Array.Empty<SeedOption>()),
            new("Ballantine's / Bells / J&B", null, 20m, true, System.Array.Empty<SeedOption>()),
            new("Tullamore Dew", null, 23m, true, System.Array.Empty<SeedOption>()),
            new("Jack Daniel's / Apple / Honey", null, 25m, true, System.Array.Empty<SeedOption>()),
            new("Gentleman Jack", null, 30m, true, System.Array.Empty<SeedOption>()),
            new("Jameson", null, 32m, true, System.Array.Empty<SeedOption>()),
            new("Johnnie Walker Black", null, 36m, true, System.Array.Empty<SeedOption>()),
            new("Jameson Select Reserve / Monkey Shoulder", null, 38m, true, System.Array.Empty<SeedOption>()),
            new("Glenfiddich", null, 48m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "The Gin Joint", null, new SeedItem[]
        {
            new("Inagin Classic / Gordon's", null, 20m, true, System.Array.Empty<SeedOption>()),
            new("Cape to Rio", null, 25m, true, System.Array.Empty<SeedOption>()),
            new("Tanqueray", null, 25m, true, System.Array.Empty<SeedOption>()),
            new("Bulldog Gin", null, 30m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "Vodka Vault", null, new SeedItem[]
        {
            new("Smirnoff", null, 20m, true, System.Array.Empty<SeedOption>()),
            new("SKYY Strawberry / SKYY Original", null, 25m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "Rum Runners", null, new SeedItem[]
        {
            new("Bacardi / Captain Morgan / Malibu / Spiced Gold", null, 19m, true, System.Array.Empty<SeedOption>()),
            new("Stroh Rum", null, 36m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "Shot Clock", null, new SeedItem[]
        {
            new("Amarula", null, 20m, true, System.Array.Empty<SeedOption>()),
            new("Banana / Cactus Jack / Peach Schnapps / Peppermint / Springbokkie / Strawberry Lips & more", null, 20m, true, System.Array.Empty<SeedOption>()),
            new("Chappy / Frangelico / I.O.U / Jack Daniel's Fire / Black Sambuca / Oyster", null, 25m, true, System.Array.Empty<SeedOption>()),
            new("Jose Cuervo Silver / Gold / Ponchos", null, 29m, true, System.Array.Empty<SeedOption>()),
            new("Disaronno / Jägermeister / Kahlúa", null, 30m, true, System.Array.Empty<SeedOption>()),
            new("Shanky's Whip", null, 32m, true, System.Array.Empty<SeedOption>()),
            new("El Jimador Tequila", null, 34m, true, System.Array.Empty<SeedOption>()),
            new("Espolon Tequila", null, 48m, true, System.Array.Empty<SeedOption>()),
            new("Don Julio", null, 75m, true, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "Soft Stuff", null, new SeedItem[]
        {
            new("Still / Sparkling Water", null, 22m, false, System.Array.Empty<SeedOption>()),
            new("Coke range / Cream Soda / Fanta / Sprite / Fitch & Leedes", null, 25m, false, System.Array.Empty<SeedOption>()),
            new("Cappy Breakfast Blend / Orange Juice", null, 32m, false, System.Array.Empty<SeedOption>()),
            new("Red Bull / Appletizer / Grapetiser", null, 38m, false, System.Array.Empty<SeedOption>()),
            new("Tomato Cocktail", null, 40m, false, System.Array.Empty<SeedOption>()),
            new("Coke / Coke Zero / Sprite (1L)", null, 42m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "The Coffee Corner", null, new SeedItem[]
        {
            new("Espresso Single", null, 24m, false, System.Array.Empty<SeedOption>()),
            new("Americano / Tea / Espresso Double", null, 31m, false, System.Array.Empty<SeedOption>()),
            new("Cappuccino / Red Cappuccino / Decaf", null, 35m, false, System.Array.Empty<SeedOption>()),
            new("Latte", null, 38m, false, System.Array.Empty<SeedOption>()),
            new("Hot Chocolate", null, 39m, false, System.Array.Empty<SeedOption>()),
            new("Jumbo Americano", null, 40m, false, System.Array.Empty<SeedOption>()),
            new("Jumbo Cappuccino", null, 46m, false, System.Array.Empty<SeedOption>()),
        }),
        new("Drink", "Sweet Finish", null, new SeedItem[]
        {
            new("Milkshake, small (chocolate, vanilla, strawberry, salted caramel, bubblegum)", null, 40m, false, System.Array.Empty<SeedOption>()),
            new("Milkshake, large", null, 55m, false, System.Array.Empty<SeedOption>()),
            new("Don Pedro (J&B / Bells / Jameson)", null, 70m, true, System.Array.Empty<SeedOption>()),
            new("Irish Coffee (Kahlúa / Amarula / Frangelico)", null, 70m, true, System.Array.Empty<SeedOption>()),
        }),
    };
}
