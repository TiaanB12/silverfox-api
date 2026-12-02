using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SilverFox.Api.Helpers;
using SilverFox.Api.Models;

namespace SilverFox.Api.Controllers;

public record TableDto(int Id, string Code, string Zone, int Seats, string? Shape);
public record AvailabilityDto(string Date, List<string> BookedTables);

/// <summary>The restaurant's tables and which ones are already booked.</summary>
[ApiController]
[Route("api/[controller]")]
public class TablesController : ControllerBase
{
    private readonly SilverFoxContext _db;
    public TablesController(SilverFoxContext db) => _db = db;

    // GET api/tables
    [HttpGet]
    public async Task<ActionResult<List<TableDto>>> Get() =>
        await _db.DiningTables
            .AsNoTracking()
            .Where(t => t.IsActive)
            .OrderBy(t => t.SortOrder)
            .Select(t => new TableDto(t.TableId, t.Code, t.Zone, t.Seats, t.Shape))
            .ToListAsync();

    // GET api/tables/availability?date=2026-12-05
    // Guests can stay all day, so a booked table is taken for the whole day.
    [HttpGet("availability")]
    public async Task<ActionResult<AvailabilityDto>> Availability([FromQuery] string date)
    {
        if (!SaTime.TryParseDate(date, out var day))
            return BadRequest(new { message = "Please send the date as yyyy-MM-dd." });

        var booked = await _db.Bookings
            .AsNoTracking()
            .Where(b => b.BookingDate == day && b.TableId != null
                        && b.Status != "Cancelled" && b.Status != "NoShow")   // cancelled and no-show bookings free the table again
            .Select(b => b.Table!.Code)
            .Distinct()
            .ToListAsync();

        return new AvailabilityDto(SaTime.Format(day), booked);
    }
}
