using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Tests.Helpers;

/// <summary>
/// Creates an isolated in-memory ZtexScaffoldContext per test.
/// Each call returns a fresh database (unique name = no cross-test state leakage).
/// </summary>
public static class TestDbContextFactory
{
    public static ZtexScaffoldContext Create(string? dbName = null)
    {
        var name = dbName ?? $"TestDb_{Guid.NewGuid():N}";
        var options = new DbContextOptionsBuilder<ZtexScaffoldContext>()
            .UseInMemoryDatabase(name)
            .Options;
        return new ZtexScaffoldContext(options);
    }
}
