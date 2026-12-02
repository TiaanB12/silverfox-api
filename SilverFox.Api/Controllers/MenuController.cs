using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SilverFox.Api.Models;

namespace SilverFox.Api.Controllers;

public record MenuOptionDto(int Id, string Type, string Label, decimal? Price);
public record MenuItemDto(int Id, string Name, string? Description, decimal Price, bool IsAlcohol, List<MenuOptionDto> Options);
public record MenuCategoryDto(int Id, string MenuType, string Name, string? Description, List<MenuItemDto> Items);

/// <summary>The public menu shown on the website.</summary>
[ApiController]
[Route("api/[controller]")]
public class MenuController : ControllerBase
{
    private readonly SilverFoxContext _db;
    public MenuController(SilverFoxContext db) => _db = db;

    // GET api/menu
    [HttpGet]
    public async Task<ActionResult<List<MenuCategoryDto>>> Get()
    {
        var menu = await _db.MenuCategories
            .AsNoTracking()
            .OrderBy(c => c.SortOrder)
            .Select(c => new MenuCategoryDto(
                c.CategoryId, c.MenuType, c.Name, c.Description,
                c.MenuItems
                    .Where(i => i.IsAvailable)
                    .OrderBy(i => i.SortOrder)
                    .Select(i => new MenuItemDto(
                        i.ItemId, i.Name, i.Description, i.Price, i.IsAlcohol,
                        i.Options
                            .OrderBy(o => o.SortOrder)
                            .Select(o => new MenuOptionDto(o.OptionId, o.OptionType, o.Label, o.Price))
                            .ToList()))
                    .ToList()))
            .ToListAsync();

        // Hide categories with nothing available in them
        return menu.Where(c => c.Items.Count > 0).ToList();
    }
}
