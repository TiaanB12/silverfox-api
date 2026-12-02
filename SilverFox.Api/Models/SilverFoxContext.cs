using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace SilverFox.Api.Models;

public partial class SilverFoxContext : DbContext
{
    public SilverFoxContext(DbContextOptions<SilverFoxContext> options)
        : base(options)
    {
    }

    public virtual DbSet<MenuCategory> MenuCategories { get; set; }

    public virtual DbSet<MenuItem> MenuItems { get; set; }

    public virtual DbSet<OpeningHour> OpeningHours { get; set; }

    public virtual DbSet<SiteInfo> SiteInfos { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<MenuCategory>(entity =>
        {
            entity.HasKey(e => e.CategoryId);

            entity.HasIndex(e => e.Name, "UQ_MenuCategories_Name").IsUnique();

            entity.Property(e => e.Description).HasMaxLength(300);
            entity.Property(e => e.MenuType)
                .HasMaxLength(10)
                .HasDefaultValue("Food");
            entity.Property(e => e.Name).HasMaxLength(100);
        });

        modelBuilder.Entity<MenuItem>(entity =>
        {
            entity.HasKey(e => e.ItemId);

            entity.HasIndex(e => e.CategoryId, "IX_MenuItems_CategoryId");

            entity.Property(e => e.CreatedAt).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Description).HasMaxLength(500);
            entity.Property(e => e.ImageUrl).HasMaxLength(300);
            entity.Property(e => e.IsAvailable).HasDefaultValue(true);
            entity.Property(e => e.Name).HasMaxLength(150);
            entity.Property(e => e.Price).HasColumnType("decimal(10, 2)");

            entity.HasOne(d => d.Category).WithMany(p => p.MenuItems)
                .HasForeignKey(d => d.CategoryId)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_MenuItems_MenuCategories");
        });

        modelBuilder.Entity<OpeningHour>(entity =>
        {
            entity.HasKey(e => e.DayOfWeek);

            entity.Property(e => e.ClosesAt).HasPrecision(0);
            entity.Property(e => e.OpensAt).HasPrecision(0);
        });

        modelBuilder.Entity<SiteInfo>(entity =>
        {
            entity.HasKey(e => e.InfoKey);

            entity.ToTable("SiteInfo");

            entity.Property(e => e.InfoKey).HasMaxLength(50);
            entity.Property(e => e.InfoValue).HasMaxLength(500);
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
