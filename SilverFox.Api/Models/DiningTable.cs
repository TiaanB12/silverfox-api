namespace SilverFox.Api.Models;

/// <summary>A table in the restaurant (same codes as the website's floor plan: O1, N3, B2, V1...).</summary>
public partial class DiningTable
{
    public int TableId { get; set; }

    public string Code { get; set; } = null!;

    public string Zone { get; set; } = null!;

    public int Seats { get; set; }

    public string? Shape { get; set; }

    public int SortOrder { get; set; }

    public bool IsActive { get; set; }

    public virtual ICollection<Booking> Bookings { get; set; } = new List<Booking>();
}
