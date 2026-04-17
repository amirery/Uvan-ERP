using Microsoft.EntityFrameworkCore;
using ZtexApi.Data;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record SmqdItem(
    int Id,
    string? GunId,
    DateTime? ScanDate,
    string? Uuid,
    string? Qrcode,
    string? Scm,
    string? EmpFac,
    string? FacRoom,
    string? Depart,
    string? EmpXm,
    string? GxMc,
    string? OrderNo
);

public class SmqdService(ZtexScaffoldContext db)
{
    public async Task<(List<SmqdItem> Items, int Total)> ListAsync(string? search, int page, int pageSize)
    {
        var q = db.生产扫码待处理s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.OrderNo!.Contains(search) || x.EmpXm!.Contains(search) || x.GxMc!.Contains(search));

        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.ScanDate)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new SmqdItem(x.Id, x.GunId, x.ScanDate, x.Uuid, x.Qrcode,
                x.Scm, x.EmpFac, x.FacRoom, x.Depart, x.EmpXm, x.GxMc, x.OrderNo))
            .ToListAsync();
        return (items, total);
    }
}
