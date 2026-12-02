using Microsoft.EntityFrameworkCore;

namespace SilverFox.Api.Models;

// The new tables for bookings, orders, specials, menu options and staff.
// This is a separate "partial" file, so if you ever re-scaffold
// SilverFoxContext.cs from the database, this part is kept.
public partial class SilverFoxContext
{
    public virtual DbSet<MenuItemOption> MenuItemOptions { get; set; }

    public virtual DbSet<Special> Specials { get; set; }

    public virtual DbSet<DiningTable> DiningTables { get; set; }

    public virtual DbSet<Booking> Bookings { get; set; }

    public virtual DbSet<Order> Orders { get; set; }

    public virtual DbSet<OrderItem> OrderItems { get; set; }

    public virtual DbSet<StaffUser> StaffUsers { get; set; }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder)
    {
        // Opening hours use the day number (0 = Sunday ... 6 = Saturday) as the key,
        // so the database must not number them automatically.
        modelBuilder.Entity<OpeningHour>().Property(e => e.DayOfWeek).ValueGeneratedNever();

        modelBuilder.Entity<MenuItemOption>(entity =>
        {
            entity.HasKey(e => e.OptionId);
            entity.Property(e => e.OptionType).HasMaxLength(10);
            entity.Property(e => e.Label).HasMaxLength(100);
            entity.Property(e => e.Price).HasColumnType("decimal(10, 2)");

            entity.HasOne(d => d.Item).WithMany(p => p.Options)
                .HasForeignKey(d => d.ItemId)
                .OnDelete(DeleteBehavior.Cascade)
                .HasConstraintName("FK_MenuItemOptions_MenuItems");
        });

        modelBuilder.Entity<Special>(entity =>
        {
            entity.HasKey(e => e.SpecialId);
            entity.Property(e => e.Title).HasMaxLength(150);
            entity.Property(e => e.Description).HasMaxLength(300);
            entity.Property(e => e.PriceText).HasMaxLength(50);
            entity.Property(e => e.CreatedAt).HasDefaultValueSql("(sysutcdatetime())");
        });

        modelBuilder.Entity<DiningTable>(entity =>
        {
            entity.HasKey(e => e.TableId);
            entity.HasIndex(e => e.Code).IsUnique();
            entity.Property(e => e.Code).HasMaxLength(10);
            entity.Property(e => e.Zone).HasMaxLength(50);
            entity.Property(e => e.Shape).HasMaxLength(10);
        });

        modelBuilder.Entity<Booking>(entity =>
        {
            entity.HasKey(e => e.BookingId);
            entity.HasIndex(e => e.BookingDate);

            // A table can only have one active booking per day (guests may stay all day).
            // Cancelled and no-show bookings don't count, so the table becomes free again.
            entity.HasIndex(e => new { e.TableId, e.BookingDate }, "UX_Bookings_Table_Day")
                .IsUnique()
                .HasFilter("[TableId] IS NOT NULL AND [Status] <> N'Cancelled' AND [Status] <> N'NoShow'");
            entity.Property(e => e.ArrivalTime).HasPrecision(0);
            entity.Property(e => e.CustomerName).HasMaxLength(100);
            entity.Property(e => e.Phone).HasMaxLength(30);
            entity.Property(e => e.Note).HasMaxLength(500);
            entity.Property(e => e.Status).HasMaxLength(20);
            entity.Property(e => e.CreatedAt).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.Table).WithMany(p => p.Bookings)
                .HasForeignKey(d => d.TableId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Bookings_DiningTables");
        });

        modelBuilder.Entity<Order>(entity =>
        {
            entity.HasKey(e => e.OrderId);
            entity.ToTable("Orders");
            entity.HasIndex(e => e.OrderDate);
            entity.Property(e => e.CollectionTime).HasPrecision(0);
            entity.Property(e => e.CustomerName).HasMaxLength(100);
            entity.Property(e => e.Phone).HasMaxLength(30);
            entity.Property(e => e.Note).HasMaxLength(500);
            entity.Property(e => e.Total).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.Status).HasMaxLength(20);
            entity.Property(e => e.CreatedAt).HasDefaultValueSql("(sysutcdatetime())");
        });

        modelBuilder.Entity<OrderItem>(entity =>
        {
            entity.HasKey(e => e.OrderItemId);
            entity.Property(e => e.ItemName).HasMaxLength(250);
            entity.Property(e => e.UnitPrice).HasColumnType("decimal(10, 2)");

            entity.HasOne(d => d.Order).WithMany(p => p.Items)
                .HasForeignKey(d => d.OrderId)
                .OnDelete(DeleteBehavior.Cascade)
                .HasConstraintName("FK_OrderItems_Orders");
        });

        modelBuilder.Entity<StaffUser>(entity =>
        {
            entity.HasKey(e => e.StaffId);
            entity.HasIndex(e => e.Username).IsUnique();
            entity.Property(e => e.Username).HasMaxLength(50);
            entity.Property(e => e.DisplayName).HasMaxLength(100);
            entity.Property(e => e.PasswordHash).HasMaxLength(500);
            entity.Property(e => e.CreatedAt).HasDefaultValueSql("(sysutcdatetime())");
        });
    }
}
