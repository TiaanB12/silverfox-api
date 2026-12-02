using System.Globalization;

namespace SilverFox.Api.Helpers;

/// <summary>
/// South African time (UTC+2, no daylight saving), so "today" and "now" are
/// right for the pub even when the API runs on a server in another country.
/// Also holds the pub's kitchen hours and helpers to read dates and times.
/// </summary>
public static class SaTime
{
    public static DateTime Now => DateTime.UtcNow.AddHours(2);

    public static DateOnly Today => DateOnly.FromDateTime(Now);

    public static TimeOnly TimeNow => TimeOnly.FromDateTime(Now);

    /// <summary>The kitchen opens at 10:00 every day.</summary>
    public static readonly TimeOnly KitchenOpens = new(10, 0);

    /// <summary>The kitchen closes at 21:00, or 20:00 on Sundays.</summary>
    public static TimeOnly KitchenCloses(DateOnly date) =>
        date.DayOfWeek == DayOfWeek.Sunday ? new TimeOnly(20, 0) : new TimeOnly(21, 0);

    /// <summary>Reads a date written as yyyy-MM-dd, e.g. 2026-12-05.</summary>
    public static bool TryParseDate(string? text, out DateOnly date) =>
        DateOnly.TryParseExact(text, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out date);

    /// <summary>Reads a time written as HH:mm, e.g. 18:30.</summary>
    public static bool TryParseTime(string? text, out TimeOnly time) =>
        TimeOnly.TryParseExact(text, new[] { "HH:mm", "HH:mm:ss" }, CultureInfo.InvariantCulture, DateTimeStyles.None, out time);

    public static string Format(DateOnly date) => date.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);

    public static string Format(TimeOnly time) => time.ToString("HH:mm", CultureInfo.InvariantCulture);
}
