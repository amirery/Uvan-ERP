using System.Data;
using System.Text.RegularExpressions;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Storage;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

/// <summary>
/// 单据号生成服务
/// 对应 Delphi Sv_Data.pas 中的 GetNextMaxNo 函数
/// 使用 SERIALIZABLE 隔离级别 + UPDLOCK 防止并发重号
/// </summary>
public class SequenceService
{
    private readonly ZtexScaffoldContext _db;

    public SequenceService(ZtexScaffoldContext db)
    {
        _db = db;
    }

    /// <summary>
    /// 获取下一个单据号
    /// 示例：GetNextNoAsync("外销合同", "合同编号", "WXH") → "WXH2026001"
    /// </summary>
    public async Task<string> GetNextNoAsync(
        string tableName,
        string fieldName,
        string prefix,
        int digits = 4)
    {
        ValidateSqlIdentifier(tableName);
        ValidateSqlIdentifier(fieldName);

        // 使用 SERIALIZABLE 事务防止并发重号
        await using var tx = await _db.Database.BeginTransactionAsync(IsolationLevel.Serializable);
        try
        {
            // Avoid provider-side scalar alias mapping issues by reading scalar directly.
            var conn = _db.Database.GetDbConnection();
            if (conn.State != ConnectionState.Open)
                await conn.OpenAsync();

            await using var cmd = conn.CreateCommand();
            cmd.Transaction = tx.GetDbTransaction();
            cmd.CommandText = $"""
                SELECT MAX([{fieldName}])
                FROM [{tableName}] WITH (UPDLOCK, HOLDLOCK)
                WHERE [{fieldName}] LIKE @prefix + '%'
                """;
            cmd.Parameters.Add(new SqlParameter("@prefix", prefix));

            var scalar = await cmd.ExecuteScalarAsync();
            var result = scalar == null || scalar == DBNull.Value ? null : scalar.ToString();

            var next = IncrementNo(result, prefix, digits);
            await tx.CommitAsync();
            return next;
        }
        catch
        {
            await tx.RollbackAsync();
            throw;
        }
    }

    private static string IncrementNo(string? current, string prefix, int digits)
    {
        if (string.IsNullOrEmpty(current))
        {
            // 新序列：前缀 + 年份 + 序号（如 WXH2026001）
            return $"{prefix}{DateTime.Now:yyyy}{1.ToString().PadLeft(digits, '0')}";
        }

        // 提取数字部分并加 1
        var yearStr = DateTime.Now.Year.ToString();
        var numPart = current[(prefix.Length + yearStr.Length)..];

        if (int.TryParse(numPart, out var num))
        {
            var newYear = DateTime.Now.Year.ToString();
            // 如果跨年则从 1 重新开始
            var currentYear = current.Substring(prefix.Length, 4);
            var nextNum = currentYear == newYear ? num + 1 : 1;
            return $"{prefix}{newYear}{nextNum.ToString().PadLeft(digits, '0')}";
        }

        throw new InvalidOperationException($"无法解析单据号格式：{current}");
    }

    private static void ValidateSqlIdentifier(string name)
    {
        // table/column names are internal constants, still guard against accidental injection.
        if (!Regex.IsMatch(name, @"^[\p{L}\p{N}_]+$"))
            throw new ArgumentException($"非法标识符: {name}", nameof(name));
    }
}
