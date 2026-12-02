namespace SilverFox.Api.Models;

/// <summary>A staff member who can log in to the dashboard. Only a hash of the password is stored.</summary>
public partial class StaffUser
{
    public int StaffId { get; set; }

    public string Username { get; set; } = null!;

    public string DisplayName { get; set; } = null!;

    public string PasswordHash { get; set; } = null!;

    public bool IsActive { get; set; }

    public DateTime CreatedAt { get; set; }
}
