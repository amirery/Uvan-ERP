using Microsoft.EntityFrameworkCore;
using ZtexApi.Models.Generated;

namespace ZtexApi.Services;

/// <summary>
/// 签核流程服务，对应 Delphi Sign_unit.pas
/// 操作真实数据库中的 S审批信息 表
/// </summary>
public class ApprovalService
{
    private readonly ZtexScaffoldContext _db;

    public ApprovalService(ZtexScaffoldContext db)
    {
        _db = db;
    }

    public async Task<List<S审批信息>> GetRecordsAsync(string billType, string billNo)
    {
        return await _db.S审批信息s
            .Where(r => r.单据名 == billType && r.单据号 == billNo)
            .ToListAsync();
    }

    public async Task ApproveManagerAsync(string billType, string billNo, string approverName, string comment)
    {
        var record = await _db.S审批信息s
            .Where(r => r.单据名 == billType && r.单据号 == billNo)
            .FirstOrDefaultAsync()
            ?? throw new InvalidOperationException("未找到审批记录");

        record.经理审核 = true;
        record.经理签名 = approverName;
        record.经理日期 = DateTime.Now;
        record.经理意见 = comment;
        await _db.SaveChangesAsync();
    }

    public async Task ApproveGmAsync(string billType, string billNo, string approverName, string comment)
    {
        var record = await _db.S审批信息s
            .Where(r => r.单据名 == billType && r.单据号 == billNo)
            .FirstOrDefaultAsync()
            ?? throw new InvalidOperationException("未找到审批记录");

        record.总经理审核 = true;
        record.总经理签名 = approverName;
        record.总经理日期 = DateTime.Now;
        record.总经理意见 = comment;
        record.完成 = true;
        record.审批状态 = "已通过";
        await _db.SaveChangesAsync();
    }

    public async Task RejectAsync(string billType, string billNo, string approverName, string comment)
    {
        var record = await _db.S审批信息s
            .Where(r => r.单据名 == billType && r.单据号 == billNo)
            .FirstOrDefaultAsync()
            ?? throw new InvalidOperationException("未找到审批记录");

        record.审批状态 = "已拒绝";
        record.完成 = true;
        await _db.SaveChangesAsync();
    }
}
