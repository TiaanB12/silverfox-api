using System;
using System.Collections.Generic;

namespace SilverFox.Api.Models;

public partial class MenuItem
{
    public int ItemId { get; set; }

    public int CategoryId { get; set; }

    public string Name { get; set; } = null!;

    public string? Description { get; set; }

    public decimal Price { get; set; }

    public bool IsAvailable { get; set; }

    public bool IsAlcohol { get; set; }

    public string? ImageUrl { get; set; }

    public int SortOrder { get; set; }

    public DateTime CreatedAt { get; set; }

    public virtual MenuCategory Category { get; set; } = null!;
}
