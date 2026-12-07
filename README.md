# Silver Fox API

ASP.NET Core 8 Web API for **The Silver Fox Pub & Grill** website: table bookings, collection orders and a staff dashboard back end.

Front end: [silverfox-v2](https://github.com/TiaanB12/silverfox-v2) (HTML, CSS and JavaScript).

> Status: in development. Online payment is not built yet, so guests pay when they collect.

## What it does

- **Bookings**: floor-plan tables with zones, seat counts and clash checking by date and time.
- **Orders**: collection orders with menu options.
- **Menu and specials**: categories, items, options and daily specials.
- **Staff dashboard API**: log in, see bookings and orders, update their status.
- **Staff accounts**: the first account is created through a one-time setup endpoint. Passwords are hashed with ASP.NET Core's `PasswordHasher`. Sessions use bearer tokens that last 12 hours.

## Tech

C#, ASP.NET Core 8, Entity Framework Core, SQL Server (LocalDB for development), Swagger/OpenAPI.

## Run it locally

Requirements: .NET 8 SDK and SQL Server LocalDB (it comes with Visual Studio).

```bash
git clone https://github.com/TiaanB12/silverfox-api.git
cd silverfox-api/SilverFox.Api
dotnet run
```

On first start the API creates the `SilverFoxDb` database and seeds the tables, menu, opening hours and site info. Swagger opens in development mode. The default URL is `http://localhost:5119`.

To create the first staff account, call `POST /api/auth/setup`. It only works while no staff accounts exist.

## Project layout

| Folder | Contents |
|---|---|
| `Controllers/` | Auth, Bookings, Orders, Menu, Specials, Tables, Admin |
| `Models/` | EF Core entities and `SilverFoxContext` |
| `Data/` | Database seeding |
| `Database/` | SQL scripts |
| `Helpers/` | South African time helpers |

## Known limitations

- CORS currently allows any origin. Restrict it to the real site before production use.
- No online payments yet.
- No automated tests yet.
