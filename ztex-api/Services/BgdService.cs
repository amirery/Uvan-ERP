using Microsoft.EntityFrameworkCore;
using ZtexApi.Data;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

public record BgdListItem(
    string 报工单号,
    DateTime? 日期,
    string? 生产部门,
    string? 关联订单号,
    double? 报工总产量,
    string? 报工产品名称,
    string? 生产人员,
    string? 制单人员,
    string? 签审状态,
    bool? 完成
);

public record BgdLineItem(
    int Id,
    string? 订单号,
    string? 生产传递单号,
    string? 产品编号,
    string? 产品名称,
    string? 产品规格,
    DateTime? 日期,
    string? 员工姓名,
    string? 工序,
    double? 产量
);

public record BgdDetailDto(
    string 报工单号,
    DateTime? 日期,
    string? 生产部门,
    string? 关联订单号,
    double? 报工总产量,
    string? 报工产品名称,
    string? 生产人员,
    string? 制单人员,
    string? 制单部门,
    bool? 提交,
    bool? 经理审核,
    bool? 总经理审核,
    string? 签审状态,
    bool? 完成,
    List<BgdLineItem> 明细
);

public record SaveBgdRequest(
    DateTime? 日期,
    string? 生产部门,
    string? 关联订单号,
    double? 报工总产量,
    string? 报工产品名称,
    string? 生产人员,
    string? 制单人员,
    string? 制单部门
);

public class BgdService(ZtexScaffoldContext db, SequenceService seq)
{
    public async Task<(List<BgdListItem> Items, int Total)> ListAsync(string? search, int page, int pageSize)
    {
        var q = db.生产报工单s.AsQueryable();
        if (!string.IsNullOrWhiteSpace(search))
            q = q.Where(x => x.报工单号.Contains(search) || x.关联订单号!.Contains(search) || x.报工产品名称!.Contains(search));

        var total = await q.CountAsync();
        var items = await q.OrderByDescending(x => x.日期)
            .Skip((page - 1) * pageSize).Take(pageSize)
            .Select(x => new BgdListItem(
                x.报工单号, x.日期, x.生产部门, x.关联订单号,
                x.报工总产量, x.报工产品名称, x.生产人员, x.制单人员, x.签审状态, x.完成))
            .ToListAsync();
        return (items, total);
    }

    public async Task<BgdDetailDto?> GetAsync(string no)
    {
        var h = await db.生产报工单s.FirstOrDefaultAsync(x => x.报工单号 == no);
        if (h == null) return null;
        var lines = await db.生产报工产量s
            .Where(x => x.生产传递单号 == no)
            .Select(x => new BgdLineItem(x.Id, x.订单号, x.生产传递单号, x.产品编号, x.产品名称, x.产品规格, x.日期, x.员工姓名, x.工序, x.产量))
            .ToListAsync();
        return new BgdDetailDto(h.报工单号, h.日期, h.生产部门, h.关联订单号, h.报工总产量,
            h.报工产品名称, h.生产人员, h.制单人员, h.制单部门,
            h.提交, h.经理审核, h.总经理审核, h.签审状态, h.完成, lines);
    }

    public async Task<BgdDetailDto> CreateAsync(SaveBgdRequest req)
    {
        var no = await seq.NextAsync("BGD");
        var entity = new ZtexApi.Models.Generated.生产报工单
        {
            报工单号 = no,
            日期 = req.日期,
            生产部门 = req.生产部门,
            关联订单号 = req.关联订单号,
            报工总产量 = req.报工总产量,
            报工产品名称 = req.报工产品名称,
            生产人员 = req.生产人员,
            制单人员 = req.制单人员,
            制单部门 = req.制单部门,
        };
        db.生产报工单s.Add(entity);
        await db.SaveChangesAsync();
        return (await GetAsync(no))!;
    }

    public async Task<BgdDetailDto?> UpdateAsync(string no, SaveBgdRequest req)
    {
        var entity = await db.生产报工单s.FirstOrDefaultAsync(x => x.报工单号 == no);
        if (entity == null) return null;
        entity.日期 = req.日期;
        entity.生产部门 = req.生产部门;
        entity.关联订单号 = req.关联订单号;
        entity.报工总产量 = req.报工总产量;
        entity.报工产品名称 = req.报工产品名称;
        entity.生产人员 = req.生产人员;
        entity.制单人员 = req.制单人员;
        entity.制单部门 = req.制单部门;
        await db.SaveChangesAsync();
        return await GetAsync(no);
    }

    public async Task DeleteAsync(string no)
    {
        var entity = await db.生产报工单s.FirstOrDefaultAsync(x => x.报工单号 == no);
        if (entity != null) { db.生产报工单s.Remove(entity); await db.SaveChangesAsync(); }
    }
}
