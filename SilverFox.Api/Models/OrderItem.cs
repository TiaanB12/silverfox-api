namespace SilverFox.Api.Models;

/// <summary>
/// One line on an order. The dish name and price are copied here,
/// so old orders stay correct even if the menu changes later.
/// </summary>
public partial class OrderItem
{
    public int OrderItemId { get; set; }

    public int OrderId { get; set; }

    public int? ItemId { get; set; }

    public string ItemName { get; set; } = null!;

    public decimal UnitPrice { get; set; }

    public int Quantity { get; set; }

    public virtual Order Order { get; set; } = null!;
}
