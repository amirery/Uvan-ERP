using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record BankhzbListItem(string 对账单号, DateTime? 制单日期, string? 年月, string? 公司, double? 收入总金额, double? 支出总金额, bool? 审核ok, string? 业务员名称);
public record BankhzbLineDto(int Id, string? 序号, string? 日期, string? 凭证编号, string? 事项摘要, double? 收入, double? 支出, double? 余额);
public record BankhzbDetailDto(string 对账单号, DateTime? 制单日期, string? 年月, string? 公司, double? 收入总金额, double? 支出总金额, bool? 锁定, bool? 审核ok, string? 部门名称, string? 业务员名称, List<BankhzbLineDto> Lines);
public record SaveBankhzbLineRequest(string? 序号, string? 日期, string? 凭证编号, string? 事项摘要, double? 收入, double? 支出, double? 余额);
public record SaveBankhzbRequest(DateTime? 制单日期, string? 年月, string? 公司, string? 部门名称, string? 业务员名称, List<SaveBankhzbLineRequest> Lines);

public class BankhzbService
{
    private readonly ZtexScaffoldContext _db;
    private readonly SequenceService _seq;
    public BankhzbService(ZtexScaffoldContext db, SequenceService seq) { _db = db; _seq = seq; }

    public async Task<PageResult<BankhzbListItem>> GetListAsync(int page, int pageSize, string? search)
    {
        var q = _db.银行账主表s.AsNoTracking().AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(c => c.对账单号.Contains(search) || (c.公司 != null && c.公司.Contains(search)) || (c.年月 != null && c.年月.Contains(search)));
        var total = await q.CountAsync();
        var items = await q.OrderByDescending(c => c.对账单号).Skip((page - 1) * pageSize).Take(pageSize)
            .Select(c => new BankhzbListItem(c.对账单号, c.制单日期, c.年月, c.公司, c.收入总金额, c.支出总金额, c.审核ok, c.业务员名称))
            .ToListAsync();
        return new PageResult<BankhzbListItem>(items, total);
    }

    public async Task<BankhzbDetailDto?> GetAsync(string no)
    {
        var h = await _db.银行账主表s.AsNoTracking().FirstOrDefaultAsync(c => c.对账单号 == no);
        if (h == null) return null;
        var lines = await _db.银行账明细s.AsNoTracking().Where(l => l.对账单号 == no).OrderBy(l => l.序号)
            .Select(l => new BankhzbLineDto(l.Id, l.序号, l.日期, l.凭证编号, l.事项摘要, l.收入, l.支出, l.余额))
            .ToListAsync();
        return new BankhzbDetailDto(h.对账单号, h.制单日期, h.年月, h.公司, h.收入总金额, h.支出总金额, h.锁定, h.审核ok, h.部门名称, h.业务员名称, lines);
    }

    public async Task<string> GetNextNoAsync() => await _seq.GetNextNoAsync("银行账主表", "对账单号", "DZD");

    public async Task<BankhzbDetailDto> CreateAsync(SaveBankhzbRequest req)
    {
        var no = await GetNextNoAsync();
        _db.银行账主表s.Add(new 银行账主表
        {
            对账单号 = no,
            制单日期 = req.制单日期 ?? DateTime.Today,
            年月 = req.年月,
            公司 = req.公司,
            部门名称 = req.部门名称,
            业务员名称 = req.业务员名称,
            收入总金额 = req.Lines.Sum(l => l.收入 ?? 0),
            支出总金额 = req.Lines.Sum(l => l.支出 ?? 0),
        });
        _db.银行账明细s.AddRange(req.Lines.Select((l, i) => new 银行账明细
        {
            对账单号 = no,
            序号 = l.序号 ?? (i + 1).ToString(),
            公司 = req.公司,
            年月 = req.年月,
            日期 = l.日期,
            凭证编号 = l.凭证编号,
            事项摘要 = l.事项摘要,
            收入 = l.收入,
            支出 = l.支出,
            余额 = l.余额,
        }));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<BankhzbDetailDto> UpdateAsync(string no, SaveBankhzbRequest req)
    {
        var h = await _db.银行账主表s.FindAsync(no) ?? throw new KeyNotFoundException($"对账单号 {no} 不存在");
        h.制单日期 = req.制单日期 ?? h.制单日期;
        h.年月 = req.年月;
        h.公司 = req.公司;
        h.部门名称 = req.部门名称;
        h.业务员名称 = req.业务员名称;
        h.收入总金额 = req.Lines.Sum(l => l.收入 ?? 0);
        h.支出总金额 = req.Lines.Sum(l => l.支出 ?? 0);
        _db.银行账明细s.RemoveRange(_db.银行账明细s.Where(l => l.对账单号 == no));
        _db.银行账明细s.AddRange(req.Lines.Select((l, i) => new 银行账明细
        {
            对账单号 = no,
            序号 = l.序号 ?? (i + 1).ToString(),
            公司 = req.公司,
            年月 = req.年月,
            日期 = l.日期,
            凭证编号 = l.凭证编号,
            事项摘要 = l.事项摘要,
            收入 = l.收入,
            支出 = l.支出,
            余额 = l.余额,
        }));
        await _db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task DeleteAsync(string no)
    {
        var h = await _db.银行账主表s.FindAsync(no) ?? throw new KeyNotFoundException($"对账单号 {no} 不存在");
        _db.银行账明细s.RemoveRange(_db.银行账明细s.Where(l => l.对账单号 == no));
        _db.银行账主表s.Remove(h);
        await _db.SaveChangesAsync();
    }
}
