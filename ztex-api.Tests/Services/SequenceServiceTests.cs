using System.Reflection;
using FluentAssertions;
using ZtexApi.Services;
using Xunit;

namespace ZtexApi.Tests.Services;

/// <summary>
/// Tests the private static IncrementNo logic inside SequenceService
/// via reflection (no database needed).
/// </summary>
public class SequenceServiceTests
{
    // Grab the private static method once
    private static readonly MethodInfo _incrementNo =
        typeof(SequenceService)
            .GetMethod("IncrementNo", BindingFlags.NonPublic | BindingFlags.Static)!;

    private static string IncrementNo(string? current, string prefix, int digits = 4)
        => (string)_incrementNo.Invoke(null, [current, prefix, digits])!;

    [Fact]
    public void FirstRecord_ReturnsPrefix_Year_0001()
    {
        var year = DateTime.Now.Year.ToString();
        var result = IncrementNo(null, "WXH");
        result.Should().Be($"WXH{year}0001");
    }

    [Fact]
    public void Increment_WithinSameYear_AddsOne()
    {
        var year = DateTime.Now.Year.ToString();
        var current = $"WXH{year}0005";
        var result = IncrementNo(current, "WXH");
        result.Should().Be($"WXH{year}0006");
    }

    [Fact]
    public void Increment_CrossYear_ResetsToOne()
    {
        // Simulate a record from last year
        var lastYear = (DateTime.Now.Year - 1).ToString();
        var thisYear = DateTime.Now.Year.ToString();
        var current = $"SKR{lastYear}0099";
        var result = IncrementNo(current, "SKR");
        result.Should().Be($"SKR{thisYear}0001");
    }

    [Fact]
    public void Increment_LargeSequence_PadsCorrectly()
    {
        var year = DateTime.Now.Year.ToString();
        var current = $"DDPS{year}0099";
        var result = IncrementNo(current, "DDPS");
        result.Should().Be($"DDPS{year}0100");
    }

    [Fact]
    public void ValidateSqlIdentifier_RejectsInjection()
    {
        var method = typeof(SequenceService)
            .GetMethod("ValidateSqlIdentifier", BindingFlags.NonPublic | BindingFlags.Static)!;
        var act = () => method.Invoke(null, ["table; DROP TABLE Users--"]);
        act.Should().Throw<TargetInvocationException>()
           .WithInnerException<ArgumentException>();
    }

    [Fact]
    public void ValidateSqlIdentifier_AcceptsChineseTableName()
    {
        var method = typeof(SequenceService)
            .GetMethod("ValidateSqlIdentifier", BindingFlags.NonPublic | BindingFlags.Static)!;
        // Should not throw
        var act = () => method.Invoke(null, ["外销合同"]);
        act.Should().NotThrow();
    }
}
