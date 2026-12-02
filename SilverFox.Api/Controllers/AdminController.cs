using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SilverFox.Api.Helpers;
using SilverFox.Api.Models;

namespace SilverFox.Api.Controllers;

// ---------- What the dashboard sends and receives ----------
public record StatusRequest(string Status);

public record AdminBookingDto(int Id, string Reference, string Date, string Time, int Guests, string? TableCode, string? Zone,
    string Name, string Phone, string? Note, string Status, DateTime CreatedAt);

public record AdminOrderLineDto(string Name, decimal UnitPrice, int Quantity);
public record AdminOrderDto(int Id, string Reference, string Date, string CollectionTime, string Name, string Phone, string? Note,
    decimal Total, string Status, DateTime CreatedAt, List<AdminOrderLineDto> Items);

public record AdminOptionDto(int Id, string Type, string Label, decimal? Price);
public record AdminItemDto(int Id, int CategoryId, string Name, string? Description, decimal Price, bool IsAvailable, bool IsAlcohol, List<AdminOptionDto> Options);
public record AdminCategoryDto(int Id, string MenuType, string Name, List<AdminItemDto> Items);

public record UpdateOptionRequest(int Id, string Label, decimal? Price);
public record UpdateItemRequest(string Name, string? Description, decimal Price, bool IsAvailable, List<UpdateOptionRequest>? Options);
public record CreateItemRequest(int CategoryId, string Name, string? Description, decimal Price);

public record AdminSpecialDto(int Id, string Title, string? Description, string? PriceText, string StartDate, string EndDate, bool IsActive);
public record SaveSpecialRequest(string Title, string? Description, string? PriceText, string StartDate, string EndDate, bool IsActive);

/// <summary>Everything the staff dashboard needs. Every action here needs a staff login.</summary>
[Authorize]
[ApiController]
[Route("api/admin")]
public class AdminController : ControllerBase
{
    private static readonly string[] BookingStatuses = { "Pending", "Confirmed", "Seated", "Cancelled", "NoShow" };
    private static readonly string[] OrderStatuses = { "New", "Preparing", "Ready", "Collected", "Cancelled" };

    private readonly SilverFoxContext _db;
    public AdminController(SilverFoxContext db) => _db = db;

    // =================== Bookings ===================

    // GET api/admin/bookings?date=2026-12-05   (no date = today)
    [HttpGet("bookings")]
    public async Task<ActionResult<List<AdminBookingDto>>> Bookings([FromQuery] string? date)
    {
        var day = SaTime.Today;
        if (!string.IsNullOrEmpty(date) && !SaTime.TryParseDate(date, out day))
            return BadRequest(new { message = "Please send the date as yyyy-MM-dd." });

        var rows = await _db.Bookings
            .AsNoTracking()
            .Include(b => b.Table)
            .Where(b => b.BookingDate == day)
            .OrderBy(b => b.ArrivalTime).ThenBy(b => b.BookingId)
            .ToListAsync();

        return rows.Select(b => new AdminBookingDto(
            b.BookingId, BookingsController.Reference(b.BookingId), SaTime.Format(b.BookingDate), SaTime.Format(b.ArrivalTime),
            b.Guests, b.Table?.Code, b.Table?.Zone, b.CustomerName, b.Phone, b.Note, b.Status, b.CreatedAt)).ToList();
    }

    // PATCH api/admin/bookings/5/status   { "status": "Confirmed" }
    [HttpPatch("bookings/{id:int}/status")]
    public async Task<IActionResult> SetBookingStatus(int id, StatusRequest req)
    {
        if (!BookingStatuses.Contains(req.Status)) return BadRequest(new { message = "Unknown status." });

        var booking = await _db.Bookings.FindAsync(id);
        if (booking is null) return NotFound(new { message = "Booking not found." });

        booking.Status = req.Status;
        try
        {
            await _db.SaveChangesAsync();
        }
        catch (DbUpdateException)
        {
            // e.g. re-opening a cancelled booking when someone else has since booked that table
            return Conflict(new { message = "That table has been booked by someone else since. Cancel the other booking first." });
        }
        return NoContent();
    }

    // =================== Orders ===================

