namespace SilverFox.Api.Models;

// Adds the list of options to the scaffolded MenuItem class.
// Kept in its own file so re-scaffolding MenuItem.cs won't remove it.
public partial class MenuItem
{
    public virtual ICollection<MenuItemOption> Options { get; set; } = new List<MenuItemOption>();
}
