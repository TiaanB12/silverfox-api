using System.Security.Claims;
using Microsoft.AspNetCore.Authentication.BearerToken;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SilverFox.Api.Models;
// Note: we don't add "using Microsoft.AspNetCore.Identity;" here, because its
// SignInResult would clash with MVC's. The password hasher is written in full below.

namespace SilverFox.Api.Controllers;

public record LoginRequest(string Username, string Password);
public record CreateStaffRequest(string Username, string Password, string DisplayName);
public record AuthStatusDto(bool HasStaff);
public record MeDto(string Username, string DisplayName);

/// <summary>Staff logins for the dashboard.</summary>
[ApiController]
[Route("api/[controller]")]
public class AuthController : ControllerBase
{
    private readonly SilverFoxContext _db;
    private static readonly Microsoft.AspNetCore.Identity.PasswordHasher<StaffUser> Hasher = new();

    public AuthController(SilverFoxContext db) => _db = db;

    // GET api/auth/status
    // Tells the dashboard whether to show "create the first account" or the normal login.
    [HttpGet("status")]
    public async Task<ActionResult<AuthStatusDto>> Status() =>
        new AuthStatusDto(await _db.StaffUsers.AnyAsync());

    // POST api/auth/setup
    // Creates the very first staff account. Only works while there are no staff accounts at all.
    [HttpPost("setup")]
    public async Task<IActionResult> Setup(CreateStaffRequest req)
    {
        if (await _db.StaffUsers.AnyAsync())
            return Conflict(new { message = "The first account has already been created. Please log in." });

        var problem = Validate(req);
        if (problem is not null) return BadRequest(new { message = problem });

        await AddStaff(req);
        return Ok(new { message = "Account created. You can log in now." });
    }

    // POST api/auth/staff  (logged-in staff only)
    // Lets a logged-in staff member add another staff account.
    [Authorize]
    [HttpPost("staff")]
    public async Task<IActionResult> CreateStaff(CreateStaffRequest req)
    {
        var problem = Validate(req);
        if (problem is not null) return BadRequest(new { message = problem });

        var username = req.Username.Trim().ToLowerInvariant();
        if (await _db.StaffUsers.AnyAsync(s => s.Username == username))
            return Conflict(new { message = "That username is already taken." });

        await AddStaff(req);
        return Ok(new { message = $"Account for {req.DisplayName.Trim()} created." });
    }

    // POST api/auth/login
    // Returns { tokenType, accessToken, expiresIn, refreshToken }.
    // The dashboard sends the accessToken with every request: "Authorization: Bearer <token>".
    [HttpPost("login")]
    public async Task<IActionResult> Login(LoginRequest req)
    {
        var username = (req.Username ?? "").Trim().ToLowerInvariant();
        var staff = await _db.StaffUsers.FirstOrDefaultAsync(s => s.Username == username && s.IsActive);

        var ok = staff is not null &&
                 Hasher.VerifyHashedPassword(staff, staff.PasswordHash, req.Password ?? "")
                     != Microsoft.AspNetCore.Identity.PasswordVerificationResult.Failed;

        if (!ok) return Unauthorized(new { message = "Wrong username or password." });

        var claims = new List<Claim>
        {
            new(ClaimTypes.NameIdentifier, staff!.StaffId.ToString()),
            new(ClaimTypes.Name, staff.Username),
            new("display_name", staff.DisplayName)
        };
        var principal = new ClaimsPrincipal(new ClaimsIdentity(claims, BearerTokenDefaults.AuthenticationScheme));

        // The bearer token handler writes the token JSON for us
        return SignIn(principal, BearerTokenDefaults.AuthenticationScheme);
    }

    // GET api/auth/me  (logged-in staff only)
    [Authorize]
    [HttpGet("me")]
    public ActionResult<MeDto> Me() =>
        new MeDto(User.Identity?.Name ?? "", User.FindFirst("display_name")?.Value ?? User.Identity?.Name ?? "");

    private static string? Validate(CreateStaffRequest req)
    {
        var username = (req.Username ?? "").Trim();
        if (username.Length is < 3 or > 50 || !username.All(c => char.IsLetterOrDigit(c) || c is '.' or '_' or '-'))
            return "Usernames need 3 to 50 letters or numbers (no spaces).";
        if ((req.DisplayName ?? "").Trim().Length is < 2 or > 100)
            return "Please enter a name to show on the dashboard.";
        if ((req.Password ?? "").Length < 8)
            return "Passwords need at least 8 characters.";
        return null;
    }

    private async Task AddStaff(CreateStaffRequest req)
    {
        var staff = new StaffUser
        {
            Username = req.Username.Trim().ToLowerInvariant(),
            DisplayName = req.DisplayName.Trim(),
            IsActive = true
        };
        staff.PasswordHash = Hasher.HashPassword(staff, req.Password);
        _db.StaffUsers.Add(staff);
        await _db.SaveChangesAsync();
    }
}