    // GET api/admin/orders?date=2026-12-05   (no date = today)
    [HttpGet("orders")]
    public async Task<ActionResult<List<AdminOrderDto>>> Orders([FromQuery] string? date)
    {
        var day = SaTime.Today;
        if (!string.IsNullOrEmpty(date) && !SaTime.TryParseDate(date, out day))
            return BadRequest(new { message = "Please send the date as yyyy-MM-dd." });

        var rows = await _db.Orders
            .AsNoTracking()
            .Include(o => o.Items)
            .Where(o => o.OrderDate == day)
            .OrderBy(o => o.CollectionTime).ThenBy(o => o.OrderId)
            .ToListAsync();

        return rows.Select(o => new AdminOrderDto(
            o.OrderId, OrdersController.Reference(o.OrderId), SaTime.Format(o.OrderDate), SaTime.Format(o.CollectionTime),
            o.CustomerName, o.Phone, o.Note, o.Total, o.Status, o.CreatedAt,
            o.Items.OrderBy(i => i.OrderItemId).Select(i => new AdminOrderLineDto(i.ItemName, i.UnitPrice, i.Quantity)).ToList())).ToList();
    }

    // PATCH api/admin/orders/5/status   { "status": "Ready" }
    [HttpPatch("orders/{id:int}/status")]
    public async Task<IActionResult> SetOrderStatus(int id, StatusRequest req)
    {
        if (!OrderStatuses.Contains(req.Status)) return BadRequest(new { message = "Unknown status." });

        var order = await _db.Orders.FindAsync(id);
        if (order is null) return NotFound(new { message = "Order not found." });

        order.Status = req.Status;
        await _db.SaveChangesAsync();
        return NoContent();
    }

    // =================== Menu ===================

    // GET api/admin/menu   (every dish, including ones switched off)
    [HttpGet("menu")]
    public async Task<ActionResult<List<AdminCategoryDto>>> Menu() =>
        await _db.MenuCategories
            .AsNoTracking()
            .OrderBy(c => c.SortOrder)
            .Select(c => new AdminCategoryDto(c.CategoryId, c.MenuType, c.Name,
                c.MenuItems.OrderBy(i => i.SortOrder).ThenBy(i => i.ItemId)
                    .Select(i => new AdminItemDto(i.ItemId, i.CategoryId, i.Name, i.Description, i.Price, i.IsAvailable, i.IsAlcohol,
                        i.Options.OrderBy(o => o.SortOrder)
                            .Select(o => new AdminOptionDto(o.OptionId, o.OptionType, o.Label, o.Price)).ToList()))
                    .ToList()))
            .ToListAsync();

    // PUT api/admin/menu/items/5
    [HttpPut("menu/items/{id:int}")]
    public async Task<IActionResult> UpdateItem(int id, UpdateItemRequest req)
    {
        var item = await _db.MenuItems.Include(i => i.Options).FirstOrDefaultAsync(i => i.ItemId == id);
        if (item is null) return NotFound(new { message = "Dish not found." });

        var name = (req.Name ?? "").Trim();
        if (name.Length is < 2 or > 150) return BadRequest(new { message = "Please enter a dish name." });
        if (req.Price is < 0 or > 100000) return BadRequest(new { message = "Please enter a valid price." });

        item.Name = name;
        item.Description = string.IsNullOrWhiteSpace(req.Description) ? null : req.Description.Trim();
        item.Price = req.Price;
        item.IsAvailable = req.IsAvailable;

        // Update the labels and prices of existing options (sizes / choices)
        foreach (var o in req.Options ?? new List<UpdateOptionRequest>())
        {
            var option = item.Options.FirstOrDefault(x => x.OptionId == o.Id);
            if (option is null) continue;
            if (!string.IsNullOrWhiteSpace(o.Label)) option.Label = o.Label.Trim();
            if (option.OptionType == "Size" && o.Price is >= 0) option.Price = o.Price;
        }

        // For dishes with sizes, the "from" price is the cheapest size
        var sizePrices = item.Options.Where(x => x.OptionType == "Size" && x.Price != null).Select(x => x.Price!.Value).ToList();
        if (sizePrices.Count > 0) item.Price = sizePrices.Min();

        await _db.SaveChangesAsync();
        return NoContent();
    }

