namespace ZtexApi.Models;

public class ApprovalRecord
{
    public int Id { get; set; }
    public string BillType { get; set; } = "";
    public string BillNo { get; set; } = "";
    public int Level { get; set; }
    public string ApproverCode { get; set; } = "";
    public string ApproverName { get; set; } = "";
    public string Result { get; set; } = "pending";   // pending / approved / rejected
    public string Comment { get; set; } = "";
    public DateTime? ApprovedAt { get; set; }
}
