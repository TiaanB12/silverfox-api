using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SilverFox.Api.Helpers;
using SilverFox.Api.Models;

namespace SilverFox.Api.Controllers;

public record CreateBookingRequest(
    string Date,          // yyyy-MM-dd
    string Time,          // HH:mm
    int Guests,
    string? TableCode,    // e.g. "O4", or null for "no preference"
    string Name,
    string Phone,
    string? Note);

public record BookingCreatedDto(int Id, string Reference, string Date, string Time, int Guests, string? TableCode, string Status);

/// <summary>Customers booking a table from the website.</summary>
[ApiController]
[Route("api/[controller]")]
public class BookingsController : ControllerBase
{
    private const int MaxDaysAhead = 60;
    private readonly SilverFoxContext _db;
    public BookingsController(SilverFoxContext db) => _db = db;

    // POST api/bookings
    [HttpPost]
    public async Task<ActionResult<BookingCreatedDto>> Create(CreateBookingRequest req)
    {
        // ---- Check the details make sense ----
        var name = (req.Name ?? "").Trim();
        var phone = (req.Phone ?? "").Trim();
        var note = string.IsNullOrWhiteSpace(req.Note) ? null : req.Note.Trim();

        if (name.Length is < 2 or > 100) return BadRequest(new { message = "Please enter your name." });
        if (phone.Count(char.IsDigit) < 9 || phone.Length > 30) return BadRequest(new { message = "Please enter a valid cellphone number." });
        if (note is { Length: > 500 }) return BadRequest(new { message = "Please keep your note under 500 characters." });
        if (req.Guests is < 1 or > 40) return BadRequest(new { message = "Bookings are for 1 to 40 guests. For bigger groups, please call us." });

        if (!SaTime.TryParseDate(req.Date, out var date)) return BadRequest(new { message = "Please choose a valid date." });
        if (!SaTime.TryParseTime(req.Time, out var time)) return BadRequest(new { message = "Please choose a valid arrival time." });

        var today = SaTime.Today;
        if (date < today) return BadRequest(new { message = "That date has already passed." });
        if (date > today.AddDays(MaxDaysAhead)) return BadRequest(new { message = $"You can book up to {MaxDaysAhead} days ahead." });
        if (date == today && time.ToTimeSpan() + TimeSpan.FromMinutes(15) < SaTime.TimeNow.ToTimeSpan()) return BadRequest(new { message = "That time has already passed. Please pick a later time." });

        // ---- Check the table ----
        DiningTable? table = null;
        if (!string.IsNullOrWhiteSpace(req.TableCode))
        {
            var code = req.TableCode.Trim().ToUpperInvariant();
            table = await _db.DiningTables.FirstOrDefaultAsync(t => t.Code == code && t.IsActive);
            if (table is null) return BadRequest(new { message = "We couldn't find that table. Please pick another one." });

            // Groups over 10 can pick any table, because staff join tables for them
            if (req.Guests <= 10 && table.Seats < req.Guests)
                return BadRequest(new { message = $"Table {table.Code} seats {table.Seats}. Please pick a bigger table." });

            var taken = await _db.Bookings.AnyAsync(b =>
                b.TableId == table.TableId && b.BookingDate == date &&
                b.Status != "Cancelled" && b.Status != "NoShow");
            if (taken) return Conflict(new { message = $"Table {table.Code} is already booked that day. Please pick another table." });
        }

        // ---- Save it ----
        var booking = new Booking
        {
            BookingDate = date,
            ArrivalTime = time,
            Guests = req.Guests,
            TableId = table?.TableId,
            CustomerName = name,
            Phone = phone,
            Note = note,
            Status = "Pending"
        };
        _db.Bookings.Add(booking);

        try
        {
            await _db.SaveChangesAsync();
        }
        catch (DbUpdateException)
        {
            // Someone else booked the same table a moment ago (the database's unique index caught it)
            return Conflict(new { message = "Sorry, that table was just booked by someone else. Please pick another one." });
        }

        var result = new BookingCreatedDto(
            booking.BookingId, Reference(booking.BookingId), SaTime.Format(date), SaTime.Format(time),
            booking.Guests, table?.Code, booking.Status);

        return StatusCode(StatusCodes.Status201Created, result);
    }

    /// <summary>A friendly booking number, e.g. SF-000042.</summary>
    public static string Reference(int id) => $"SF-{id:D6}";
}
