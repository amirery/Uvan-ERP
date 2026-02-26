using System;
using System.Collections.Generic;

namespace ZtexApi.Models.Generated;

public partial class S表格格式
{
    public string FrmClassName { get; set; } = null!;

    public string ViewName { get; set; } = null!;

    public string FldName { get; set; } = null!;

    public int? ColIndex { get; set; }

    public string? ColCaption { get; set; }

    public bool? ColVisible { get; set; }

    public int? ColWidth { get; set; }

    public int? BandIndex { get; set; }

    public int Id { get; set; }
}
