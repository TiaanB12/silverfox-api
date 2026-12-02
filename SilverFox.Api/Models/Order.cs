namespace SilverFox.Api.Models;

/// <summary>A food order for collection. Status: New, Preparing, Ready, Collected or Cancelled.</summary>
public partial class Order
{
    public int OrderId { get; set; }

    public DateOnly OrderDate { get; set; }

    public TimeOnly CollectionTime { get; set; }

    public string CustomerName { get; set; } = null!;

    public string Phone { get; set; } = null!;

    public string? Note { get; set; }

    public decimal Total { get; set; }

    public string Status { get; set; } = null!;

    public DateTime CreatedAt { get; set; }

    public virtual ICollection<OrderItem> Items { get; set; } = new List<OrderItem>();
}
