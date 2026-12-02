namespace SilverFox.Api.Models;

/// <summary>A daily special shown on the website's chalkboard.</summary>
public partial class Special
{
    public int SpecialId { get; set; }

    public string Title { get; set; } = null!;

    public string? Description { get; set; }

    public string? PriceText { get; set; }

    public DateOnly StartDate { get; set; }

    public DateOnly EndDate { get; set; }

    public bool IsActive { get; set; }

    public DateTime CreatedAt { get; set; }
}
