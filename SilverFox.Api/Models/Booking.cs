namespace SilverFox.Api.Models;

/// <summary>A table booking. Status: Pending, Confirmed, Seated, Cancelled or NoShow.</summary>
public partial class Booking
{
    public int BookingId { get; set; }

    public DateOnly BookingDate { get; set; }

    public TimeOnly ArrivalTime { get; set; }

    public int Guests { get; set; }

    public int? TableId { get; set; }

    public string CustomerName { get; set; } = null!;

    public string Phone { get; set; } = null!;

    public string? Note { get; set; }

    public string Status { get; set; } = null!;

    public DateTime CreatedAt { get; set; }

    public virtual DiningTable? Table { get; set; }
}
