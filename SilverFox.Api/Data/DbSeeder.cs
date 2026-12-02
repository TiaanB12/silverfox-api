using Microsoft.EntityFrameworkCore;
using SilverFox.Api.Models;

namespace SilverFox.Api.Data;

/// <summary>
/// Runs every time the API starts:
/// 1. If the SilverFoxDb database doesn't exist yet, it creates it with all its tables.
/// 2. If a table is empty, it fills it with the Silver Fox's starting data
///    (the restaurant's tables, the full menu and the opening hours).
/// Anything already in the database is left alone.
/// </summary>
public static class DbSeeder
{
    public static async Task SeedAsync(SilverFoxContext db, ILogger logger)
    {
        if (await db.Database.EnsureCreatedAsync())
            logger.LogInformation("Created the SilverFoxDb database and all its tables.");

        if (!await db.DiningTables.AnyAsync())
        {
            var tables = new (string Code, string Zone, int Seats, string? Shape)[]
            {
                ("O1","Outside",4,null), ("O2","Outside",4,null), ("O3","Outside",4,null),
                ("O4","Outside",6,null), ("O5","Outside",6,null), ("O6","Outside",6,null),
                ("O7","Outside",8,null), ("O8","Outside",8,null), ("O9","Outside",10,null),
                ("N1","Non-smoking section",4,null), ("N2","Non-smoking section",4,null), ("N3","Non-smoking section",4,null),
                ("N4","Non-smoking section",4,null), ("N5","Non-smoking section",4,null),
                ("B1","Bar area",4,"round"), ("B2","Bar area",4,"round"), ("B3","Bar area",4,"round"), ("B4","Bar area",4,"round"),
                ("V1","VIP section",10,"long"), ("V2","VIP section",4,"round"), ("V3","VIP section",4,"round"),
            };
            var sort = 1;
            foreach (var t in tables)
                db.DiningTables.Add(new DiningTable { Code = t.Code, Zone = t.Zone, Seats = t.Seats, Shape = t.Shape, SortOrder = sort++, IsActive = true });
            await db.SaveChangesAsync();
            logger.LogInformation("Added the restaurant's {Count} tables.", tables.Length);
        }

        if (!await db.MenuCategories.AnyAsync())
        {
            var catSort = 1;
            foreach (var c in MenuSeedData.Categories)
            {
                var category = new MenuCategory { MenuType = c.MenuType, Name = c.Name, Description = c.Description, SortOrder = catSort++ };
                var itemSort = 1;
                foreach (var i in c.Items)
                {
                    var item = new MenuItem
                    {
                        Name = i.Name,
                        Description = i.Description,
                        Price = i.Price,
                        IsAvailable = true,
                        IsAlcohol = i.IsAlcohol,
                        SortOrder = itemSort++
                    };
                    var optSort = 1;
                    foreach (var o in i.Options)
                        item.Options.Add(new MenuItemOption { OptionType = o.Type, Label = o.Label, Price = o.Price, SortOrder = optSort++ });
                    category.MenuItems.Add(item);
                }
                db.MenuCategories.Add(category);
            }
            await db.SaveChangesAsync();
            logger.LogInformation("Added the Silver Fox menu.");
        }

        if (!await db.OpeningHours.AnyAsync())
        {
            // DayOfWeek: 0 = Sunday ... 6 = Saturday (same as C#'s DayOfWeek)
            db.OpeningHours.AddRange(
                new OpeningHour { DayOfWeek = 0, IsClosed = false, OpensAt = new TimeOnly(10, 0), ClosesAt = new TimeOnly(20, 0) },
                new OpeningHour { DayOfWeek = 1, IsClosed = false, OpensAt = new TimeOnly(10, 0), ClosesAt = new TimeOnly(22, 0) },
                new OpeningHour { DayOfWeek = 2, IsClosed = false, OpensAt = new TimeOnly(10, 0), ClosesAt = new TimeOnly(22, 0) },
                new OpeningHour { DayOfWeek = 3, IsClosed = false, OpensAt = new TimeOnly(10, 0), ClosesAt = new TimeOnly(22, 0) },
                new OpeningHour { DayOfWeek = 4, IsClosed = false, OpensAt = new TimeOnly(10, 0), ClosesAt = new TimeOnly(22, 0) },
                new OpeningHour { DayOfWeek = 5, IsClosed = false, OpensAt = new TimeOnly(10, 0), ClosesAt = new TimeOnly(2, 0) },   // Fri: until late
                new OpeningHour { DayOfWeek = 6, IsClosed = false, OpensAt = new TimeOnly(10, 0), ClosesAt = new TimeOnly(2, 0) });  // Sat: until late
            await db.SaveChangesAsync();
        }

        if (!await db.SiteInfos.AnyAsync())
        {
            db.SiteInfos.AddRange(
                new SiteInfo { InfoKey = "Name", InfoValue = "The Silver Fox Pub & Grill" },
                new SiteInfo { InfoKey = "Address", InfoValue = "6 Pine Road, Nelson Mandela Bay, 6070" },
                new SiteInfo { InfoKey = "Phone", InfoValue = "067 878 3063" },
                new SiteInfo { InfoKey = "KitchenCloses", InfoValue = "21:00 (Sundays 20:00)" });
            await db.SaveChangesAsync();
        }
    }
}
