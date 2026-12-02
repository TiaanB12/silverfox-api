using System;
using System.Collections.Generic;

namespace SilverFox.Api.Models;

public partial class OpeningHour
{
    public byte DayOfWeek { get; set; }

    public bool IsClosed { get; set; }

    public TimeOnly? OpensAt { get; set; }

    public TimeOnly? ClosesAt { get; set; }
}
