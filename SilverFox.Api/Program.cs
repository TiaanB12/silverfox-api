using Microsoft.AspNetCore.Authentication.BearerToken;
using Microsoft.EntityFrameworkCore;
using Microsoft.OpenApi.Models;
using SilverFox.Api.Data;
using SilverFox.Api.Models;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();

// Swagger, with an "Authorize" button so you can test the staff endpoints:
// log in with POST /api/auth/login, copy the accessToken, click Authorize and paste it.
builder.Services.AddSwaggerGen(c =>
{
    c.AddSecurityDefinition("Bearer", new OpenApiSecurityScheme
    {
        Type = SecuritySchemeType.Http,
        Scheme = "bearer",
        Description = "Paste the accessToken from POST /api/auth/login"
    });
    c.AddSecurityRequirement(new OpenApiSecurityRequirement
    {
        {
            new OpenApiSecurityScheme { Reference = new OpenApiReference { Type = ReferenceType.SecurityScheme, Id = "Bearer" } },
            Array.Empty<string>()
        }
    });
});

// Connect the API to the SilverFoxDb database.
// UseCompatibilityLevel(120) makes EF write SQL that works on older SQL Server versions too.
builder.Services.AddDbContext<SilverFoxContext>(options =>
    options.UseSqlServer(
        builder.Configuration.GetConnectionString("SilverFox"),
        sql => sql
            .UseCompatibilityLevel(120)
            // Online, a free Azure SQL database "sleeps" when nobody uses it. This keeps
            // retrying for a short while instead of failing while it wakes up.
            .EnableRetryOnFailure(maxRetryCount: 6, maxRetryDelay: TimeSpan.FromSeconds(10), errorNumbersToAdd: null)));

// Staff logins: after logging in, the dashboard gets a token that lasts 12 hours (a shift).
builder.Services
    .AddAuthentication(BearerTokenDefaults.AuthenticationScheme)
    .AddBearerToken(BearerTokenDefaults.AuthenticationScheme, o => o.BearerTokenExpiration = TimeSpan.FromHours(12));
builder.Services.AddAuthorization();

// Let the website (Live Server on your laptop, or Vercel online) call this API.
builder.Services.AddCors(o => o.AddPolicy("website", p => p
    .AllowAnyOrigin()
    .AllowAnyHeader()
    .AllowAnyMethod()));

var app = builder.Build();

// Create the database and fill it with the starting data the first time the API runs
using (var scope = app.Services.CreateScope())
{
    var db = scope.ServiceProvider.GetRequiredService<SilverFoxContext>();
    var logger = scope.ServiceProvider.GetRequiredService<ILogger<Program>>();
    await DbSeeder.SeedAsync(db, logger);
}

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}
else
{
    // Only force https when it's online; on your laptop the website talks to http://localhost:5119
    app.UseHttpsRedirection();
}

app.UseCors("website");
app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();

app.Run();
