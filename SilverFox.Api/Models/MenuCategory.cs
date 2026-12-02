using System;
using System.Collections.Generic;

namespace SilverFox.Api.Models;

public partial class MenuCategory
{
    public int CategoryId { get; set; }

    public string MenuType { get; set; } = null!;

    public string Name { get; set; } = null!;

    public string? Description { get; set; }

    public int SortOrder { get; set; }

    public virtual ICollection<MenuItem> MenuItems { get; set; } = new List<MenuItem>();
}
