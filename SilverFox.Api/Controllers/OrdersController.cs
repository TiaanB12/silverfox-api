using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SilverFox.Api.Helpers;
using SilverFox.Api.Models;

namespace SilverFox.Api.Controllers;

public record OrderLineRequest(int ItemId, int? OptionId, string? Choice, int Quantity);

public record CreateOrderRequest(
    string Name,
    string Phone,
    string CollectionTime,   // HH:mm, today
    string? Note,
    List<OrderLineRequest> Items);

public record OrderLineDto(string Name, decimal UnitPrice, int Quantity, decimal LineTotal);
public record OrderCreatedDto(int Id, string Reference, string CollectionTime, decimal Total, string Status, List<OrderLineDto> Items);

/// <summary>Customers ordering food for collection from the website.</summary>
[ApiController]
[Route("api/[controller]")]
public class OrdersController : ControllerBase
{
    private readonly SilverFoxContext _db;
    public OrdersController(SilverFoxContext db) => _db = db;

    // POST api/orders
    [HttpPost]
    public async Task<ActionResult<OrderCreatedDto>> Create(CreateOrderRequest req)
    {
        // ---- Check the customer's details ----
        var name = (req.Name ?? "").Trim();
        var phone = (req.Phone ?? "").Trim();
        var note = string.IsNullOrWhiteSpace(req.Note) ? null : req.Note.Trim();

        if (name.Length is < 2 or > 100) return BadRequest(new { message = "Please enter your name." });
        if (phone.Count(char.IsDigit) < 9 || phone.Length > 30) return BadRequest(new { message = "Please enter a valid cellphone number." });
        if (note is { Length: > 500 }) return BadRequest(new { message = "Please keep your notes under 500 characters." });
        if (req.Items is null || req.Items.Count == 0) return BadRequest(new { message = "Your order is empty." });
        if (req.Items.Count > 50 || req.Items.Any(l => l.Quantity is < 1 or > 50))
            return BadRequest(new { message = "Please check the amounts in your order." });

        // ---- Check the collection time (today, while the kitchen is open) ----
        if (!SaTime.TryParseTime(req.CollectionTime, out var collect))
            return BadRequest(new { message = "Please choose a collection time." });

        var today = SaTime.Today;
        if (collect < SaTime.KitchenOpens || collect > SaTime.KitchenCloses(today))
            return BadRequest(new { message = $"The kitchen is open from {SaTime.Format(SaTime.KitchenOpens)} to {SaTime.Format(SaTime.KitchenCloses(today))}." });
        // (TimeSpan maths, so it doesn't wrap around midnight)
        if (collect.ToTimeSpan() < SaTime.TimeNow.ToTimeSpan() + TimeSpan.FromMinutes(10))
            return BadRequest(new { message = "Please choose a collection time at least 15 minutes from now. If it's late, the kitchen may be closed for today." });

        // ---- Look up every dish in the database ----
        // Prices always come from the database, never from the browser,
        // so nobody can change a price before ordering.
        var ids = req.Items.Select(l => l.ItemId).Distinct().ToList();
        var dishes = await _db.MenuItems
            .Include(i => i.Category)
            .Include(i => i.Options)
            .Where(i => ids.Contains(i.ItemId))
            .ToListAsync();

        var order = new Order
        {
            OrderDate = today,
            CollectionTime = collect,
            CustomerName = name,
            Phone = phone,
            Note = note,
            Status = "New"
        };

        var platterCount = 0;
        foreach (var line in req.Items)
        {
            var dish = dishes.FirstOrDefault(d => d.ItemId == line.ItemId);
            if (dish is null || !dish.IsAvailable)
                return BadRequest(new { message = "One of the dishes in your order is no longer available. Please refresh the menu." });
            if (dish.Category.MenuType != "Food")
                return BadRequest(new { message = "Drinks are ordered at the bar, so they can't be added to a collection order." });

            var itemName = dish.Name;
            var price = dish.Price;

            // Size options change the price, so one must be picked
            var sizes = dish.Options.Where(o => o.OptionType == "Size").ToList();
            if (sizes.Count > 0)
            {
                var size = sizes.FirstOrDefault(o => o.OptionId == line.OptionId);
                if (size is null || size.Price is null)
                    return BadRequest(new { message = $"Please choose a size for {dish.Name}." });
                itemName += $" ({size.Label})";
                price = size.Price.Value;
            }

            // Choices don't change the price; only accept ones that exist for this dish
            var choices = dish.Options.Where(o => o.OptionType == "Choice").ToList();
            if (choices.Count > 0)
            {
                var choice = choices.FirstOrDefault(o => o.Label == line.Choice) ?? choices.OrderBy(o => o.SortOrder).First();
                itemName += $" – {choice.Label}";
            }

            if (dish.Category.Name.Contains("Platter", StringComparison.OrdinalIgnoreCase))
                platterCount += line.Quantity;

            order.Items.Add(new OrderItem
            {
                ItemId = dish.ItemId,
                ItemName = itemName,
                UnitPrice = price,
                Quantity = line.Quantity
            });
        }

        if (platterCount == 1)
            return BadRequest(new { message = "Platters need at least 2 items. Please add one more platter item." });

        order.Total = order.Items.Sum(i => i.UnitPrice * i.Quantity);

        _db.Orders.Add(order);
        await _db.SaveChangesAsync();

        var result = new OrderCreatedDto(
            order.OrderId, Reference(order.OrderId), SaTime.Format(collect), order.Total, order.Status,
            order.Items.Select(i => new OrderLineDto(i.ItemName, i.UnitPrice, i.Quantity, i.UnitPrice * i.Quantity)).ToList());

        return StatusCode(StatusCodes.Status201Created, result);
    }

    /// <summary>A friendly order number, e.g. #0042.</summary>
    public static string Reference(int id) => $"#{id:D4}";
}
