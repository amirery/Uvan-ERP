using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record FcodeItem(int Id, string? Code, string? Name, string? Remark);

/// <summary>
/// Generic manager for F_ lookup tables.
/// Each entry maps: tableName -> (table, codeCol, nameCol, remarkCol)
/// </summary>
public class FcodeService
{
    private readonly ZtexScaffoldContext _db;

    private static readonly Dictionary<string, (string table, string codeCol, string nameCol, string? remarkCol)> Tables = new()
    {
        ["产品名称"]    = ("F产品名称",    "序号",     "产品名称",   "统计品名"),
        ["克重"]       = ("F克重",        "编码",     "克重",       "备注"),
        ["处理"]       = ("F处理",        "编码",     "处理",       "备注"),
        ["付款方式"]   = ("F付款方式表",  "编码",     "付款方式",   "备注"),
        ["价格条款"]   = ("F价格条款表",  "编码",     "价格条款",   "备注"),
        ["包装方式"]   = ("F包装方式表",  "编码",     "包装方式",   "备注"),
        ["产品款式"]   = ("F产品款式",    "编码",     "产品款式",   "备注"),
        ["产品类型"]   = ("F产品类型",    "编码",     "产品类型",   "备注"),
        ["产品规格"]   = ("F产品规格",    "编码",     "产品规格",   "备注"),
        ["仓库列表"]   = ("F仓库列表",    "仓库编号", "仓库名称",   "备注"),
        ["费用项目"]   = ("费用项目",     "编码",     "费用名称",   "备注"),
    };

    public FcodeService(ZtexScaffoldContext db) => _db = db;

    public IEnumerable<string> GetTableNames() => Tables.Keys;

    public async Task<List<FcodeItem>> ListAsync(string type)
    {
        if (!Tables.TryGetValue(type, out var t))
            throw new ArgumentException($"Unknown type: {type}");
        var (table, codeCol, nameCol, remarkCol) = t;
        var remarkSql = remarkCol != null ? $", [{remarkCol}]" : ", NULL";
        var sql = $"SELECT [Id], [{codeCol}], [{nameCol}]{remarkSql} FROM [{table}] ORDER BY [Id]";
        var result = new List<FcodeItem>();
        var conn = _db.Database.GetDbConnection();
        await conn.OpenAsync();
        try
        {
            using var cmd = conn.CreateCommand();
            cmd.CommandText = sql;
            using var reader = await cmd.ExecuteReaderAsync();
            while (await reader.ReadAsync())
                result.Add(new FcodeItem(
                    reader.GetInt32(0),
                    reader.IsDBNull(1) ? null : reader.GetString(1),
                    reader.IsDBNull(2) ? null : reader.GetString(2),
                    reader.IsDBNull(3) ? null : reader.GetString(3)));
        }
        finally { await conn.CloseAsync(); }
        return result;
    }

    public async Task<FcodeItem> CreateAsync(string type, string? code, string? name, string? remark)
    {
        if (!Tables.TryGetValue(type, out var t))
            throw new ArgumentException($"Unknown type: {type}");
        var (table, codeCol, nameCol, remarkCol) = t;
        var remarkSql = remarkCol != null ? $", [{remarkCol}]" : "";
        var remarkVal = remarkCol != null ? ", @r" : "";
        var sql = $"INSERT INTO [{table}] ([{codeCol}], [{nameCol}]{remarkSql}) OUTPUT INSERTED.[Id] VALUES (@c, @n{remarkVal})";
        var conn = _db.Database.GetDbConnection();
        await conn.OpenAsync();
        try
        {
            using var cmd = conn.CreateCommand();
            cmd.CommandText = sql;
            cmd.Parameters.Add(new SqlParameter("@c", (object?)code ?? DBNull.Value));
            cmd.Parameters.Add(new SqlParameter("@n", (object?)name ?? DBNull.Value));
            if (remarkCol != null)
                cmd.Parameters.Add(new SqlParameter("@r", (object?)remark ?? DBNull.Value));
            var id = (int)(await cmd.ExecuteScalarAsync())!;
            return new FcodeItem(id, code, name, remark);
        }
        finally { await conn.CloseAsync(); }
    }

    public async Task<bool> UpdateAsync(string type, int id, string? code, string? name, string? remark)
    {
        if (!Tables.TryGetValue(type, out var t))
            throw new ArgumentException($"Unknown type: {type}");
        var (table, codeCol, nameCol, remarkCol) = t;
        var remarkSql = remarkCol != null ? $", [{remarkCol}] = @r" : "";
        var sql = $"UPDATE [{table}] SET [{codeCol}] = @c, [{nameCol}] = @n{remarkSql} WHERE [Id] = @id";
        var conn = _db.Database.GetDbConnection();
        await conn.OpenAsync();
        try
        {
            using var cmd = conn.CreateCommand();
            cmd.CommandText = sql;
            cmd.Parameters.Add(new SqlParameter("@c", (object?)code ?? DBNull.Value));
            cmd.Parameters.Add(new SqlParameter("@n", (object?)name ?? DBNull.Value));
            if (remarkCol != null)
                cmd.Parameters.Add(new SqlParameter("@r", (object?)remark ?? DBNull.Value));
            cmd.Parameters.Add(new SqlParameter("@id", id));
            return await cmd.ExecuteNonQueryAsync() > 0;
        }
        finally { await conn.CloseAsync(); }
    }

    public async Task<bool> DeleteAsync(string type, int id)
    {
        if (!Tables.TryGetValue(type, out var t))
            throw new ArgumentException($"Unknown type: {type}");
        var sql = $"DELETE FROM [{t.table}] WHERE [Id] = @id";
        var conn = _db.Database.GetDbConnection();
        await conn.OpenAsync();
        try
        {
            using var cmd = conn.CreateCommand();
            cmd.CommandText = sql;
            cmd.Parameters.Add(new SqlParameter("@id", id));
            return await cmd.ExecuteNonQueryAsync() > 0;
        }
        finally { await conn.CloseAsync(); }
    }
}
