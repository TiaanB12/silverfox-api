using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SilverFox.Api.Helpers;
using SilverFox.Api.Models;

namespace SilverFox.Api.Controllers;

public record SpecialDto(int Id, string Title, string? Description, string? PriceText);

/// <summary>Today's specials for the chalkboard on the website.</summary>
[ApiController]
[Route("api/[controller]")]
public class SpecialsController : ControllerBase
{
    private readonly SilverFoxContext _db;
    public SpecialsController(SilverFoxContext db) => _db = db;

    // GET api/specials/today
    [HttpGet("today")]
    public async Task<ActionResult<List<SpecialDto>>> Today()
    {
        var today = SaTime.Today;
        return await _db.Specials
            .AsNoTracking()
            .Where(s => s.IsActive && s.StartDate <= today && s.EndDate >= today)
            .OrderBy(s => s.SpecialId)
            .Select(s => new SpecialDto(s.SpecialId, s.Title, s.Description, s.PriceText))
            .ToListAsync();
    }
}
