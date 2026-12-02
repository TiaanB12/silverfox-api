namespace SilverFox.Api.Models;

/// <summary>
/// An option on a dish.
/// "Size" changes the price (e.g. 200g Sirloin R109 / 300g Rump R139).
/// "Choice" doesn't (e.g. Grilled / Fried).
/// </summary>
public partial class MenuItemOption
{
    public int OptionId { get; set; }

    public int ItemId { get; set; }

    public string OptionType { get; set; } = null!;

    public string Label { get; set; } = null!;

    public decimal? Price { get; set; }

    public int SortOrder { get; set; }

    public virtual MenuItem Item { get; set; } = null!;
}