    // POST api/admin/menu/items
    [HttpPost("menu/items")]
    public async Task<IActionResult> CreateItem(CreateItemRequest req)
    {
        var category = await _db.MenuCategories.FindAsync(req.CategoryId);
        if (category is null) return BadRequest(new { message = "Please choose a category." });

        var name = (req.Name ?? "").Trim();
        if (name.Length is < 2 or > 150) return BadRequest(new { message = "Please enter a dish name." });
        if (req.Price is < 0 or > 100000) return BadRequest(new { message = "Please enter a valid price." });

        var nextSort = (await _db.MenuItems.Where(i => i.CategoryId == req.CategoryId).MaxAsync(i => (int?)i.SortOrder) ?? 0) + 1;
        var item = new MenuItem
        {
            CategoryId = req.CategoryId,
            Name = name,
            Description = string.IsNullOrWhiteSpace(req.Description) ? null : req.Description.Trim(),
            Price = req.Price,
            IsAvailable = true,
            IsAlcohol = false,
            SortOrder = nextSort
        };
        _db.MenuItems.Add(item);
        await _db.SaveChangesAsync();
        return Ok(new { id = item.ItemId });
    }

    // DELETE api/admin/menu/items/5
    // (To hide a dish for a while instead, untick "Available".)
    [HttpDelete("menu/items/{id:int}")]
    public async Task<IActionResult> DeleteItem(int id)
    {
        var item = await _db.MenuItems.FindAsync(id);
        if (item is null) return NotFound(new { message = "Dish not found." });

        _db.MenuItems.Remove(item);   // its options are deleted with it; old orders keep their copied names and prices
        await _db.SaveChangesAsync();
        return NoContent();
    }

    // =================== Specials ===================

    // GET api/admin/specials   (current and upcoming, plus the last 2 weeks)
    [HttpGet("specials")]
    public async Task<ActionResult<List<AdminSpecialDto>>> Specials()
    {
        var from = SaTime.Today.AddDays(-14);
        var rows = await _db.Specials
            .AsNoTracking()
            .Where(s => s.EndDate >= from)
            .OrderBy(s => s.StartDate).ThenBy(s => s.SpecialId)
            .ToListAsync();
        return rows.Select(ToDto).ToList();
    }

    // POST api/admin/specials
    [HttpPost("specials")]
    public async Task<IActionResult> CreateSpecial(SaveSpecialRequest req)
    {
        var special = new Special();
        var problem = Apply(special, req);
        if (problem is not null) return BadRequest(new { message = problem });

        _db.Specials.Add(special);
        await _db.SaveChangesAsync();
        return Ok(ToDto(special));
    }

    // PUT api/admin/specials/5
    [HttpPut("specials/{id:int}")]
    public async Task<IActionResult> UpdateSpecial(int id, SaveSpecialRequest req)
    {
        var special = await _db.Specials.FindAsync(id);
        if (special is null) return NotFound(new { message = "Special not found." });

        var problem = Apply(special, req);
        if (problem is not null) return BadRequest(new { message = problem });

        await _db.SaveChangesAsync();
        return Ok(ToDto(special));
    }

    // DELETE api/admin/specials/5
    [HttpDelete("specials/{id:int}")]
    public async Task<IActionResult> DeleteSpecial(int id)
    {
        var special = await _db.Specials.FindAsync(id);
        if (special is null) return NotFound(new { message = "Special not found." });

        _db.Specials.Remove(special);
        await _db.SaveChangesAsync();
        return NoContent();
    }

    private static string? Apply(Special s, SaveSpecialRequest req)
    {
        var title = (req.Title ?? "").Trim();
        if (title.Length is < 2 or > 150) return "Please give the special a name.";
        if (!SaTime.TryParseDate(req.StartDate, out var start) || !SaTime.TryParseDate(req.EndDate, out var end))
            return "Please choose the start and end dates.";
        if (end < start) return "The end date can't be before the start date.";

        s.Title = title;
        s.Description = string.IsNullOrWhiteSpace(req.Description) ? null : req.Description.Trim();
        s.PriceText = string.IsNullOrWhiteSpace(req.PriceText) ? null : req.PriceText.Trim();
        s.StartDate = start;
        s.EndDate = end;
        s.IsActive = req.IsActive;
        return null;
    }

    private static AdminSpecialDto ToDto(Special s) =>
        new(s.SpecialId, s.Title, s.Description, s.PriceText, SaTime.Format(s.StartDate), SaTime.Format(s.EndDate), s.IsActive);
}
