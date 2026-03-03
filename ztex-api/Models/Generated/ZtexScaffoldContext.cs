using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace ZtexApi.Models.Generated;

public partial class ZtexScaffoldContext : DbContext
{
    public ZtexScaffoldContext(DbContextOptions<ZtexScaffoldContext> options)
        : base(options)
    {
    }

    public virtual DbSet<AgvLog> AgvLogs { get; set; }

    public virtual DbSet<AgvTask> AgvTasks { get; set; }

    public virtual DbSet<AgvUser> AgvUsers { get; set; }

    public virtual DbSet<AmzShip> AmzShips { get; set; }

    public virtual DbSet<AmzShipMx> AmzShipMxes { get; set; }

    public virtual DbSet<AmzShipMxView> AmzShipMxViews { get; set; }

    public virtual DbSet<AmzSku> AmzSkus { get; set; }

    public virtual DbSet<AmzorderView> AmzorderViews { get; set; }

    public virtual DbSet<AmzorderView2> AmzorderView2s { get; set; }

    public virtual DbSet<Amz亚马逊核对表> Amz亚马逊核对表s { get; set; }

    public virtual DbSet<Amz合同调差> Amz合同调差s { get; set; }

    public virtual DbSet<Amz订单> Amz订单s { get; set; }

    public virtual DbSet<A工厂加工费> A工厂加工费s { get; set; }

    public virtual DbSet<Bomdelid> Bomdelids { get; set; }

    public virtual DbSet<Bom清单> Bom清单s { get; set; }

    public virtual DbSet<Bom清单view> Bom清单views { get; set; }

    public virtual DbSet<Bom表toDel> Bom表toDels { get; set; }

    public virtual DbSet<CFactory> CFactories { get; set; }

    public virtual DbSet<DeleteAudit生产> DeleteAudit生产s { get; set; }

    public virtual DbSet<F0字典格式> F0字典格式s { get; set; }

    public virtual DbSet<FAgv库位表> FAgv库位表s { get; set; }

    public virtual DbSet<Ff库位条形码bak> Ff库位条形码baks { get; set; }

    public virtual DbSet<F产品名称> F产品名称s { get; set; }

    public virtual DbSet<F产品标准字段> F产品标准字段s { get; set; }

    public virtual DbSet<F产品款式> F产品款式s { get; set; }

    public virtual DbSet<F产品类别中英文对照> F产品类别中英文对照s { get; set; }

    public virtual DbSet<F产品类型> F产品类型s { get; set; }

    public virtual DbSet<F产品规格> F产品规格s { get; set; }

    public virtual DbSet<F产地> F产地s { get; set; }

    public virtual DbSet<F仓库列表> F仓库列表s { get; set; }

    public virtual DbSet<F付款方式表> F付款方式表s { get; set; }

    public virtual DbSet<F价格条款表> F价格条款表s { get; set; }

    public virtual DbSet<F传递单格式类型> F传递单格式类型s { get; set; }

    public virtual DbSet<F克重> F克重s { get; set; }

    public virtual DbSet<F其他合同> F其他合同s { get; set; }

    public virtual DbSet<F出勤天数> F出勤天数s { get; set; }

    public virtual DbSet<F出货状态> F出货状态s { get; set; }

    public virtual DbSet<F包装方式表> F包装方式表s { get; set; }

    public virtual DbSet<F单据删除关联表> F单据删除关联表s { get; set; }

    public virtual DbSet<F单据审批人> F单据审批人s { get; set; }

    public virtual DbSet<F可选备注内容> F可选备注内容s { get; set; }

    public virtual DbSet<F员工码表> F员工码表s { get; set; }

    public virtual DbSet<F国家列表> F国家列表s { get; set; }

    public virtual DbSet<F国家列表2> F国家列表2s { get; set; }

    public virtual DbSet<F地区国别> F地区国别s { get; set; }

    public virtual DbSet<F处理> F处理s { get; set; }

    public virtual DbSet<F外币汇率表> F外币汇率表s { get; set; }

    public virtual DbSet<F客户来源> F客户来源s { get; set; }

    public virtual DbSet<F客户等级> F客户等级s { get; set; }

    public virtual DbSet<F客户类型> F客户类型s { get; set; }

    public virtual DbSet<F小组> F小组s { get; set; }

    public virtual DbSet<F工资部门分配表> F工资部门分配表s { get; set; }

    public virtual DbSet<F库位条形码> F库位条形码s { get; set; }

    public virtual DbSet<F应付帐款余额调整表> F应付帐款余额调整表s { get; set; }

    public virtual DbSet<F应收帐款余额调整表> F应收帐款余额调整表s { get; set; }

    public virtual DbSet<F开户银行> F开户银行s { get; set; }

    public virtual DbSet<F快递公司> F快递公司s { get; set; }

    public virtual DbSet<F成品工序> F成品工序s { get; set; }

    public virtual DbSet<F扫码枪类型> F扫码枪类型s { get; set; }

    public virtual DbSet<F支付方式表> F支付方式表s { get; set; }

    public virtual DbSet<F收付款抬头> F收付款抬头s { get; set; }

    public virtual DbSet<F收款类型> F收款类型s { get; set; }

    public virtual DbSet<F收汇方式表> F收汇方式表s { get; set; }

    public virtual DbSet<F数量单位> F数量单位s { get; set; }

    public virtual DbSet<F柬埔寨员工入职表> F柬埔寨员工入职表s { get; set; }

    public virtual DbSet<F柬埔寨面料> F柬埔寨面料s { get; set; }

    public virtual DbSet<F柬埔寨面料出库> F柬埔寨面料出库s { get; set; }

    public virtual DbSet<F样品货物类型> F样品货物类型s { get; set; }

    public virtual DbSet<F款项类别付款> F款项类别付款s { get; set; }

    public virtual DbSet<F款项类别收款> F款项类别收款s { get; set; }

    public virtual DbSet<F款项项目> F款项项目s { get; set; }

    public virtual DbSet<F海关编码> F海关编码s { get; set; }

    public virtual DbSet<F消息状态> F消息状态s { get; set; }

    public virtual DbSet<F生产单位> F生产单位s { get; set; }

    public virtual DbSet<F生产工序st> F生产工序sts { get; set; }

    public virtual DbSet<F生产报表列表> F生产报表列表s { get; set; }

    public virtual DbSet<F生产部门> F生产部门s { get; set; }

    public virtual DbSet<F生产部门员工> F生产部门员工s { get; set; }

    public virtual DbSet<F电商订单类型> F电商订单类型s { get; set; }

    public virtual DbSet<F目的港口> F目的港口s { get; set; }

    public virtual DbSet<F省份城市> F省份城市s { get; set; }

    public virtual DbSet<F类别表> F类别表s { get; set; }

    public virtual DbSet<F经营类别> F经营类别s { get; set; }

    public virtual DbSet<F花型印花方式> F花型印花方式s { get; set; }

    public virtual DbSet<F花型图片类型> F花型图片类型s { get; set; }

    public virtual DbSet<F花型确认> F花型确认s { get; set; }

    public virtual DbSet<F花型类型> F花型类型s { get; set; }

    public virtual DbSet<F花型经纬向> F花型经纬向s { get; set; }

    public virtual DbSet<F裁剪尺寸用料表> F裁剪尺寸用料表s { get; set; }

    public virtual DbSet<F订单来源> F订单来源s { get; set; }

    public virtual DbSet<F货柜柜型> F货柜柜型s { get; set; }

    public virtual DbSet<F贷代公司> F贷代公司s { get; set; }

    public virtual DbSet<F贸易方式表> F贸易方式表s { get; set; }

    public virtual DbSet<F费用项目> F费用项目s { get; set; }

    public virtual DbSet<F起运港口> F起运港口s { get; set; }

    public virtual DbSet<F车间员工表> F车间员工表s { get; set; }

    public virtual DbSet<F车间工序> F车间工序s { get; set; }

    public virtual DbSet<F辅料大类> F辅料大类s { get; set; }

    public virtual DbSet<F辅料项目> F辅料项目s { get; set; }

    public virtual DbSet<F运费支付方式表> F运费支付方式表s { get; set; }

    public virtual DbSet<F运输方式表> F运输方式表s { get; set; }

    public virtual DbSet<F送货地点> F送货地点s { get; set; }

    public virtual DbSet<F采购加工合同类型> F采购加工合同类型s { get; set; }

    public virtual DbSet<F销售合同类型> F销售合同类型s { get; set; }

    public virtual DbSet<F销售平台> F销售平台s { get; set; }

    public virtual DbSet<F门幅> F门幅s { get; set; }

    public virtual DbSet<F面料名称> F面料名称s { get; set; }

    public virtual DbSet<F面料工序> F面料工序s { get; set; }

    public virtual DbSet<F颜色> F颜色s { get; set; }

    public virtual DbSet<Gxhtmx> Gxhtmxes { get; set; }

    public virtual DbSet<G员工花名册> G员工花名册s { get; set; }

    public virtual DbSet<G考勤表> G考勤表s { get; set; }

    public virtual DbSet<J车间工作日计划> J车间工作日计划s { get; set; }

    public virtual DbSet<Mis生产码> Mis生产码s { get; set; }

    public virtual DbSet<Mis生产码0> Mis生产码0s { get; set; }

    public virtual DbSet<Pmc生产排产> Pmc生产排产s { get; set; }

    public virtual DbSet<Pmc生产计划> Pmc生产计划s { get; set; }

    public virtual DbSet<Pmc订单入库实际交期view> Pmc订单入库实际交期views { get; set; }

    public virtual DbSet<Pmc订单实际交期> Pmc订单实际交期s { get; set; }

    public virtual DbSet<Pmc订单评审交期view> Pmc订单评审交期views { get; set; }

    public virtual DbSet<Pmc辅料计划基准交期view> Pmc辅料计划基准交期views { get; set; }

    public virtual DbSet<Pmc辅料计划大类基准交期view> Pmc辅料计划大类基准交期views { get; set; }

    public virtual DbSet<SAttach> SAttaches { get; set; }

    public virtual DbSet<SKey> SKeys { get; set; }

    public virtual DbSet<ScmTemp> ScmTemps { get; set; }

    public virtual DbSet<Sc包装每日排单view> Sc包装每日排单views { get; set; }

    public virtual DbSet<Sc绣片每日排单view> Sc绣片每日排单views { get; set; }

    public virtual DbSet<Sc缝纫每日排单view> Sc缝纫每日排单views { get; set; }

    public virtual DbSet<Sc裁剪每日排单view> Sc裁剪每日排单views { get; set; }

    public virtual DbSet<Sc防尘袋每日排单view> Sc防尘袋每日排单views { get; set; }

    public virtual DbSet<SkutoDel> SkutoDels { get; set; }

    public virtual DbSet<SysIdhi> SysIdhis { get; set; }

    public virtual DbSet<Sys员工信息表> Sys员工信息表s { get; set; }

    public virtual DbSet<S分箱数据> S分箱数据s { get; set; }

    public virtual DbSet<S分箱明细> S分箱明细s { get; set; }

    public virtual DbSet<S单据明细显示列> S单据明细显示列s { get; set; }

    public virtual DbSet<S审批人规则> S审批人规则s { get; set; }

    public virtual DbSet<S审批信息> S审批信息s { get; set; }

    public virtual DbSet<S审批窗体> S审批窗体s { get; set; }

    public virtual DbSet<S扫码记录> S扫码记录s { get; set; }

    public virtual DbSet<S最大单据编号> S最大单据编号s { get; set; }

    public virtual DbSet<S消息中心> S消息中心s { get; set; }

    public virtual DbSet<S系统日志> S系统日志s { get; set; }

    public virtual DbSet<S节假日> S节假日s { get; set; }

    public virtual DbSet<S表格格式> S表格格式s { get; set; }

    public virtual DbSet<S默认条款或内容> S默认条款或内容s { get; set; }

    public virtual DbSet<Tbl1abc> Tbl1abcs { get; set; }

    public virtual DbSet<TmpGzhzb0008> TmpGzhzb0008s { get; set; }

    public virtual DbSet<TmpGzhzb0010> TmpGzhzb0010s { get; set; }

    public virtual DbSet<TmpGzhzb0013> TmpGzhzb0013s { get; set; }

    public virtual DbSet<TmpGzhzb0017> TmpGzhzb0017s { get; set; }

    public virtual DbSet<TmpGzhzb0033> TmpGzhzb0033s { get; set; }

    public virtual DbSet<TmpGzhzb999> TmpGzhzb999s { get; set; }

    public virtual DbSet<Tmpgzhzbpgt> Tmpgzhzbpgts { get; set; }

    public virtual DbSet<Tmpscm0301> Tmpscm0301s { get; set; }

    public virtual DbSet<Tmpvladimir> Tmpvladimirs { get; set; }

    public virtual DbSet<Tmp生产日报表> Tmp生产日报表s { get; set; }

    public virtual DbSet<UpdateSetup> UpdateSetups { get; set; }

    public virtual DbSet<ViewFormat> ViewFormats { get; set; }

    public virtual DbSet<Vw生产生产码表有效数据> Vw生产生产码表有效数据s { get; set; }

    public virtual DbSet<Y1688代发明细> Y1688代发明细s { get; set; }

    public virtual DbSet<业务出货单> 业务出货单s { get; set; }

    public virtual DbSet<产品出库数> 产品出库数s { get; set; }

    public virtual DbSet<产品报价表> 产品报价表s { get; set; }

    public virtual DbSet<产品条码内外销合同单价view> 产品条码内外销合同单价views { get; set; }

    public virtual DbSet<产品条码表> 产品条码表s { get; set; }

    public virtual DbSet<产品核价表> 产品核价表s { get; set; }

    public virtual DbSet<产品核价表产品名称> 产品核价表产品名称s { get; set; }

    public virtual DbSet<产品核价表明细> 产品核价表明细s { get; set; }

    public virtual DbSet<产品核价表标准工序> 产品核价表标准工序s { get; set; }

    public virtual DbSet<产品核价表标准工序价> 产品核价表标准工序价s { get; set; }

    public virtual DbSet<产品核价表标准面料价格> 产品核价表标准面料价格s { get; set; }

    public virtual DbSet<产品类别> 产品类别s { get; set; }

    public virtual DbSet<产品类别060917> 产品类别060917s { get; set; }

    public virtual DbSet<产品类别1609212321> 产品类别1609212321s { get; set; }

    public virtual DbSet<产品类别160922> 产品类别160922s { get; set; }

    public virtual DbSet<产品类别aa> 产品类别aas { get; set; }

    public virtual DbSet<产品类别aaa> 产品类别aaas { get; set; }

    public virtual DbSet<产品类别备份> 产品类别备份s { get; set; }

    public virtual DbSet<产品编号内外销合同单价view> 产品编号内外销合同单价views { get; set; }

    public virtual DbSet<产品表> 产品表s { get; set; }

    public virtual DbSet<产品表c1800001> 产品表c1800001s { get; set; }

    public virtual DbSet<产品表view> 产品表views { get; set; }

    public virtual DbSet<产品表分类字段> 产品表分类字段s { get; set; }

    public virtual DbSet<产品表网购表> 产品表网购表s { get; set; }

    public virtual DbSet<产品表花型图片库> 产品表花型图片库s { get; set; }

    public virtual DbSet<产量统计表> 产量统计表s { get; set; }

    public virtual DbSet<仓库入出流水view> 仓库入出流水views { get; set; }

    public virtual DbSet<仓库半成品入库单> 仓库半成品入库单s { get; set; }

    public virtual DbSet<仓库半成品入库单明细> 仓库半成品入库单明细s { get; set; }

    public virtual DbSet<仓库半成品出库单> 仓库半成品出库单s { get; set; }

    public virtual DbSet<仓库半成品出库单明细> 仓库半成品出库单明细s { get; set; }

    public virtual DbSet<仓库成品入库单> 仓库成品入库单s { get; set; }

    public virtual DbSet<仓库成品入库单明细> 仓库成品入库单明细s { get; set; }

    public virtual DbSet<仓库成品入库单明细view> 仓库成品入库单明细views { get; set; }

    public virtual DbSet<仓库成品出库单> 仓库成品出库单s { get; set; }

    public virtual DbSet<仓库成品出库单明细> 仓库成品出库单明细s { get; set; }

    public virtual DbSet<仓库成品出库单明细view> 仓库成品出库单明细views { get; set; }

    public virtual DbSet<仓库成品移库明细> 仓库成品移库明细s { get; set; }

    public virtual DbSet<仓库扫码日志> 仓库扫码日志s { get; set; }

    public virtual DbSet<仓库期初余额表> 仓库期初余额表s { get; set; }

    public virtual DbSet<付款申请单> 付款申请单s { get; set; }

    public virtual DbSet<付款申请单签审view> 付款申请单签审views { get; set; }

    public virtual DbSet<付款订单明细> 付款订单明细s { get; set; }

    public virtual DbSet<付款记录> 付款记录s { get; set; }

    public virtual DbSet<价格审批表> 价格审批表s { get; set; }

    public virtual DbSet<价格审批表明细> 价格审批表明细s { get; set; }

    public virtual DbSet<价格审批表明细view> 价格审批表明细views { get; set; }

    public virtual DbSet<传真列表> 传真列表s { get; set; }

    public virtual DbSet<传真发票列表> 传真发票列表s { get; set; }

    public virtual DbSet<作废外销合同> 作废外销合同s { get; set; }

    public virtual DbSet<作废外销合同明细> 作废外销合同明细s { get; set; }

    public virtual DbSet<作废购销合同> 作废购销合同s { get; set; }

    public virtual DbSet<作废购销合同明细> 作废购销合同明细s { get; set; }

    public virtual DbSet<供应商报价表> 供应商报价表s { get; set; }

    public virtual DbSet<供应商报价表明细> 供应商报价表明细s { get; set; }

    public virtual DbSet<供应商调查表> 供应商调查表s { get; set; }

    public virtual DbSet<信用证> 信用证s { get; set; }

    public virtual DbSet<信用证使用> 信用证使用s { get; set; }

    public virtual DbSet<信用证受益人> 信用证受益人s { get; set; }

    public virtual DbSet<信用证开证行> 信用证开证行s { get; set; }

    public virtual DbSet<信用证条款> 信用证条款s { get; set; }

    public virtual DbSet<信用证条款view> 信用证条款views { get; set; }

    public virtual DbSet<信用证议付行> 信用证议付行s { get; set; }

    public virtual DbSet<信用证通知行> 信用证通知行s { get; set; }

    public virtual DbSet<信用证银行费用> 信用证银行费用s { get; set; }

    public virtual DbSet<催货日志> 催货日志s { get; set; }

    public virtual DbSet<入出库单明细view> 入出库单明细views { get; set; }

    public virtual DbSet<入库单> 入库单s { get; set; }

    public virtual DbSet<入库单明细> 入库单明细s { get; set; }

    public virtual DbSet<入库单明细id结余View> 入库单明细id结余Views { get; set; }

    public virtual DbSet<入库单明细view> 入库单明细views { get; set; }

    public virtual DbSet<公司名称> 公司名称s { get; set; }

    public virtual DbSet<其他付款申请单签审view> 其他付款申请单签审views { get; set; }

    public virtual DbSet<其他合同条款表> 其他合同条款表s { get; set; }

    public virtual DbSet<其他合同附件> 其他合同附件s { get; set; }

    public virtual DbSet<其他应付记录> 其他应付记录s { get; set; }

    public virtual DbSet<内外销合同view> 内外销合同views { get; set; }

    public virtual DbSet<内外销合同明细view> 内外销合同明细views { get; set; }

    public virtual DbSet<内销应收款期初余额表> 内销应收款期初余额表s { get; set; }

    public virtual DbSet<出库单> 出库单s { get; set; }

    public virtual DbSet<出库单20161129> 出库单20161129s { get; set; }

    public virtual DbSet<出库单明细> 出库单明细s { get; set; }

    public virtual DbSet<出库单明细20161129> 出库单明细20161129s { get; set; }

    public virtual DbSet<出库单明细view> 出库单明细views { get; set; }

    public virtual DbSet<半成品出库单明细结余view> 半成品出库单明细结余views { get; set; }

    public virtual DbSet<半成品检验报告> 半成品检验报告s { get; set; }

    public virtual DbSet<半成品检验报告明细> 半成品检验报告明细s { get; set; }

    public virtual DbSet<单据权限表> 单据权限表s { get; set; }

    public virtual DbSet<单证列表> 单证列表s { get; set; }

    public virtual DbSet<厂家价格> 厂家价格s { get; set; }

    public virtual DbSet<发柬埔寨出货单> 发柬埔寨出货单s { get; set; }

    public virtual DbSet<发票记录> 发票记录s { get; set; }

    public virtual DbSet<发票费用明细> 发票费用明细s { get; set; }

    public virtual DbSet<发票费用明细汇总view> 发票费用明细汇总views { get; set; }

    public virtual DbSet<发票费用汇总view> 发票费用汇总views { get; set; }

    public virtual DbSet<发票金额汇总view> 发票金额汇总views { get; set; }

    public virtual DbSet<发货单> 发货单s { get; set; }

    public virtual DbSet<发货单明细> 发货单明细s { get; set; }

    public virtual DbSet<发货单明细view> 发货单明细views { get; set; }

    public virtual DbSet<发货申请单> 发货申请单s { get; set; }

    public virtual DbSet<发货申请单明细> 发货申请单明细s { get; set; }

    public virtual DbSet<发货申请单明细view> 发货申请单明细views { get; set; }

    public virtual DbSet<发货计划> 发货计划s { get; set; }

    public virtual DbSet<发货计划明细> 发货计划明细s { get; set; }

    public virtual DbSet<发货计划明细view> 发货计划明细views { get; set; }

    public virtual DbSet<发运计划> 发运计划s { get; set; }

    public virtual DbSet<发运计划明细> 发运计划明细s { get; set; }

    public virtual DbSet<变更记录> 变更记录s { get; set; }

    public virtual DbSet<周生产计划> 周生产计划s { get; set; }

    public virtual DbSet<备妥货通知单> 备妥货通知单s { get; set; }

    public virtual DbSet<备妥货通知单明细> 备妥货通知单明细s { get; set; }

    public virtual DbSet<备料申请表> 备料申请表s { get; set; }

    public virtual DbSet<备料申请表明细> 备料申请表明细s { get; set; }

    public virtual DbSet<外发加工单> 外发加工单s { get; set; }

    public virtual DbSet<外发加工单明细> 外发加工单明细s { get; set; }

    public virtual DbSet<外销单证数量余额> 外销单证数量余额s { get; set; }

    public virtual DbSet<外销合同> 外销合同s { get; set; }

    public virtual DbSet<外销合同明细> 外销合同明细s { get; set; }

    public virtual DbSet<外销合同明细view> 外销合同明细views { get; set; }

    public virtual DbSet<外销采购余额> 外销采购余额s { get; set; }

    public virtual DbSet<完工单> 完工单s { get; set; }

    public virtual DbSet<完工单明细> 完工单明细s { get; set; }

    public virtual DbSet<完工工序汇总表> 完工工序汇总表s { get; set; }

    public virtual DbSet<定制订单> 定制订单s { get; set; }

    public virtual DbSet<定制订单明细> 定制订单明细s { get; set; }

    public virtual DbSet<实际发运清单> 实际发运清单s { get; set; }

    public virtual DbSet<实际发运清单明细> 实际发运清单明细s { get; set; }

    public virtual DbSet<客供出货通知单> 客供出货通知单s { get; set; }

    public virtual DbSet<客户发件箱> 客户发件箱s { get; set; }

    public virtual DbSet<客户工厂询价明细> 客户工厂询价明细s { get; set; }

    public virtual DbSet<客户工厂询报价列表> 客户工厂询报价列表s { get; set; }

    public virtual DbSet<客户开发跟踪记录表> 客户开发跟踪记录表s { get; set; }

    public virtual DbSet<客户收件箱> 客户收件箱s { get; set; }

    public virtual DbSet<客户表> 客户表s { get; set; }

    public virtual DbSet<客户表备份> 客户表备份s { get; set; }

    public virtual DbSet<客户询价单> 客户询价单s { get; set; }

    public virtual DbSet<客户询价单明细> 客户询价单明细s { get; set; }

    public virtual DbSet<客户跟踪表> 客户跟踪表s { get; set; }

    public virtual DbSet<客户邮件地址> 客户邮件地址s { get; set; }

    public virtual DbSet<属性表> 属性表s { get; set; }

    public virtual DbSet<工价主表> 工价主表s { get; set; }

    public virtual DbSet<工价主表view> 工价主表views { get; set; }

    public virtual DbSet<工价明细表> 工价明细表s { get; set; }

    public virtual DbSet<工价明细表view> 工价明细表views { get; set; }

    public virtual DbSet<工作量统计表> 工作量统计表s { get; set; }

    public virtual DbSet<工厂询价单> 工厂询价单s { get; set; }

    public virtual DbSet<工厂询价单view> 工厂询价单views { get; set; }

    public virtual DbSet<工厂询价单明细> 工厂询价单明细s { get; set; }

    public virtual DbSet<工资表主表> 工资表主表s { get; set; }

    public virtual DbSet<工资表主表2016> 工资表主表2016s { get; set; }

    public virtual DbSet<工资表主表行政> 工资表主表行政s { get; set; }

    public virtual DbSet<工资表明细> 工资表明细s { get; set; }

    public virtual DbSet<工资表明细2016> 工资表明细2016s { get; set; }

    public virtual DbSet<工资表明细行政> 工资表明细行政s { get; set; }

    public virtual DbSet<库存余额表> 库存余额表s { get; set; }

    public virtual DbSet<库存余额表160921bak> 库存余额表160921baks { get; set; }

    public virtual DbSet<库存余额表aaa> 库存余额表aaas { get; set; }

    public virtual DbSet<库存汇总表> 库存汇总表s { get; set; }

    public virtual DbSet<库存流水表view> 库存流水表views { get; set; }

    public virtual DbSet<库存结余view> 库存结余views { get; set; }

    public virtual DbSet<应付帐款期初余额表> 应付帐款期初余额表s { get; set; }

    public virtual DbSet<应付帐款期初余额表bak> 应付帐款期初余额表baks { get; set; }

    public virtual DbSet<开票原始单据明细> 开票原始单据明细s { get; set; }

    public virtual DbSet<开票记录> 开票记录s { get; set; }

    public virtual DbSet<开票通知> 开票通知s { get; set; }

    public virtual DbSet<开票通知明细> 开票通知明细s { get; set; }

    public virtual DbSet<快递单> 快递单s { get; set; }

    public virtual DbSet<成品入库单明细结余view> 成品入库单明细结余views { get; set; }

    public virtual DbSet<成品条码库位库存view> 成品条码库位库存views { get; set; }

    public virtual DbSet<打印任务> 打印任务s { get; set; }

    public virtual DbSet<打印报表列表> 打印报表列表s { get; set; }

    public virtual DbSet<打样表> 打样表s { get; set; }

    public virtual DbSet<报价单> 报价单s { get; set; }

    public virtual DbSet<报价单明细> 报价单明细s { get; set; }

    public virtual DbSet<报价单明细view> 报价单明细views { get; set; }

    public virtual DbSet<报价成本> 报价成本s { get; set; }

    public virtual DbSet<报价成本明细> 报价成本明细s { get; set; }

    public virtual DbSet<报价档案> 报价档案s { get; set; }

    public virtual DbSet<报关退税差额汇总表> 报关退税差额汇总表s { get; set; }

    public virtual DbSet<报关退税差额表> 报关退税差额表s { get; set; }

    public virtual DbSet<报表列表> 报表列表s { get; set; }

    public virtual DbSet<报销申请签审view> 报销申请签审views { get; set; }

    public virtual DbSet<拣货订单商品明细> 拣货订单商品明细s { get; set; }

    public virtual DbSet<提醒消息> 提醒消息s { get; set; }

    public virtual DbSet<提醒设置> 提醒设置s { get; set; }

    public virtual DbSet<操作日志> 操作日志s { get; set; }

    public virtual DbSet<收付款记录view> 收付款记录views { get; set; }

    public virtual DbSet<收款订单明细> 收款订单明细s { get; set; }

    public virtual DbSet<收款记录> 收款记录s { get; set; }

    public virtual DbSet<明细数据一> 明细数据一s { get; set; }

    public virtual DbSet<明细数据一view> 明细数据一views { get; set; }

    public virtual DbSet<明细数据三> 明细数据三s { get; set; }

    public virtual DbSet<明细数据二> 明细数据二s { get; set; }

    public virtual DbSet<明细数据二view> 明细数据二views { get; set; }

    public virtual DbSet<明细数据五> 明细数据五s { get; set; }

    public virtual DbSet<明细数据四> 明细数据四s { get; set; }

    public virtual DbSet<查询条件自定义> 查询条件自定义s { get; set; }

    public virtual DbSet<柬埔寨面料计划> 柬埔寨面料计划s { get; set; }

    public virtual DbSet<柬埔寨面料计划导入日志> 柬埔寨面料计划导入日志s { get; set; }

    public virtual DbSet<柬埔寨面料顺序view> 柬埔寨面料顺序views { get; set; }

    public virtual DbSet<柬埔寨面料颜色idview> 柬埔寨面料颜色idviews { get; set; }

    public virtual DbSet<样品开发单> 样品开发单s { get; set; }

    public virtual DbSet<样品开发单view> 样品开发单views { get; set; }

    public virtual DbSet<样品开发单明细> 样品开发单明细s { get; set; }

    public virtual DbSet<样品明细> 样品明细s { get; set; }

    public virtual DbSet<样品明细b> 样品明细bs { get; set; }

    public virtual DbSet<样品表> 样品表s { get; set; }

    public virtual DbSet<样品表b> 样品表bs { get; set; }

    public virtual DbSet<核价单字段> 核价单字段s { get; set; }

    public virtual DbSet<核价单字段bak> 核价单字段baks { get; set; }

    public virtual DbSet<核价单明细> 核价单明细s { get; set; }

    public virtual DbSet<核销单> 核销单s { get; set; }

    public virtual DbSet<模具合同> 模具合同s { get; set; }

    public virtual DbSet<水星家纺代发明细> 水星家纺代发明细s { get; set; }

    public virtual DbSet<洽谈记录> 洽谈记录s { get; set; }

    public virtual DbSet<洽谈记录明细> 洽谈记录明细s { get; set; }

    public virtual DbSet<流转码初始库存> 流转码初始库存s { get; set; }

    public virtual DbSet<物料编码库> 物料编码库s { get; set; }

    public virtual DbSet<现金账主表> 现金账主表s { get; set; }

    public virtual DbSet<现金账余额表> 现金账余额表s { get; set; }

    public virtual DbSet<现金账明细> 现金账明细s { get; set; }

    public virtual DbSet<生产人员工资> 生产人员工资s { get; set; }

    public virtual DbSet<生产传递单> 生产传递单s { get; set; }

    public virtual DbSet<生产传递单Del2465> 生产传递单Del2465s { get; set; }

    public virtual DbSet<生产传递单view> 生产传递单views { get; set; }

    public virtual DbSet<生产传递单列标题表> 生产传递单列标题表s { get; set; }

    public virtual DbSet<生产传递单定额单> 生产传递单定额单s { get; set; }

    public virtual DbSet<生产传递单工价方案> 生产传递单工价方案s { get; set; }

    public virtual DbSet<生产传递单明细> 生产传递单明细s { get; set; }

    public virtual DbSet<生产传递单明细Del2465> 生产传递单明细Del2465s { get; set; }

    public virtual DbSet<生产传递单明细okView> 生产传递单明细okViews { get; set; }

    public virtual DbSet<生产传递单明细view> 生产传递单明细views { get; set; }

    public virtual DbSet<生产传递单明细数量view> 生产传递单明细数量views { get; set; }

    public virtual DbSet<生产传递单明细条码数view> 生产传递单明细条码数views { get; set; }

    public virtual DbSet<生产传递单明细生产> 生产传递单明细生产s { get; set; }

    public virtual DbSet<生产传递单明细生产20240905> 生产传递单明细生产20240905s { get; set; }

    public virtual DbSet<生产传递单明细生产平车拼片> 生产传递单明细生产平车拼片s { get; set; }

    public virtual DbSet<生产传递单明细辅料> 生产传递单明细辅料s { get; set; }

    public virtual DbSet<生产传递单装箱单> 生产传递单装箱单s { get; set; }

    public virtual DbSet<生产传递单装箱单明细view> 生产传递单装箱单明细views { get; set; }

    public virtual DbSet<生产入库扫码> 生产入库扫码s { get; set; }

    public virtual DbSet<生产包包周计划> 生产包包周计划s { get; set; }

    public virtual DbSet<生产包装数> 生产包装数s { get; set; }

    public virtual DbSet<生产包装数view> 生产包装数views { get; set; }

    public virtual DbSet<生产包装汇总数view> 生产包装汇总数views { get; set; }

    public virtual DbSet<生产扫码已处理> 生产扫码已处理s { get; set; }

    public virtual DbSet<生产扫码待处理> 生产扫码待处理s { get; set; }

    public virtual DbSet<生产扫码日志> 生产扫码日志s { get; set; }

    public virtual DbSet<生产扫码枪地址池> 生产扫码枪地址池s { get; set; }

    public virtual DbSet<生产报工产品> 生产报工产品s { get; set; }

    public virtual DbSet<生产报工产品产量> 生产报工产品产量s { get; set; }

    public virtual DbSet<生产报工产量> 生产报工产量s { get; set; }

    public virtual DbSet<生产报工产量汇总view> 生产报工产量汇总views { get; set; }

    public virtual DbSet<生产报工单> 生产报工单s { get; set; }

    public virtual DbSet<生产报工工价> 生产报工工价s { get; set; }

    public virtual DbSet<生产数量变更通知单view> 生产数量变更通知单views { get; set; }

    public virtual DbSet<生产检验数> 生产检验数s { get; set; }

    public virtual DbSet<生产检验数view> 生产检验数views { get; set; }

    public virtual DbSet<生产检验汇总数view> 生产检验汇总数views { get; set; }

    public virtual DbSet<生产流转码> 生产流转码s { get; set; }

    public virtual DbSet<生产生产任务> 生产生产任务s { get; set; }

    public virtual DbSet<生产生产任务view> 生产生产任务views { get; set; }

    public virtual DbSet<生产生产数量变更通知单> 生产生产数量变更通知单s { get; set; }

    public virtual DbSet<生产生产明细管理view> 生产生产明细管理views { get; set; }

    public virtual DbSet<生产生产码表> 生产生产码表s { get; set; }

    public virtual DbSet<生产生产码表view> 生产生产码表views { get; set; }

    public virtual DbSet<生产箱贴格式1> 生产箱贴格式1s { get; set; }

    public virtual DbSet<生产箱贴格式2> 生产箱贴格式2s { get; set; }

    public virtual DbSet<生产绣片数> 生产绣片数s { get; set; }

    public virtual DbSet<生产绣片数view> 生产绣片数views { get; set; }

    public virtual DbSet<生产绣片每日数view> 生产绣片每日数views { get; set; }

    public virtual DbSet<生产绣片汇总数view> 生产绣片汇总数views { get; set; }

    public virtual DbSet<生产缝纫数> 生产缝纫数s { get; set; }

    public virtual DbSet<生产缝纫数view> 生产缝纫数views { get; set; }

    public virtual DbSet<生产缝纫汇总数view> 生产缝纫汇总数views { get; set; }

    public virtual DbSet<生产裁剪数> 生产裁剪数s { get; set; }

    public virtual DbSet<生产裁剪数view> 生产裁剪数views { get; set; }

    public virtual DbSet<生产裁剪汇总数view> 生产裁剪汇总数views { get; set; }

    public virtual DbSet<生产跟踪单> 生产跟踪单s { get; set; }

    public virtual DbSet<生产防尘袋数> 生产防尘袋数s { get; set; }

    public virtual DbSet<生产防尘袋数view> 生产防尘袋数views { get; set; }

    public virtual DbSet<生产防尘袋汇总数view> 生产防尘袋汇总数views { get; set; }

    public virtual DbSet<生产阿米巴算料表> 生产阿米巴算料表s { get; set; }

    public virtual DbSet<生产阿米巴算料表view> 生产阿米巴算料表views { get; set; }

    public virtual DbSet<用户数据权限表> 用户数据权限表s { get; set; }

    public virtual DbSet<用户查看对象表> 用户查看对象表s { get; set; }

    public virtual DbSet<用户表> 用户表s { get; set; }

    public virtual DbSet<电商成品库存表> 电商成品库存表s { get; set; }

    public virtual DbSet<电放申请表> 电放申请表s { get; set; }

    public virtual DbSet<窗体类别表> 窗体类别表s { get; set; }

    public virtual DbSet<窗帘大货贴纸> 窗帘大货贴纸s { get; set; }

    public virtual DbSet<签审任务列表> 签审任务列表s { get; set; }

    public virtual DbSet<签审规则表> 签审规则表s { get; set; }

    public virtual DbSet<结汇记录> 结汇记录s { get; set; }

    public virtual DbSet<统计资料> 统计资料s { get; set; }

    public virtual DbSet<绣花价格表> 绣花价格表s { get; set; }

    public virtual DbSet<网络代发订单> 网络代发订单s { get; set; }

    public virtual DbSet<自定义数据> 自定义数据s { get; set; }

    public virtual DbSet<航线价格表> 航线价格表s { get; set; }

    public virtual DbSet<节假日> 节假日s { get; set; }

    public virtual DbSet<节假日Bak> 节假日Baks { get; set; }

    public virtual DbSet<衔接生产计划> 衔接生产计划s { get; set; }

    public virtual DbSet<衔接计划书> 衔接计划书s { get; set; }

    public virtual DbSet<衔接辅料计划> 衔接辅料计划s { get; set; }

    public virtual DbSet<补单申请表> 补单申请表s { get; set; }

    public virtual DbSet<表结构> 表结构s { get; set; }

    public virtual DbSet<裁剪开料单> 裁剪开料单s { get; set; }

    public virtual DbSet<裁剪开料单明细> 裁剪开料单明细s { get; set; }

    public virtual DbSet<裁剪开料单明细view> 裁剪开料单明细views { get; set; }

    public virtual DbSet<装运记录> 装运记录s { get; set; }

    public virtual DbSet<订单号表> 订单号表s { get; set; }

    public virtual DbSet<订单号表20200618> 订单号表20200618s { get; set; }

    public virtual DbSet<订单号表20240809> 订单号表20240809s { get; set; }

    public virtual DbSet<订单号表view> 订单号表views { get; set; }

    public virtual DbSet<订单号表已生产view> 订单号表已生产views { get; set; }

    public virtual DbSet<订单总成本汇总view> 订单总成本汇总views { get; set; }

    public virtual DbSet<订单执行情况> 订单执行情况s { get; set; }

    public virtual DbSet<订单执行情况已完毕> 订单执行情况已完毕s { get; set; }

    public virtual DbSet<订单评审表> 订单评审表s { get; set; }

    public virtual DbSet<订单车间数据统计表> 订单车间数据统计表s { get; set; }

    public virtual DbSet<询盘记录表> 询盘记录表s { get; set; }

    public virtual DbSet<货代公司> 货代公司s { get; set; }

    public virtual DbSet<货运港口信息> 货运港口信息s { get; set; }

    public virtual DbSet<购销合同> 购销合同s { get; set; }

    public virtual DbSet<购销合同明细> 购销合同明细s { get; set; }

    public virtual DbSet<购销合同监视> 购销合同监视s { get; set; }

    public virtual DbSet<购销合同附件> 购销合同附件s { get; set; }

    public virtual DbSet<贸易采购报价单> 贸易采购报价单s { get; set; }

    public virtual DbSet<贸易采购报价单view> 贸易采购报价单views { get; set; }

    public virtual DbSet<贸易采购报价单明细> 贸易采购报价单明细s { get; set; }

    public virtual DbSet<费用项目> 费用项目s { get; set; }

    public virtual DbSet<辅料计划主表> 辅料计划主表s { get; set; }

    public virtual DbSet<辅料计划主表view> 辅料计划主表views { get; set; }

    public virtual DbSet<辅料计划基准交期view> 辅料计划基准交期views { get; set; }

    public virtual DbSet<辅料计划明细> 辅料计划明细s { get; set; }

    public virtual DbSet<辅料计划明细view> 辅料计划明细views { get; set; }

    public virtual DbSet<辅料采购> 辅料采购s { get; set; }

    public virtual DbSet<辅料采购明细> 辅料采购明细s { get; set; }

    public virtual DbSet<进仓通知> 进仓通知s { get; set; }

    public virtual DbSet<进仓通知明细> 进仓通知明细s { get; set; }

    public virtual DbSet<退换货单> 退换货单s { get; set; }

    public virtual DbSet<退换货单明细> 退换货单明细s { get; set; }

    public virtual DbSet<退税确认表> 退税确认表s { get; set; }

    public virtual DbSet<退税表> 退税表s { get; set; }

    public virtual DbSet<退税表view> 退税表views { get; set; }

    public virtual DbSet<邮件内容表> 邮件内容表s { get; set; }

    public virtual DbSet<邮件发件箱> 邮件发件箱s { get; set; }

    public virtual DbSet<邮件地址管理> 邮件地址管理s { get; set; }

    public virtual DbSet<邮件垃圾箱> 邮件垃圾箱s { get; set; }

    public virtual DbSet<邮件收件箱> 邮件收件箱s { get; set; }

    public virtual DbSet<部门表> 部门表s { get; set; }

    public virtual DbSet<采购加工合同> 采购加工合同s { get; set; }

    public virtual DbSet<采购加工合同view> 采购加工合同views { get; set; }

    public virtual DbSet<采购加工合同明细> 采购加工合同明细s { get; set; }

    public virtual DbSet<采购加工合同明细view> 采购加工合同明细views { get; set; }

    public virtual DbSet<采购加工合同明细汇总view> 采购加工合同明细汇总views { get; set; }

    public virtual DbSet<采购加工合同辅料明细> 采购加工合同辅料明细s { get; set; }

    public virtual DbSet<采购申请表> 采购申请表s { get; set; }

    public virtual DbSet<采购申请表明细> 采购申请表明细s { get; set; }

    public virtual DbSet<银行账主表> 银行账主表s { get; set; }

    public virtual DbSet<银行账余额表> 银行账余额表s { get; set; }

    public virtual DbSet<银行账明细> 银行账明细s { get; set; }

    public virtual DbSet<销售单> 销售单s { get; set; }

    public virtual DbSet<销售单明细> 销售单明细s { get; set; }

    public virtual DbSet<销售合同> 销售合同s { get; set; }

    public virtual DbSet<销售合同1229> 销售合同1229s { get; set; }

    public virtual DbSet<销售合同明细> 销售合同明细s { get; set; }

    public virtual DbSet<销售合同明细view> 销售合同明细views { get; set; }

    public virtual DbSet<销售合同明细汇总view> 销售合同明细汇总views { get; set; }

    public virtual DbSet<长沙浴帘贴纸> 长沙浴帘贴纸s { get; set; }

    public virtual DbSet<面料产品库> 面料产品库s { get; set; }

    public virtual DbSet<面料出入库报表> 面料出入库报表s { get; set; }

    public virtual DbSet<面料加工单> 面料加工单s { get; set; }

    public virtual DbSet<面料加工单明细> 面料加工单明细s { get; set; }

    public virtual DbSet<面料计划> 面料计划s { get; set; }

    public virtual DbSet<面料计划view> 面料计划views { get; set; }

    public virtual DbSet<面料计划明细> 面料计划明细s { get; set; }

    public virtual DbSet<面料订购合同> 面料订购合同s { get; set; }

    public virtual DbSet<面料订购合同明细> 面料订购合同明细s { get; set; }

    public virtual DbSet<面料进度表> 面料进度表s { get; set; }

    public virtual DbSet<面辅料成本表> 面辅料成本表s { get; set; }

    public virtual DbSet<预录单登记表> 预录单登记表s { get; set; }

    public virtual DbSet<预算单> 预算单s { get; set; }

    public virtual DbSet<预算单明细> 预算单明细s { get; set; }

    public virtual DbSet<预算默认项目> 预算默认项目s { get; set; }

    public virtual DbSet<领款报销> 领款报销s { get; set; }

    public virtual DbSet<领款报销明细> 领款报销明细s { get; set; }

    public virtual DbSet<领款报销附件> 领款报销附件s { get; set; }

    public virtual DbSet<验货报告> 验货报告s { get; set; }

    public virtual DbSet<验货报告view> 验货报告views { get; set; }

    public virtual DbSet<验货明细> 验货明细s { get; set; }

    public virtual DbSet<验货申请单签审view> 验货申请单签审views { get; set; }

    public virtual DbSet<验货附件> 验货附件s { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<AgvLog>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.任务id)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("任务ID");
            entity.Property(e => e.托盘号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.接口名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.接口地址)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.终点库位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.调用主机)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.调用人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.起点库位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.输入参数)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.输出参数).HasColumnType("text");
        });

        modelBuilder.Entity<AgvTask>(entity =>
        {
            entity.HasKey(e => e.TaskId);

            entity.ToTable("AgvTask");

            entity.Property(e => e.TaskId)
                .HasMaxLength(11)
                .IsUnicode(false)
                .HasComment("任务编号")
                .HasColumnName("taskId");
            entity.Property(e => e.BarCode)
                .HasMaxLength(15)
                .IsUnicode(false)
                .HasComment("容器编号")
                .HasColumnName("barCode");
            entity.Property(e => e.ContainerType)
                .HasComment("容器类型")
                .HasColumnName("containerType");
            entity.Property(e => e.District)
                .HasMaxLength(15)
                .IsUnicode(false)
                .HasComment("任务库区")
                .HasColumnName("district");
            entity.Property(e => e.EndNode)
                .HasMaxLength(15)
                .IsUnicode(false)
                .HasComment("终点点位")
                .HasColumnName("endNode");
            entity.Property(e => e.ErrCode)
                .HasMaxLength(150)
                .IsUnicode(false)
                .HasColumnName("errCode");
            entity.Property(e => e.ErrType).HasColumnName("errType");
            entity.Property(e => e.ExecTime)
                .HasComment("执行时间")
                .HasColumnType("datetime")
                .HasColumnName("execTime");
            entity.Property(e => e.FromArea)
                .HasComment("起点区域")
                .HasColumnName("fromArea");
            entity.Property(e => e.GroupId)
                .HasMaxLength(15)
                .IsUnicode(false)
                .HasComment("多任务组号")
                .HasColumnName("groupId");
            entity.Property(e => e.Height).HasColumnName("height");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.IsOk)
                .HasComment("定时是否已执行")
                .HasColumnName("isOK");
            entity.Property(e => e.IsTimed)
                .HasComment("是否是定时任务")
                .HasColumnName("isTimed");
            entity.Property(e => e.Layer)
                .HasComment("指定层数")
                .HasColumnName("layer");
            entity.Property(e => e.MsgTime)
                .HasComment("请求时间戳")
                .HasColumnType("datetime")
                .HasColumnName("msgTime");
            entity.Property(e => e.PlanTime)
                .HasComment("计划执行时间 ")
                .HasColumnType("datetime");
            entity.Property(e => e.PriorityCode)
                .HasComment("优先级")
                .HasColumnName("priorityCode");
            entity.Property(e => e.RackNo)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("rackNo");
            entity.Property(e => e.ReportTime).HasColumnName("reportTime");
            entity.Property(e => e.ReturnInfo)
                .HasMaxLength(255)
                .IsUnicode(false)
                .HasComment("异常结果描述")
                .HasColumnName("returnInfo");
            entity.Property(e => e.ReturnStatus)
                .HasComment("请求结果")
                .HasColumnName("returnStatus");
            entity.Property(e => e.RsvText).HasColumnType("text");
            entity.Property(e => e.Rsvcode).HasComment("返回码");
            entity.Property(e => e.RsvgroupId)
                .HasMaxLength(15)
                .IsUnicode(false)
                .HasComment("返回的多任务组号");
            entity.Property(e => e.RsvreportTime)
                .HasComment("返回时间戳")
                .HasColumnType("datetime");
            entity.Property(e => e.Rsvsuccess).HasComment("请求响应结果");
            entity.Property(e => e.RsvtaskId)
                .HasMaxLength(11)
                .IsUnicode(false)
                .HasComment("返回的任务编号");
            entity.Property(e => e.SiteCode)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("siteCode");
            entity.Property(e => e.StartNode)
                .HasMaxLength(15)
                .IsUnicode(false)
                .HasComment("起点点位")
                .HasColumnName("startNode");
            entity.Property(e => e.StatusHis)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.TaskStatus).HasColumnName("taskStatus");
            entity.Property(e => e.TaskType)
                .HasComment("任务类型")
                .HasColumnName("taskType");
            entity.Property(e => e.ToArea)
                .HasComment("终点区域")
                .HasColumnName("toArea");
            entity.Property(e => e.Vid).HasColumnName("vid");
        });

        modelBuilder.Entity<AgvUser>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Pswd)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.UserName)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<AmzShip>(entity =>
        {
            entity.HasKey(e => e.Shipuuid).HasName("PK_Shipuuid");

            entity.ToTable("AmzShip");

            entity.HasIndex(e => e.发货批次, "IX_AmzShipPC");

            entity.HasIndex(e => e.Fnsku, "IX_ShipFNSKU");

            entity.HasIndex(e => e.Sku, "IX_ShipSKU");

            entity.Property(e => e.Shipuuid)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Fnsku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FNSKU");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Sheet名称)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SHEET名称");
            entity.Property(e => e.Sku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.出货日期).HasColumnType("datetime");
            entity.Property(e => e.出货详情).IsUnicode(false);
            entity.Property(e => e.发货人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发货批次)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.品名)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建时间).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新时间).HasColumnType("datetime");
        });

        modelBuilder.Entity<AmzShipMx>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => e.Shipuuid, "IX_MxShipuuid");

            entity.HasIndex(e => e.订单号, "IX_ShipMxDDH");

            entity.HasIndex(e => new { e.订单号, e.Fnsku }, "IX_ShipMxDNSKU");

            entity.Property(e => e.Fnsku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FNSKU");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Shipuuid)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建时间).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<AmzShipMxView>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("AmzShipMxView");

            entity.Property(e => e.Fnsku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FNSKU");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Shipuuid)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.出货日期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<AmzSku>(entity =>
        {
            entity.HasKey(e => e.Fnsku);

            entity.ToTable("AmzSKU");

            entity.HasIndex(e => e.Sku, "IX_SKU");

            entity.Property(e => e.Fnsku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FNSKU");
            entity.Property(e => e.Asin)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("ASIN");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Sheet名称)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SHEET名称");
            entity.Property(e => e.Sku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.不含税单价).HasColumnType("money");
            entity.Property(e => e.产品中文名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大扣颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拼接颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建时间).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新时间).HasColumnType("datetime");
            entity.Property(e => e.面部颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<AmzorderView>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("AMZOrderView");

            entity.Property(e => e.Fnsku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FNSKU");
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(255)
                .IsUnicode(false);
        });

        modelBuilder.Entity<AmzorderView2>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("AMZOrderView2");

            entity.Property(e => e.Fnsku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FNSKU");
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(255)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Amz亚马逊核对表>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.Fnsku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FNSKU");
            entity.Property(e => e.Sku)
                .HasMaxLength(255)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.业务员)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.品名)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.品名1)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.客户)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.日期)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.盘库时间).HasColumnType("datetime");
            entity.Property(e => e.箱数)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.规格)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.订单)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(255)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Amz合同调差>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.Amz条数).HasColumnName("AMZ条数");
            entity.Property(e => e.Fnsku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FNSKU");
            entity.Property(e => e.订单号)
                .HasMaxLength(255)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Amz订单>(entity =>
        {
            entity.ToTable("Amz订单");
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Sku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单位)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.条形码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.装箱明细)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<A工厂加工费>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.中文名称).HasMaxLength(255);
            entity.Property(e => e.产品名称).HasMaxLength(255);
            entity.Property(e => e.产品条码).HasMaxLength(255);
            entity.Property(e => e.产品款式).HasMaxLength(255);
            entity.Property(e => e.产品类别).HasMaxLength(255);
            entity.Property(e => e.产品编号).HasMaxLength(255);
            entity.Property(e => e.产品规格).HasMaxLength(255);
            entity.Property(e => e.克重).HasMaxLength(255);
            entity.Property(e => e.客户产品编号).HasMaxLength(255);
            entity.Property(e => e.客户简称).HasMaxLength(255);
            entity.Property(e => e.工厂加工费).HasColumnType("money");
            entity.Property(e => e.数量单位).HasMaxLength(255);
            entity.Property(e => e.类别).HasMaxLength(255);
            entity.Property(e => e.花型名称).HasMaxLength(255);
            entity.Property(e => e.花型编号).HasMaxLength(255);
            entity.Property(e => e.装箱数量).HasMaxLength(255);
            entity.Property(e => e.门幅).HasMaxLength(255);
            entity.Property(e => e.颜色).HasMaxLength(255);
        });

        modelBuilder.Entity<Bomdelid>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Aa).HasColumnName("AA");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Mtuuid)
                .HasMaxLength(255)
                .HasColumnName("MTuuid");
            entity.Property(e => e.Sku)
                .HasMaxLength(255)
                .HasColumnName("SKU");
        });

        modelBuilder.Entity<Bom清单>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => new { e.Sku, e.Mtuuid }, "IX_SKUMTuuid").IsUnique();

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Md5)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("MD5");
            entity.Property(e => e.Mtuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("MTuuid");
            entity.Property(e => e.Sku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.供应商)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单耗).HasColumnType("numeric(18, 5)");
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.物料单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.物料名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.物料类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.物料编码)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.辅料大类)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Bom清单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("BOM清单View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Mtuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("MTuuid");
            entity.Property(e => e.Sku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.供应商)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单耗).HasColumnType("numeric(18, 5)");
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.物料单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.物料名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.物料类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.物料编码)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.面料名称)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Bom表toDel>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.Sku)
                .HasMaxLength(255)
                .HasColumnName("SKU");
            entity.Property(e => e.产品款式).HasMaxLength(255);
            entity.Property(e => e.克重).HasMaxLength(255);
            entity.Property(e => e.处理).HasMaxLength(255);
            entity.Property(e => e.工序).HasMaxLength(255);
            entity.Property(e => e.物料单位).HasMaxLength(255);
            entity.Property(e => e.物料名称).HasMaxLength(255);
            entity.Property(e => e.物料编码).HasMaxLength(255);
            entity.Property(e => e.花型确认).HasMaxLength(255);
            entity.Property(e => e.花型编号).HasMaxLength(255);
            entity.Property(e => e.门幅).HasMaxLength(255);
            entity.Property(e => e.面料名称).HasMaxLength(255);
            entity.Property(e => e.颜色).HasMaxLength(255);
        });

        modelBuilder.Entity<CFactory>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.国别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户传真)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(128)
                .IsUnicode(false);
            entity.Property(e => e.客户地址)
                .HasMaxLength(128)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(16)
                .IsUnicode(false);
            entity.Property(e => e.客户邮编)
                .HasMaxLength(6)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.开户银行)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.电子邮件)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.银行帐号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<DeleteAudit生产>(entity =>
        {
            entity.HasKey(e => e.AuditId).HasName("PK__DeleteAu__A17F23B81D231EB4");

            entity.ToTable("DeleteAudit_生产");

            entity.Property(e => e.AuditId).HasColumnName("AuditID");
            entity.Property(e => e.ClientIp)
                .HasMaxLength(50)
                .HasColumnName("ClientIP");
            entity.Property(e => e.DeletedRecordId)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("DeletedRecordID");
            entity.Property(e => e.HostName).HasMaxLength(128);
            entity.Property(e => e.LoginName).HasMaxLength(128);
            entity.Property(e => e.OriginalData).HasColumnType("xml");
            entity.Property(e => e.ProgramName).HasMaxLength(128);
            entity.Property(e => e.TableName).HasMaxLength(100);
            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产日期).HasColumnType("datetime");
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F0字典格式>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.字典名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.字段名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.所属band).HasColumnName("所属BAND");
        });

        modelBuilder.Entity<FAgv库位表>(entity =>
        {
            entity.HasKey(e => e.库位码);

            entity.ToTable("F_AGV库位表");

            entity.Property(e => e.库位码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.列)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.层)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.库位名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.库区)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.库区名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.托盘号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.排)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.禁用)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.进叉方向)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Ff库位条形码bak>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.库位名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.库位条码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F产品名称>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.统计品名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F产品标准字段>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.字段名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.项号)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F产品款式>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Sku同步).HasColumnName("SKU同步");
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品款式柬文).HasMaxLength(100);
            entity.Property(e => e.产品款式英文)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拼音码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F产品类别中英文对照>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.类别中文名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类别英文名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F产品类型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F产品规格>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.规格大类)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F产地>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产地)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F仓库列表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.仓库名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.仓库地址)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.仓库电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.英文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F付款方式表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.付款方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("现金/银行");
            entity.Property(e => e.编码)
                .HasMaxLength(6)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F价格条款表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.价格条款)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(6)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F传递单格式类型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.显示字段)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.格式类型)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F克重>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F其他合同>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.创建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同标题)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.合同模板).HasColumnType("image");
            entity.Property(e => e.合同类型)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(4)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F出勤天数>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.基本工资).HasComment("默认2280");
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.岗位级别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.年月)
                .HasMaxLength(6)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F出货状态>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.出货状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F包装方式表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.包装种类)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.英文名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.英文复数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.英文简称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F单据删除关联表>(entity =>
        {
            entity.HasKey(e => e.窗体类名);

            entity.ToTable("F_单据删除关联表");

            entity.Property(e => e.窗体类名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.关联删除表名)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.窗体标题)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F单据审批人>(entity =>
        {
            entity.HasKey(e => e.单据主表名);

            entity.ToTable("F_单据审批人");

            entity.Property(e => e.单据主表名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.第一审批人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.第二审批人)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F可选备注内容>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注内容)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.备注内容英文)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F员工码表>(entity =>
        {
            entity.HasKey(e => e.员工码);

            entity.ToTable("F_员工码表");

            entity.Property(e => e.员工码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主管)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.员工姓名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.所属部门)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.手机号)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.检验人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.车间)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F国家列表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => e.简称, "IX_F_国家列表");

            entity.HasIndex(e => e.英文名称, "IX_F_国家列表_1");

            entity.HasIndex(e => e.中文名称, "IX_F_国家列表_2");

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.简称)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.英文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F国家列表2>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文).HasMaxLength(255);
            entity.Property(e => e.简称).HasMaxLength(255);
            entity.Property(e => e.英文).HasMaxLength(255);
        });

        modelBuilder.Entity<F地区国别>(entity =>
        {
            entity.HasKey(e => e.英文名).HasName("PK_F_DQGBB");

            entity.ToTable("F_地区国别");

            entity.Property(e => e.英文名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.其他)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F处理>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.处理)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F外币汇率表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.全称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.海关编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.符号)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.简写)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.英文名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F客户来源>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.客户来源)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F客户等级>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.客户等级)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F客户类型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.客户类型)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.默认使用人员)
                .HasMaxLength(500)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F小组>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.柬语小组).HasMaxLength(80);
            entity.Property(e => e.编码)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F工资部门分配表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.姓名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.部门范围)
                .HasMaxLength(500)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F库位条形码>(entity =>
        {
            entity.HasKey(e => e.库位条码);

            entity.ToTable("F_库位条形码");

            entity.Property(e => e.库位条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.库位名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F应付帐款余额调整表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.调整金额).HasColumnType("money");
        });

        modelBuilder.Entity<F应收帐款余额调整表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.调整金额).HasColumnType("money");
        });

        modelBuilder.Entity<F开户银行>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.账户抬头)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.账户类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.银行名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.银行地址)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.银行简称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.银行账号)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F快递公司>(entity =>
        {
            entity.HasKey(e => e.快递简称);

            entity.ToTable("F_快递公司");

            entity.Property(e => e.快递简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.快递业务员)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.快递传真)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.快递公司)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.快递电话)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.移动电话)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.结算日期)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F成品工序>(entity =>
        {
            entity.HasKey(e => e.工序编号);

            entity.ToTable("F_成品工序");

            entity.Property(e => e.工序编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.工序名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.默认人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.默认部门)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F扫码枪类型>(entity =>
        {
            entity.HasKey(e => e.扫码枪id);

            entity.ToTable("F_扫码枪类型");

            entity.HasIndex(e => e.扫码枪id, "IX_扫码枪ID");

            entity.Property(e => e.扫码枪id)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("扫码枪ID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Qrcode)
                .HasMaxLength(200)
                .IsUnicode(false)
                .HasColumnName("QRCode");
            entity.Property(e => e.员工姓名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.员工码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.所属部门)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.更新时间).HasColumnType("datetime");
            entity.Property(e => e.添加日期).HasColumnType("datetime");
            entity.Property(e => e.编码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.车间)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F支付方式表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.支付方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("现金/银行");
            entity.Property(e => e.编码)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.英文支付方式)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F收付款抬头>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.账户名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.账户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F收款类型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.收款类型)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F收汇方式表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.收汇方式)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.英文)
                .HasMaxLength(500)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F数量单位>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.英文全称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.英文简称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F柬埔寨员工入职表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.EnglishName)
                .HasMaxLength(255)
                .IsUnicode(false)
                .HasColumnName("English_Name");
            entity.Property(e => e.Gender)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.IdNo)
                .HasMaxLength(255)
                .IsUnicode(false)
                .HasColumnName("ID_No");
            entity.Property(e => e.JoinDate)
                .HasMaxLength(255)
                .IsUnicode(false)
                .HasColumnName("Join_date");
            entity.Property(e => e.Name)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.Other)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.Position)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.Salary).HasColumnType("money");
        });

        modelBuilder.Entity<F柬埔寨面料>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.初始数).HasColumnType("money");
            entity.Property(e => e.库存数).HasColumnType("money");
            entity.Property(e => e.累计入库数).HasColumnType("money");
            entity.Property(e => e.累计出库数).HasColumnType("money");
            entity.Property(e => e.计划合计数).HasColumnType("money");
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F柬埔寨面料出库>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("F_柬埔寨面料出库");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.出库人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.出库数量).HasColumnType("money");
            entity.Property(e => e.出库日期).HasColumnType("datetime");
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F样品货物类型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.样品货物类型)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F款项类别付款>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.款项类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F款项类别收款>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.款项类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F款项项目>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.款项项目)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F海关编码>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.商品名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.商品类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.海关编码)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.监管条件)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.经贸委编码)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.计量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F消息状态>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.状态)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F生产单位>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.生产单位)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.生产单位英文)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F生产工序st>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品类别)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产st).HasColumnName("生产ST");
            entity.Property(e => e.编码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F生产报表列表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.存储过程)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.报表名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.报表描述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F生产部门>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门工序)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.部门编码)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F生产部门员工>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.员工姓名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.年月)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F电商订单类型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.电商订单类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F目的港口>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.港口)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.英文国别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.运输方式)
                .HasMaxLength(40)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F省份城市>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.城市id).HasColumnName("城市ID");
            entity.Property(e => e.城市邮编)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.所属id).HasColumnName("所属ID");
            entity.Property(e => e.拼音名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.简码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F类别表>(entity =>
        {
            entity.HasKey(e => e.类别名称);

            entity.ToTable("F_类别表");

            entity.Property(e => e.类别名称)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.编码)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F经营类别>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.经营类别)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F花型印花方式>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.印花方式)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F花型图片类型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.图片类型)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F花型确认>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型确认)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F花型类型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型类型)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F花型经纬向>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.经纬向)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F裁剪尺寸用料表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.割边宽度)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.用料备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.花型名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.裁剪尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F订单来源>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.编码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单来源)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F货柜柜型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.柜型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F贷代公司>(entity =>
        {
            entity.HasKey(e => e.编码);

            entity.ToTable("F_贷代公司");

            entity.Property(e => e.编码)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Email)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasColumnName("EMail");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.付款条件)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.代理级别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.企业类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.传真)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.修改日期).HasColumnType("datetime");
            entity.Property(e => e.全球公司或代理情况).HasColumnType("text");
            entity.Property(e => e.公司主要优势).HasColumnType("text");
            entity.Property(e => e.公司员工人数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.地址).HasColumnType("text");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.录入日期).HasColumnType("datetime");
            entity.Property(e => e.成立日期).HasColumnType("datetime");
            entity.Property(e => e.注册资本)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.电话)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.经营范围)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.联系人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.营业期限始).HasColumnType("datetime");
            entity.Property(e => e.营业期限止).HasColumnType("datetime");
            entity.Property(e => e.货代名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.退核销单天数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.邮编)
                .HasMaxLength(6)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F贸易方式表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.编码)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.贸易方式)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F费用项目>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.费用名称)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F起运港口>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.港口)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.运输方式)
                .HasMaxLength(40)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F车间员工表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主管)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.员工姓名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.工厂)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.所属部门)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.手机号)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.检验人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.状态)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("正常，在职、待业、在岗、离职、退休");
            entity.Property(e => e.编码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.车间)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F车间工序>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.工序编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.所属部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拼音码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单阶段)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产st).HasColumnName("生产ST");
            entity.Property(e => e.编码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F辅料大类>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.辅料大类)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F辅料项目>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.辅料字段)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.辅料项目)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F运费支付方式表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.英文方式)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.运费方式)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F运输方式表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.英文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.运输方式)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F送货地点>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.送货地点)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.送货地点英文)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F采购加工合同类型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.合同大类)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.合同条款).HasColumnType("text");
            entity.Property(e => e.合同类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数据来源)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.采购明细编辑字段)
                .HasMaxLength(500)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F销售合同类型>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.合同类型)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F销售平台>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.平台业务员)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.销售平台)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F门幅>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F面料名称>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料名称)
                .HasMaxLength(150)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F面料工序>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.入库溢出数)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.拼音码)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<F颜色>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Gxhtmx>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Oem号)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("OEM号");
            entity.Property(e => e.一级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.二级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.交期更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.人民币金额).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.厂家号1)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号2)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号3)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.唛头).HasColumnType("text");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.外销合同号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.外销金额).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.客户号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.序号)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.明细币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.目标采购价).HasColumnType("money");
            entity.Property(e => e.类别)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.类型2)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.金额).HasColumnType("numeric(18, 4)");
        });

        modelBuilder.Entity<G员工花名册>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.专业费).HasColumnType("numeric(18, 2)");
            entity.Property(e => e.交通补贴).HasColumnType("numeric(18, 2)");
            entity.Property(e => e.代扣保险费).HasColumnType("numeric(18, 2)");
            entity.Property(e => e.修改日志).HasColumnType("text");
            entity.Property(e => e.入厂日期).HasColumnType("datetime");
            entity.Property(e => e.全勤奖).HasColumnType("numeric(18, 2)");
            entity.Property(e => e.姓名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工种)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工號)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.底薪).HasColumnType("numeric(18, 2)");
            entity.Property(e => e.性别)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.房租补贴).HasColumnType("numeric(18, 2)");
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.照片).HasColumnType("image");
            entity.Property(e => e.联系方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.英文姓名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.身份证)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.银行账号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<G考勤表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.体温)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.卡号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.姓名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工种代码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.日期时间).HasColumnType("datetime");
            entity.Property(e => e.是否有口罩)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.机器号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.比对方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.考勤号码)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.记录状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<J车间工作日计划>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("J_车间工作日计划");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标4)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.柬语名称).HasMaxLength(200);
            entity.Property(e => e.柬语商标).HasMaxLength(100);
            entity.Property(e => e.柬语小组).HasMaxLength(100);
            entity.Property(e => e.柬语拉链颜色).HasMaxLength(100);
            entity.Property(e => e.柬语颜色).HasMaxLength(100);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.线号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Mis生产码>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.GunId)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("GunID");
            entity.Property(e => e.Ldid)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasColumnName("LDID");
            entity.Property(e => e.Odno)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("ODno");
            entity.Property(e => e.Pkqty)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasColumnName("PKQty");
            entity.Property(e => e.Qrcode)
                .HasMaxLength(1024)
                .IsUnicode(false)
                .HasColumnName("QRCode");
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Mis生产码0>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.Ldid)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasColumnName("LDID");
            entity.Property(e => e.Odno)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("ODno");
            entity.Property(e => e.Pkqty)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasColumnName("PKQty");
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Pmc生产排产>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => new { e.类型, e.生产日期 }, "IX_排产类型日期");

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.填报人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.填报时间).HasColumnType("datetime");
            entity.Property(e => e.生产日期).HasColumnType("datetime");
            entity.Property(e => e.类型)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasComment("月,周,裁剪周,缝纫周,拷扣周,包装周");
        });

        modelBuilder.Entity<Pmc生产计划>(entity =>
        {
            entity.ToTable("Pmc生产计划");
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => new { e.类型, e.生产日期 }, "IX_类型日期");

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.填报人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.填报时间).HasColumnType("datetime");
            entity.Property(e => e.生产日期).HasColumnType("datetime");
            entity.Property(e => e.类型)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Pmc订单入库实际交期view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("PMC订单入库实际交期View");

            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Pmc订单实际交期>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.填报人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.填报时间).HasColumnType("datetime");
            entity.Property(e => e.实际交期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Pmc订单评审交期view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("PMC订单评审交期View");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.瓶颈工序)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产st).HasColumnName("生产ST");
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Pmc辅料计划基准交期view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("PMC辅料计划基准交期View");

            entity.Property(e => e.订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Pmc辅料计划大类基准交期view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("PMC辅料计划大类基准交期View");

            entity.Property(e => e.订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.辅料大类)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<SAttach>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.上传人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.上传日期).HasColumnType("datetime");
            entity.Property(e => e.单据号码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.文件内容).HasColumnType("image");
            entity.Property(e => e.文件名称)
                .HasMaxLength(200)
                .IsUnicode(false);
        });

        modelBuilder.Entity<SKey>(entity =>
        {
            entity.HasKey(e => e.序列号);

            entity.ToTable("S_Key");

            entity.Property(e => e.序列号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.最后使用人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.最后使用日期).HasColumnType("datetime");
            entity.Property(e => e.有效日期).HasColumnType("datetime");
            entity.Property(e => e.机器名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.锁定用户名)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.锁定电脑名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.领用人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.领用日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<ScmTemp>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDID");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDUUID");
            entity.Property(e => e.修改日志).HasColumnType("text");
            entity.Property(e => e.冲孔)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.包装)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.已扫工序)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.打印人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.打印日志)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.打印时间).HasColumnType("datetime");
            entity.Property(e => e.打环)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.检验)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请日期).HasColumnType("datetime");
            entity.Property(e => e.申请机器)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.终检)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.缝制)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.裁剪)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Sc包装每日排单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("SC包装每日排单View");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.包装今日小组)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<Sc绣片每日排单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("SC绣片每日排单View");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.绣片今日小组)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Sc缝纫每日排单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("SC缝纫每日排单View");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.缝纫今日小组)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Sc裁剪每日排单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("SC裁剪每日排单View");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.裁剪今日小组)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Sc防尘袋每日排单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("SC防尘袋每日排单View");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.防尘袋今日小组)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<SkutoDel>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.Sku)
                .HasMaxLength(255)
                .HasColumnName("SKU");
            entity.Property(e => e.产品款式).HasMaxLength(255);
            entity.Property(e => e.克重).HasMaxLength(255);
            entity.Property(e => e.处理).HasMaxLength(255);
            entity.Property(e => e.工序).HasMaxLength(255);
            entity.Property(e => e.物料单位).HasMaxLength(255);
            entity.Property(e => e.物料名称).HasMaxLength(255);
            entity.Property(e => e.物料编码).HasMaxLength(255);
            entity.Property(e => e.花型确认).HasMaxLength(255);
            entity.Property(e => e.花型编号).HasMaxLength(255);
            entity.Property(e => e.门幅).HasMaxLength(255);
            entity.Property(e => e.面料名称).HasMaxLength(255);
            entity.Property(e => e.颜色).HasMaxLength(255);
        });

        modelBuilder.Entity<SysIdhi>(entity =>
        {
            entity.HasKey(e => new { e.TblName, e.SysId });

            entity.ToTable("SysIDHis", tb => tb.HasComment("各表的SysID字段的历史值"));

            entity.Property(e => e.TblName)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasComment("SysID所属表名");
            entity.Property(e => e.SysId)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasComment("该表的SysID记录")
                .HasColumnName("SysID");
            entity.Property(e => e.CrDate)
                .HasComment("创建时间")
                .HasColumnType("datetime");
            entity.Property(e => e.CrHost)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasComment("创建主机");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
        });

        modelBuilder.Entity<Sys员工信息表>(entity =>
        {
            entity.HasKey(e => e.SysId).HasName("PK_员工信息表");

            entity.ToTable("Sys员工信息表", tb => tb.HasComment("员工信息表"));

            entity.Property(e => e.SysId)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasColumnName("SysID");
            entity.Property(e => e.GrdCode)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasComment("分组编码");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.专业)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.入职日期).HasColumnType("datetime");
            entity.Property(e => e.入职类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.兴趣爱好特长)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.出生年月).HasColumnType("datetime");
            entity.Property(e => e.删除信息)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.制表人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制表日期).HasColumnType("datetime");
            entity.Property(e => e.合同到期日期).HasColumnType("datetime");
            entity.Property(e => e.姓名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.婚否)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.学习简历专业1)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.学习简历专业2)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.学习简历专业3)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.学习简历毕业学校1)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.学习简历毕业学校2)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.学习简历毕业学校3)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.学习简历起止日期1)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.学习简历起止日期2)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.学习简历起止日期3)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.家庭地址)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员姓名1)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员姓名2)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员姓名3)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员姓名4)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员工作单位1)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员工作单位2)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员工作单位3)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员工作单位4)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员称谓1)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员称谓2)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员称谓3)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.家庭成员称谓4)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.岗位级别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工作简历岗位1)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工作简历岗位2)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工作简历岗位3)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工作简历岗位4)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工作简历工作单位1)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.工作简历工作单位2)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.工作简历工作单位3)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.工作简历工作单位4)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.工作简历起止日期1)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工作简历起止日期2)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工作简历起止日期3)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工作简历起止日期4)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.性别)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.所属部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.择业月薪要求)
                .HasMaxLength(132)
                .IsUnicode(false);
            entity.Property(e => e.拼音码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.政治面貌)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.最高学历)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.毕业院校)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.民族)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.照片).HasColumnType("image");
            entity.Property(e => e.电子邮箱)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.联系电话)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.自我描述).HasColumnType("text");
            entity.Property(e => e.英语等级)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.获奖情况).HasColumnType("text");
            entity.Property(e => e.身份证号)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<S分箱数据>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.MxId).HasColumnName("MxID");
            entity.Property(e => e.主表名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.装箱箱号)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<S分箱明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Idsl).HasColumnName("IDSL");
            entity.Property(e => e.MxId).HasColumnName("MxID");
            entity.Property(e => e.主表名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.是否满箱)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<S单据明细显示列>(entity =>
        {
            entity.HasKey(e => new { e.单据类型, e.分组类型, e.字段名称 });

            entity.ToTable("S_单据明细显示列");

            entity.Property(e => e.单据类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.分组类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.字段名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.临时标记)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.显示标题)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<S审批人规则>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("id");
            entity.Property(e => e.单据名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.审批一级人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.审批三级人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.审批二级人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.审批四级人)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<S审批信息>(entity =>
        {
            entity.ToTable("S_审批信息");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.删除日期).HasColumnType("datetime");
            entity.Property(e => e.单据号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.单据名)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.当前主审人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.总经理意见).HasColumnType("text");
            entity.Property(e => e.总经理日期).HasColumnType("datetime");
            entity.Property(e => e.总经理签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.申请人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.申请日期).HasColumnType("datetime");
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<S审批窗体>(entity =>
        {
            entity.HasKey(e => e.窗体类名).HasName("PK_S_窗体审批");

            entity.ToTable("S_审批窗体");

            entity.Property(e => e.窗体类名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.单据名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.单据表名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.总经理级审批人).HasColumnType("text");
            entity.Property(e => e.经理级审批人).HasColumnType("text");
        });

        modelBuilder.Entity<S扫码记录>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.库位名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.扫码员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.扫码类型)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排序条码)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("排序条码是在产品条码前默认加上2位序号");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<S最大单据编号>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.单据名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.最新日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<S消息中心>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => new { e.收信人, e.是否已读, e.发送时间 }, "IX_S_消息中心");

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.单据号码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.单据名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.发信人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.发送时间).HasColumnType("datetime");
            entity.Property(e => e.收信人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.消息内容)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.消息备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.消息类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.读取时间).HasColumnType("datetime");
        });

        modelBuilder.Entity<S系统日志>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.日志内容)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.模块)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.用户名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.计算机)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<S节假日>(entity =>
        {
            entity.HasKey(e => e.日期);

            entity.ToTable("S_节假日");

            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
        });

        modelBuilder.Entity<S表格格式>(entity =>
        {
            entity.HasKey(e => new { e.FrmClassName, e.ViewName, e.FldName });

            entity.ToTable("S_表格格式");

            entity.Property(e => e.FrmClassName)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.ViewName)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.FldName)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.ColCaption)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
        });

        modelBuilder.Entity<S默认条款或内容>(entity =>
        {
            entity.HasKey(e => e.主表名);

            entity.ToTable("S_默认条款或内容");

            entity.Property(e => e.主表名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.合同条款).HasColumnType("text");
            entity.Property(e => e.最新修改人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.最新修改日期).HasColumnType("datetime");
            entity.Property(e => e.默认内容).HasColumnType("image");
        });

        modelBuilder.Entity<Tbl1abc>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<TmpGzhzb0008>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.完工人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.完工部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开始日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.结束日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.计算机).HasMaxLength(128);
        });

        modelBuilder.Entity<TmpGzhzb0010>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.完工人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.完工部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开始日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.结束日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.计算机).HasMaxLength(128);
        });

        modelBuilder.Entity<TmpGzhzb0013>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.完工人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.完工部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开始日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.结束日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<TmpGzhzb0017>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.完工人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.完工部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开始日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.结束日期)
                .HasMaxLength(8)
                .IsUnicode(false);
        });

        modelBuilder.Entity<TmpGzhzb0033>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.完工人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.完工部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开始日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.结束日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.计算机).HasMaxLength(128);
        });

        modelBuilder.Entity<TmpGzhzb999>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.完工人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.完工部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开始日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.结束日期)
                .HasMaxLength(8)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Tmpgzhzbpgt>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.完工人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.完工部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.开始日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.结束日期)
                .HasMaxLength(8)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Tmpscm0301>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Tmpvladimir>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.买方简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.年月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Tmp生产日报表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.完工部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开始日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.结束日期)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.计算机).HasMaxLength(128);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<UpdateSetup>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.内容).HasColumnType("image");
            entity.Property(e => e.名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.时间).HasColumnType("datetime");
            entity.Property(e => e.版本)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.版本号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.路径)
                .HasMaxLength(150)
                .IsUnicode(false);
        });

        modelBuilder.Entity<ViewFormat>(entity =>
        {
            entity.HasKey(e => new { e.BindUser, e.ViewName, e.FldName }).HasName("PK_ViewFormat_1");

            entity.ToTable("ViewFormat");

            entity.Property(e => e.BindUser)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.ViewName)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.FldName)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.ColCaption)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
        });

        modelBuilder.Entity<Vw生产生产码表有效数据>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vw_生产_生产码表_有效数据");

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDID");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDUUID");
            entity.Property(e => e.修改日志).HasColumnType("text");
            entity.Property(e => e.冲孔)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.删除人).HasMaxLength(50);
            entity.Property(e => e.删除时间).HasColumnType("datetime");
            entity.Property(e => e.包装)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.已扫工序)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.打印人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.打印日志)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.打印时间).HasColumnType("datetime");
            entity.Property(e => e.打环)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.检验)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产工序)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请日期).HasColumnType("datetime");
            entity.Property(e => e.申请机器)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.终检)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.缝制)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.裁剪)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<Y1688代发明细>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("Y1688代发明细");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.S1)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("1");
            entity.Property(e => e.S120cm直径)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("120cm直径");
            entity.Property(e => e.S153259cm)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("153*259cm");
            entity.Property(e => e.S1571069535209855990)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("1571069535209855990");
            entity.Property(e => e.S1688)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("1688");
            entity.Property(e => e.S1688订单号)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("1688订单号");
            entity.Property(e => e.S19168528129)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("19168528129");
            entity.Property(e => e.S44704)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("44704");
            entity.Property(e => e.Utr20051)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("UTR20051")
                .HasColumnName("UTR20051");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.做工)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.广东省深圳市龙岗区龙岗大道6257号li商务中心102)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("广东省 深圳市 龙岗区 龙岗大道6257号LI商务中心102")
                .HasColumnName("广东省深圳市龙岗区龙岗大道6257号LI商务中心102");
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.快递运单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件区县)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件地址)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.收件市)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件省)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.旺旺号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.条数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.洗标)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.系统订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.联系电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.苏巧云c39177转货包包)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("(苏巧云C39177)转货包包")
                .HasColumnName("苏巧云C39177转货包包");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.钟家村的苏小妹)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("钟家村的苏小妹");
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<业务出货单>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Ckuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("CKUUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.出库单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发货库位)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.批次码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.文件名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.箱号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.规格)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品出库数>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("产品出库数");

            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品报价表>(entity =>
        {
            entity.HasKey(e => e.产品报价编号);

            entity.ToTable("产品报价表");

            entity.Property(e => e.产品报价编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasComment("尺寸（宽X高）cm");
            entity.Property(e => e.印花方式)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.坯布价).HasComment("布的成本");
            entity.Property(e => e.经纬向)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料)
                .HasMaxLength(200)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品条码内外销合同单价view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("产品条码内外销合同单价View");

            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(2)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品条码表>(entity =>
        {
            entity.HasKey(e => e.产品条码);

            entity.ToTable("产品条码表");

            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.货品编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品核价表>(entity =>
        {
            entity.HasKey(e => e.产品编号);

            entity.ToTable("产品核价表");

            entity.Property(e => e.产品编号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.印花方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.审批领导)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经纬向)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料成本).HasComment("=用料*每米的面料成本");
        });

        modelBuilder.Entity<产品核价表产品名称>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品核价表明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Key值)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Key标题)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Value标题)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品核价表标准工序>(entity =>
        {
            entity.HasKey(e => e.工序名称);

            entity.ToTable("产品核价表_标准工序");

            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.价格显示标题)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.值显示格式)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("0.00；0%");
            entity.Property(e => e.值类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("数值；百分比");
            entity.Property(e => e.定价依赖内容)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.工序序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.工序类型)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品核价表标准工序价>(entity =>
        {
            entity.HasKey(e => new { e.工序名称, e.Key值 });

            entity.ToTable("产品核价表_标准工序价");

            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Key值)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
        });

        modelBuilder.Entity<产品核价表标准面料价格>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.印花方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品类别>(entity =>
        {
            entity.HasKey(e => e.类别名称);

            entity.ToTable("产品类别");

            entity.Property(e => e.类别名称)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.一级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.七级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.三级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.九级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.二级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.五级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.使用部门).HasColumnType("text");
            entity.Property(e => e.八级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.六级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.四级)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品类别060917>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.一级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.七级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.三级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.九级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.二级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.五级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.使用部门).HasColumnType("text");
            entity.Property(e => e.八级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.六级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.四级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.类别名称)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.类别编号).ValueGeneratedNever();
        });

        modelBuilder.Entity<产品类别1609212321>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.一级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.七级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.三级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.九级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.二级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.五级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.使用部门).HasColumnType("text");
            entity.Property(e => e.八级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.六级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.四级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.类别名称)
                .HasMaxLength(500)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品类别160922>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.一级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.七级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.三级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.九级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.二级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.五级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.使用部门).HasColumnType("text");
            entity.Property(e => e.八级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.六级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.四级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.类别名称)
                .HasMaxLength(500)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品类别aa>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.一级)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.七级)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.三级)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.九级)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.二级)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.五级)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.使用部门)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.八级)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.六级)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.四级)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.是否自定义)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.类别名称)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.类别编号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品类别aaa>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.类别名称)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.类别编号)
                .HasMaxLength(40)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品类别备份>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.一级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.七级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.三级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.九级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.二级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.五级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.使用部门).HasColumnType("text");
            entity.Property(e => e.八级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.六级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.四级)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.类别名称)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.类别编号).ValueGeneratedNever();
        });

        modelBuilder.Entity<产品编号内外销合同单价view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("产品编号内外销合同单价View");

            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(2)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品表>(entity =>
        {
            entity.HasKey(e => e.产品编号);

            entity.ToTable("产品表");

            entity.HasIndex(e => e.流转码, "IX_产品表流转码");

            entity.Property(e => e.产品编号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.价格)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.使用部门).HasColumnType("text");
            entity.Property(e => e.供应商)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.做工)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.包装)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.包装规格)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.半箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.半箱毛重).HasColumnType("numeric(18, 3)");
            entity.Property(e => e.半箱装箱数量).HasColumnType("numeric(18, 0)");
            entity.Property(e => e.单件净重)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.单件毛重)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasComment("箱重");
            entity.Property(e => e.单箱数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单箱数a)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("单箱数A");
            entity.Property(e => e.原产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.商标)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标4)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(800)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.外箱条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大扣数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大扣颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大箱毛重).HasColumnType("numeric(18, 3)");
            entity.Property(e => e.大箱装箱数量).HasColumnType("numeric(18, 0)");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.工厂加工费).HasColumnType("money");
            entity.Property(e => e.彩卡及条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.成份)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.拉链尺寸)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拼接颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.挂钩)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.挂钩或打孔数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.柬语名称).HasMaxLength(200);
            entity.Property(e => e.柬语商标).HasMaxLength(100);
            entity.Property(e => e.柬语拉链颜色).HasMaxLength(100);
            entity.Property(e => e.柬语颜色).HasMaxLength(100);
            entity.Property(e => e.款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.洗标)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.生产规格)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类别)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(60)
                .IsUnicode(false)
                .HasComment("箱规");
            entity.Property(e => e.线号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经纬向)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.花型确认)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型英文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.英文名称)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.袋子)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.裁片尺寸)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.装箱数量a).HasColumnName("装箱数量A");
            entity.Property(e => e.货号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.辅记码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.针数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.防尘袋尺寸)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.面布颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品表c1800001>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.价格)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.使用部门).HasColumnType("text");
            entity.Property(e => e.供应商)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.做工)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.包装)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.包装规格)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.单件净重)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.单件毛重)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.单箱数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单箱数a)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("单箱数A");
            entity.Property(e => e.原产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.商标)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标4)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(800)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.外箱条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大扣数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大扣颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.成份)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拼接颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.挂钩或打孔数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.柬语名称).HasMaxLength(200);
            entity.Property(e => e.柬语商标).HasMaxLength(100);
            entity.Property(e => e.柬语拉链颜色).HasMaxLength(100);
            entity.Property(e => e.柬语颜色).HasMaxLength(100);
            entity.Property(e => e.款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.生产规格)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类别)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.线号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经纬向)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.花型确认)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型英文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.裁片尺寸)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.装箱数量a).HasColumnName("装箱数量A");
            entity.Property(e => e.货号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.辅记码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.针数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.防尘袋尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面布颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品表view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("产品表VIEW");

            entity.Property(e => e.中文名称)
                .HasMaxLength(2000)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.花型英文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品表分类字段>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品大类)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.字段名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.显示)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.显示标题)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品表网购表>(entity =>
        {
            entity.HasKey(e => e.网购产品编号);

            entity.ToTable("产品表网购表");

            entity.HasIndex(e => e.绑定产品编号, "IX_绑定产品编号");

            entity.Property(e => e.网购产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品图片)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.产品属性分类)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品描述)
                .HasMaxLength(2000)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品细节图片1)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.产品细节图片2)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.产品细节图片3)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.产品细节图片4)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.单件重量)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.现布米数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.现布门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.绑定产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.花型朝向)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产品表花型图片库>(entity =>
        {
            entity.HasKey(e => e.花型编号);

            entity.ToTable("产品表花型图片库");

            entity.Property(e => e.花型编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Hxmd5)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("HXMD5");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品图1).HasColumnType("image");
            entity.Property(e => e.产品图2).HasColumnType("image");
            entity.Property(e => e.印花工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.印花方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.开版尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开版时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开版颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.彩卡图).HasColumnType("image");
            entity.Property(e => e.是否开版)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.经纬向)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.花型图片).HasColumnType("image");
            entity.Property(e => e.花型类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型英文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
        });

        modelBuilder.Entity<产量统计表>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("产量统计表");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.Ctdmxid).HasColumnName("CTDMXID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Kldmxid).HasColumnName("KLDMXID");
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新时间).HasColumnType("datetime");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(58)
                .IsUnicode(false);
            entity.Property(e => e.裁剪尺寸)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库入出流水view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("仓库_入出流水VIEW");

            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.年月)
                .HasMaxLength(6)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库半成品入库单>(entity =>
        {
            entity.HasKey(e => e.入库单号).HasName("PK_半成品入库单");

            entity.ToTable("仓库_半成品入库单");

            entity.Property(e => e.入库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("默认为“半成品”");
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.送货日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库半成品入库单明细>(entity =>
        {
            entity.HasKey(e => e.Rkuuid).HasName("PK_半成品入库单明细");

            entity.ToTable("仓库_半成品入库单明细");

            entity.Property(e => e.Rkuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("RKUUID");
            entity.Property(e => e.Ckuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("CKUUID");
            entity.Property(e => e.Fromid).HasColumnName("FROMID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.入库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.唛头)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外发工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库半成品出库单>(entity =>
        {
            entity.HasKey(e => e.出库单号).HasName("PK_半成品出库单");

            entity.ToTable("仓库_半成品出库单");

            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("默认为“半成品”");
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.出库日期).HasColumnType("datetime");
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库半成品出库单明细>(entity =>
        {
            entity.HasKey(e => e.Ckuuid).HasName("PK_半成品出库单明细");

            entity.ToTable("仓库_半成品出库单明细");

            entity.Property(e => e.Ckuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("CKUUID");
            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("HTMXUUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.唛头)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外发工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量).HasComment("数量(含次品)");
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.每箱数量).HasComment("弃用 ");
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库成品入库单>(entity =>
        {
            entity.HasKey(e => e.入库单号).HasName("PK_成品入库单");

            entity.ToTable("仓库_成品入库单");

            entity.Property(e => e.入库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("默认为“成品”");
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(1000)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.送货日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库成品入库单明细>(entity =>
        {
            entity.HasKey(e => e.Rkuuid).HasName("PK_成品入库单明细");

            entity.ToTable("仓库_成品入库单明细");

            entity.Property(e => e.Rkuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("RKUUID");
            entity.Property(e => e.Ctdmxid).HasColumnName("CTDMXID");
            entity.Property(e => e.Fromid).HasColumnName("FROMID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品去向)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.入库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.唛头)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.每箱数量).HasComment("弃用");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库成品入库单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("仓库_成品入库单明细View");

            entity.Property(e => e.Ctdmxid).HasColumnName("CTDMXID");
            entity.Property(e => e.Fromid).HasColumnName("FROMID");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.入库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.送货日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库成品出库单>(entity =>
        {
            entity.HasKey(e => e.出库单号).HasName("PK_成品出库单");

            entity.ToTable("仓库_成品出库单");

            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("默认为“成品”");
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.出库日期).HasColumnType("datetime");
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(1000)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库成品出库单明细>(entity =>
        {
            entity.HasKey(e => e.Ckuuid).HasName("PK_成品出库单明细");

            entity.ToTable("仓库_成品出库单明细");

            entity.Property(e => e.Ckuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("CKUUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Rkuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("RKUUID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品去向)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.唛头)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库成品出库单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("仓库_成品出库单明细View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库成品移库明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.In库位)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("IN库位");
            entity.Property(e => e.In数量).HasColumnName("IN数量");
            entity.Property(e => e.In箱数).HasColumnName("IN箱数");
            entity.Property(e => e.Out库位)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("OUT库位");
            entity.Property(e => e.Out数量).HasColumnName("OUT数量");
            entity.Property(e => e.Out箱数).HasColumnName("OUT箱数");
            entity.Property(e => e.Ykuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("YKuuid");
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.移库人)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库扫码日志>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主机)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false)
                .HasComment("尺寸");
            entity.Property(e => e.单据号码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.库位码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.托盘码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.扫码人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.混装号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.码类型)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasComment("流转码,员工码,无效码");
            entity.Property(e => e.类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.系统备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false)
                .HasComment("花型名称");
            entity.Property(e => e.装箱描述)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<仓库期初余额表>(entity =>
        {
            entity.HasKey(e => new { e.年月, e.产品类型, e.产品编号 });

            entity.ToTable("仓库_期初余额表");

            entity.Property(e => e.年月)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.期初件数).HasComment("计量单位(匹/箱)");
        });

        modelBuilder.Entity<付款申请单>(entity =>
        {
            entity.HasKey(e => e.申请单号);

            entity.ToTable("付款申请单");

            entity.Property(e => e.申请单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.付款人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.付款方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.付款编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.付款银行)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.实际付款备注).HasColumnType("text");
            entity.Property(e => e.实际付款时间).HasColumnType("datetime");
            entity.Property(e => e.币别)
                .HasMaxLength(10)
                .IsUnicode(false)
                .HasComment("默认为“RMB”");
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.报销凭证)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收款单位)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.收款账号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收款银行)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新时间).HasColumnType("datetime");
            entity.Property(e => e.服务器地区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.款项内容)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.申请事由)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.申请人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.约定付款期).HasColumnType("datetime");
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<付款申请单签审view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("付款申请单签审VIEW");

            entity.Property(e => e.一级日期).HasColumnType("datetime");
            entity.Property(e => e.一级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.三级日期).HasColumnType("datetime");
            entity.Property(e => e.三级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.二级日期).HasColumnType("datetime");
            entity.Property(e => e.二级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.五级日期).HasColumnType("datetime");
            entity.Property(e => e.五级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据号码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.四级日期).HasColumnType("datetime");
            entity.Property(e => e.四级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<付款订单明细>(entity =>
        {
            entity.HasKey(e => new { e.付款编号, e.序号 });

            entity.ToTable("付款订单明细");

            entity.Property(e => e.付款编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.摘要)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
        });

        modelBuilder.Entity<付款记录>(entity =>
        {
            entity.HasKey(e => e.付款编号);

            entity.ToTable("付款记录");

            entity.Property(e => e.付款编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.付款人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.付款方式)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.付款银行)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.凭证号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.发票号码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.实际收款人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.对账标识)
                .HasMaxLength(36)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.摘要)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.有否单据)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.款项类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.结算单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.账目类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
        });

        modelBuilder.Entity<价格审批表>(entity =>
        {
            entity.HasKey(e => e.价格批次);

            entity.ToTable("价格审批表");

            entity.Property(e => e.价格批次)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.制单人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<价格审批表明细>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("价格审批表明细");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.产品英文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.价格批次)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.制单人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("money");
            entity.Property(e => e.单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.历史价格).HasColumnType("text");
            entity.Property(e => e.可编辑人)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<价格审批表明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("价格审批表明细View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.产品中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.产品英文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.价格批次)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.制单人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("money");
            entity.Property(e => e.单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.历史价格).HasColumnType("text");
            entity.Property(e => e.可编辑人)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<传真列表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.传真单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.传真日期).HasColumnType("datetime");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.制单日期).HasColumnType("datetime");
            entity.Property(e => e.发件人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.发件编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.船公司)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.船期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<传真发票列表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.传真单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票金额).HasColumnType("money");
            entity.Property(e => e.合同号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.币制)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
        });

        modelBuilder.Entity<作废外销合同>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Fob合计金额).HasColumnName("FOB合计金额");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.业务提示).HasColumnType("text");
            entity.Property(e => e.中间银行名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.中间银行帐号)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.中间银行编号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.主管意见).HasColumnType("text");
            entity.Property(e => e.主管日期).HasColumnType("datetime");
            entity.Property(e => e.主管签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.付款方式)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.付款说明)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.代理公司)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.价格条款)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.保险方)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.保险比例)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.到港日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.受益人)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外币币别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.天数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批经理)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户传真)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.总经理意见).HasColumnType("text");
            entity.Property(e => e.总经理日期).HasColumnType("datetime");
            entity.Property(e => e.总经理签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.手册号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.打印内容).HasColumnType("text");
            entity.Property(e => e.报价单号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.收款日期).HasColumnType("datetime");
            entity.Property(e => e.收款金额).HasColumnType("money");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.本公司名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.本公司开户行)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.特色)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.电子邮件)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.目的港口)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.船唛).HasColumnType("text");
            entity.Property(e => e.补充条款).HasColumnType("text");
            entity.Property(e => e.装箱方式)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.装船时间).HasColumnType("datetime");
            entity.Property(e => e.贸易方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.起运港口)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.运输方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.部门名称)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.销售毛利).HasColumnType("decimal(18, 2)");
            entity.Property(e => e.险种)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<作废外销合同明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Fob单价).HasColumnName("FOB单价");
            entity.Property(e => e.Fob金额).HasColumnName("FOB金额");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Oem号)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("OEM号");
            entity.Property(e => e.一级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.二级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.件数单位)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.功率)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家号1)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号2)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号3)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户询价单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.数量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.特征).HasColumnType("text");
            entity.Property(e => e.电压)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.目标采购价).HasColumnType("money");
            entity.Property(e => e.类别)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.类型2)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.系列)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.认证)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.退税金额).HasColumnType("money");
        });

        modelBuilder.Entity<作废购销合同>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务提示).HasColumnType("text");
            entity.Property(e => e.主管意见).HasColumnType("text");
            entity.Property(e => e.主管日期).HasColumnType("datetime");
            entity.Property(e => e.主管签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.交货地点).HasColumnType("text");
            entity.Property(e => e.交货时间).HasColumnType("datetime");
            entity.Property(e => e.交货时间要求).HasColumnType("text");
            entity.Property(e => e.产品合格率).HasColumnType("text");
            entity.Property(e => e.产品质量要求).HasColumnType("text");
            entity.Property(e => e.付款人民币金额).HasColumnType("money");
            entity.Property(e => e.付款方式).HasColumnType("text");
            entity.Property(e => e.付款方式备注).HasColumnType("text");
            entity.Property(e => e.付款日期).HasColumnType("datetime");
            entity.Property(e => e.付款期限).HasColumnType("datetime");
            entity.Property(e => e.付款金额).HasColumnType("money");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.供方简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.侧唛名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.侧唛型号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.入库日期).HasColumnType("datetime");
            entity.Property(e => e.入库金额).HasColumnType("money");
            entity.Property(e => e.出货日期).HasColumnType("datetime");
            entity.Property(e => e.包装).HasColumnType("text");
            entity.Property(e => e.包装尺寸).HasColumnType("text");
            entity.Property(e => e.包装说明).HasColumnType("text");
            entity.Property(e => e.单位抬头)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.合同有效期止).HasColumnType("datetime");
            entity.Property(e => e.合同有效期起).HasColumnType("datetime");
            entity.Property(e => e.合同条款).HasColumnType("text");
            entity.Property(e => e.合同类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.城市)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.外观要求).HasColumnType("text");
            entity.Property(e => e.外销合同号)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批经理)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.客户地址).HasColumnType("text");
            entity.Property(e => e.客户委托代理人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户开户银行)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.客户法定代表人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户英文名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.客户英文地址).HasColumnType("text");
            entity.Property(e => e.客户账号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户邮箱)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.客户邮编)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.总经理意见).HasColumnType("text");
            entity.Property(e => e.总经理日期).HasColumnType("datetime");
            entity.Property(e => e.总经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.支付币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.本公司传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.本公司名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.本公司地址).HasColumnType("text");
            entity.Property(e => e.本公司委托代理人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.本公司开户银行)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.本公司法定代表人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.本公司电话)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.本公司英文名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.本公司英文地址).HasColumnType("text");
            entity.Property(e => e.本公司账号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.本公司邮编)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.正唛).HasColumnType("text");
            entity.Property(e => e.确认回传电话).HasColumnType("text");
            entity.Property(e => e.签订地点)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签订时间).HasColumnType("datetime");
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.解决纠纷方式).HasColumnType("text");
            entity.Property(e => e.货样).HasColumnType("text");
            entity.Property(e => e.运输方式及费用).HasColumnType("text");
            entity.Property(e => e.违约责任).HasColumnType("text");
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.附件).HasColumnType("text");
            entity.Property(e => e.验货).HasColumnType("text");
            entity.Property(e => e.验货质量报告).HasColumnType("text");
            entity.Property(e => e.验货费用).HasColumnType("text");
        });

        modelBuilder.Entity<作废购销合同明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Oem号)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("OEM号");
            entity.Property(e => e.一级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.二级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.交货时间).HasColumnType("datetime");
            entity.Property(e => e.产品名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.人民币金额).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.厂家号1)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号2)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号3)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.唛头).HasColumnType("text");
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.外销合同号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.客户号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.明细币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.目标采购价).HasColumnType("money");
            entity.Property(e => e.类别)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.类型2)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.金额).HasColumnType("numeric(18, 4)");
        });

        modelBuilder.Entity<供应商报价表>(entity =>
        {
            entity.HasKey(e => e.报价表号);

            entity.ToTable("供应商报价表");

            entity.Property(e => e.报价表号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.工厂列表)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<供应商报价表明细>(entity =>
        {
            entity.HasKey(e => new { e.报价表号, e.序号 });

            entity.ToTable("供应商报价表明细");

            entity.Property(e => e.报价表号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品图片).HasColumnType("image");
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.报价日期).HasColumnType("datetime");
            entity.Property(e => e.材质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.询价日期).HasColumnType("datetime");
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<供应商调查表>(entity =>
        {
            entity.HasKey(e => e.供应商id);

            entity.ToTable("供应商调查表");

            entity.Property(e => e.供应商id)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("供应商ID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.主要客户1)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.主要客户2)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.主要生产产品名称1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.主要生产产品名称2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.企业固定资产)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.供应厂商1)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.供应厂商2)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.供应厂商3)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.供应商名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.供应商地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.供应商类型)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.供应商编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.占地面积)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.占比1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.占比2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂牌规格1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂牌规格2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂牌规格3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂牌规格4)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂牌规格5)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂牌规格6)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂牌规格7)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂牌规格8)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.台数1)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.台数2)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.台数3)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.台数4)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.台数5)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.台数6)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.台数7)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.台数8)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.员工人数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.填表日期).HasColumnType("datetime");
            entity.Property(e => e.年供货量1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.年供货量2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.年销售总额)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.建厂登记日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开户银行)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.性能1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.性能2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.性能3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.性能4)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.性能5)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.性能6)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.性能7)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.性能8)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日最大供货量1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日最大供货量2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.材料名称1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.材料名称2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.材料名称3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.法人名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.注册资本额)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.联系电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.设备名称1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.设备名称2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.设备名称3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.设备名称4)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.设备名称5)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.设备名称6)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.设备名称7)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.设备名称8)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.质量把控流程).HasColumnType("text");
            entity.Property(e => e.质量认证体系)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.购入时间1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.购入时间2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.购入时间3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.购入时间4)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.购入时间5)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.购入时间6)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.购入时间7)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.购入时间8)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.银行账户)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.首单采购产品)
                .HasMaxLength(150)
                .IsUnicode(false);
        });

        modelBuilder.Entity<信用证>(entity =>
        {
            entity.HasKey(e => e.信用证号);

            entity.ToTable("信用证");

            entity.Property(e => e.信用证号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.使用金额).HasColumnType("money");
            entity.Property(e => e.信用证金额).HasColumnType("money");
            entity.Property(e => e.受益人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开证日).HasColumnType("datetime");
            entity.Property(e => e.开证行)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.录入人员)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.录入日期).HasColumnType("datetime");
            entity.Property(e => e.录入部门)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.担当)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.担当部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.效期).HasColumnType("datetime");
            entity.Property(e => e.最迟装运期).HasColumnType("datetime");
            entity.Property(e => e.特殊条款1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.特殊条款2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.特殊条款3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请人客户)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.通知日).HasColumnType("datetime");
            entity.Property(e => e.通知行)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<信用证使用>(entity =>
        {
            entity.HasKey(e => e.外销发票号);

            entity.ToTable("信用证使用");

            entity.Property(e => e.外销发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.信用证号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.录入人员)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.录入日期).HasColumnType("datetime");
            entity.Property(e => e.录入部门)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.担当)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.担当部门)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.箱单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.装船日).HasColumnType("datetime");
            entity.Property(e => e.金额).HasColumnType("money");
        });

        modelBuilder.Entity<信用证受益人>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.受益人名称)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<信用证开证行>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.开证行名称)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<信用证条款>(entity =>
        {
            entity.HasKey(e => e.发票号);

            entity.ToTable("信用证条款");

            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.中文包装单位)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.代理公司)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.体积单条款).HasColumnType("ntext");
            entity.Property(e => e.出口货物委托书备注).HasColumnType("text");
            entity.Property(e => e.出口货物明细单备注).HasColumnType("text");
            entity.Property(e => e.出货状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.制单部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单部门编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.单证抬头)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("smalldatetime");
            entity.Property(e => e.发票条款).HasColumnType("ntext");
            entity.Property(e => e.发货人).HasColumnType("text");
            entity.Property(e => e.发货日期).HasColumnType("smalldatetime");
            entity.Property(e => e.合同号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.合计金额).HasColumnType("money");
            entity.Property(e => e.品名简述).HasColumnType("ntext");
            entity.Property(e => e.境内货源地)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.复合件数单位)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.复合其他件数单位)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.复合其他数量单位)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.复合报关件数单位)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.复合报关数量单位)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.复合数量单位)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.天数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户传真)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户地址).HasColumnType("text");
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.币制)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.总唛头).HasColumnType("text");
            entity.Property(e => e.成交条件)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.报关人).HasColumnType("text");
            entity.Property(e => e.报关合同号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.报关品名).HasColumnType("text");
            entity.Property(e => e.报关抬头)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.报关收货人).HasColumnType("text");
            entity.Property(e => e.抬头人).HasColumnType("text");
            entity.Property(e => e.抬头地址).HasColumnType("text");
            entity.Property(e => e.提单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.提单日期).HasColumnType("datetime");
            entity.Property(e => e.收款人).HasColumnType("text");
            entity.Property(e => e.收款金额).HasColumnType("money");
            entity.Property(e => e.收汇日期).HasColumnType("datetime");
            entity.Property(e => e.收货人).HasColumnType("text");
            entity.Property(e => e.核销单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.汇率).HasColumnType("money");
            entity.Property(e => e.目的港)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.结汇方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.英文包装单位)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.装箱单条款).HasColumnType("ntext");
            entity.Property(e => e.装运期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货代名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.贸易国别)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.贸易性质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.进仓编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.通知人).HasColumnType("text");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.重量单条款).HasColumnType("ntext");
            entity.Property(e => e.锁定人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.预计收款日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<信用证条款view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("信用证条款VIEW");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单证抬头)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("smalldatetime");
            entity.Property(e => e.合同号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.品名简述).HasColumnType("ntext");
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.币制)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开船日期).HasColumnType("datetime");
            entity.Property(e => e.成交条件)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.报关人).HasColumnType("text");
            entity.Property(e => e.提单日期).HasColumnType("datetime");
            entity.Property(e => e.目的港).HasMaxLength(50);
            entity.Property(e => e.装运期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.货代名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.贸易国别)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.预计收款日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<信用证议付行>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.议付行名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<信用证通知行>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<信用证银行费用>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.外销票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.议付行)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.银行扣费).HasColumnType("money");
        });

        modelBuilder.Entity<催货日志>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.催货日志号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.其他备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.到库时间).HasColumnType("datetime");
            entity.Property(e => e.厂家名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.发运方式更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.工厂发货日期).HasColumnType("datetime");
            entity.Property(e => e.工厂确认交期1).HasColumnType("datetime");
            entity.Property(e => e.工厂确认交期2).HasColumnType("datetime");
            entity.Property(e => e.工厂确认交期3).HasColumnType("datetime");
            entity.Property(e => e.工厂确认日期).HasColumnType("datetime");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更改人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更改数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.标志人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.标志日期).HasColumnType("datetime");
            entity.Property(e => e.货物性质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货物状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.通知单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
        });

        modelBuilder.Entity<入出库单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("入出库单明细VIEW");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.去向订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.唛头)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(5)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.计价方式)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货品类型)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.进出仓日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<入库单>(entity =>
        {
            entity.HasKey(e => e.入库单号);

            entity.ToTable("入库单");

            entity.Property(e => e.入库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.仓库)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.单据类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.审核ok).HasColumnName("审核OK");
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.送货日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<入库单明细>(entity =>
        {
            entity.HasKey(e => new { e.入库单号, e.序号 });

            entity.ToTable("入库单明细");

            entity.Property(e => e.入库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.FromId).HasColumnName("FromID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.OrgId).HasColumnName("OrgID");
            entity.Property(e => e.Sku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品属性分类)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品描述)
                .HasMaxLength(2000)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.包装重量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单件重量)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.去向工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.唛头)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.对账标识)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量).HasComment("入库数量(含次品)");
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.来源合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.来源序号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.现布米数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.现布门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.绑定产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.结算数量).HasComment("结算数量=数量*码尺");
            entity.Property(e => e.网购产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.花型朝向)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.计价方式)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<入库单明细id结余View>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("入库单明细ID结余_VIEW");

            entity.Property(e => e.MxId).HasColumnName("MxID");
            entity.Property(e => e.匹数结余).HasColumnType("numeric(18, 3)");
            entity.Property(e => e.数量结余).HasColumnType("numeric(18, 3)");
            entity.Property(e => e.重量结余).HasColumnType("numeric(18, 3)");
        });

        modelBuilder.Entity<入库单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("入库单明细View");

            entity.Property(e => e.FromId).HasColumnName("FromID");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.OrgId).HasColumnName("OrgID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.入库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.单据类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.对账标识)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.库存结余).HasColumnType("numeric(18, 3)");
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.来源合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.来源序号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.结余匹数).HasColumnType("numeric(18, 3)");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.计价方式)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.送货日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<公司名称>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.App名称)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasColumnName("APP名称");
            entity.Property(e => e.App壁纸)
                .HasColumnType("image")
                .HasColumnName("APP壁纸");
            entity.Property(e => e.App壁纸md5)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("APP壁纸MD5");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Reg)
                .HasMaxLength(40)
                .IsUnicode(false)
                .HasColumnName("REG");
            entity.Property(e => e.Swifbic)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SWIFBIC");
            entity.Property(e => e.中文名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.中文地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.传真)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.公司logo)
                .HasColumnType("image")
                .HasColumnName("公司LOGO");
            entity.Property(e => e.公司代码)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.公司印章).HasColumnType("image");
            entity.Property(e => e.公司签名).HasColumnType("image");
            entity.Property(e => e.公司网址)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.受益人2).HasColumnType("text");
            entity.Property(e => e.受益人资料).HasColumnType("text");
            entity.Property(e => e.国内帐号)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.国外帐号)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.国外开户银行)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.城市标识码)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.委托代理人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.开户行地址)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.开户银行)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.总经理)
                .HasMaxLength(25)
                .IsUnicode(false);
            entity.Property(e => e.法人代表)
                .HasMaxLength(25)
                .IsUnicode(false);
            entity.Property(e => e.海关代码)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.电传代码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.电子邮件)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.电话)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.税号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.简码)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.编码标识)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.英文全称)
                .HasMaxLength(240)
                .IsUnicode(false);
            entity.Property(e => e.英文名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.英文地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.邮编)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<其他付款申请单签审view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("其他付款申请单签审VIEW");

            entity.Property(e => e.一级日期).HasColumnType("datetime");
            entity.Property(e => e.一级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.三级日期).HasColumnType("datetime");
            entity.Property(e => e.三级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.二级日期).HasColumnType("datetime");
            entity.Property(e => e.二级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.五级日期).HasColumnType("datetime");
            entity.Property(e => e.五级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据号码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.四级日期).HasColumnType("datetime");
            entity.Property(e => e.四级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<其他合同条款表>(entity =>
        {
            entity.HasKey(e => e.条款名);

            entity.ToTable("其他合同条款表");

            entity.Property(e => e.条款名)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.条款内容).HasColumnType("text");
        });

        modelBuilder.Entity<其他合同附件>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.合同编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.文件内容).HasColumnType("image");
            entity.Property(e => e.文件名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<其他应付记录>(entity =>
        {
            entity.HasKey(e => e.单据编号);

            entity.ToTable("其他应付记录");

            entity.Property(e => e.单据编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.对账标识)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.结算单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.费用名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<内外销合同view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("内外销合同VIEW");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(2)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(40)
                .IsUnicode(false);
        });

        modelBuilder.Entity<内外销合同明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("内外销合同明细VIEW");

            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.挂钩)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.是否分批装运)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.溢短装)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(2)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.花型名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.花型英文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.袋子)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.袋贴数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.装箱箱型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<内销应收款期初余额表>(entity =>
        {
            entity.HasKey(e => new { e.所属公司, e.年月, e.客户简称 });

            entity.ToTable("内销应收款期初余额表");

            entity.Property(e => e.所属公司)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.年月)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.期初余额).HasColumnType("money");
        });

        modelBuilder.Entity<出库单>(entity =>
        {
            entity.HasKey(e => e.出库单号);

            entity.ToTable("出库单");

            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.仓库)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.入库单号)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.出货日期).HasColumnType("datetime");
            entity.Property(e => e.单据状态)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.单据类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.审核ok).HasColumnName("审核OK");
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.生产订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<出库单20161129>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.仓库)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.入库单号)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.出货日期).HasColumnType("datetime");
            entity.Property(e => e.单据状态)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.审核ok).HasColumnName("审核OK");
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<出库单明细>(entity =>
        {
            entity.HasKey(e => new { e.出库单号, e.序号 });

            entity.ToTable("出库单明细");

            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.FromId).HasColumnName("FromID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品属性分类)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品描述)
                .HasMaxLength(2000)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.出库价类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.出货平台)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装重量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单件重量)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.单据状态)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.去向工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.去向订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.唛头)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.对账标识)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量).HasComment("出库数量(含次品)");
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.来源单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.来源序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.来源类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.现布米数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.现布门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.绑定产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.结算数量).HasComment("结算数量=数量*码尺");
            entity.Property(e => e.网购产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.花型朝向)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.计价方式)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<出库单明细20161129>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.FromId).HasColumnName("FromID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品属性分类)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品描述)
                .HasMaxLength(2000)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.出货平台)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单件重量)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.单据状态)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.去向工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.去向订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.对账标识)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.来源单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.来源序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.来源类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.现布米数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.现布门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.绑定产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.网购产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.花型朝向)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.计价方式)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<出库单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("出库单明细View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.仓库名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.单据状态)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.单据类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.去向工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.去向订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.生产订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<半成品出库单明细结余view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("半成品出库单明细结余VIEW");

            entity.Property(e => e.Ckuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("CKUUID");
            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("HTMXUUID");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.唛头)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外发工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<半成品检验报告>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("半成品检验报告");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.半成品)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.提交对象)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.检验员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<半成品检验报告明细>(entity =>
        {
            entity.HasKey(e => new { e.Uuid, e.序号 });

            entity.ToTable("半成品检验报告明细");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.序号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.产品尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.检验日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.问题点)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<单据权限表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主表限制字段).HasColumnType("text");
            entity.Property(e => e.人员类型)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.单据名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.窗体类别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.表格限制字段).HasColumnType("text");
            entity.Property(e => e.隐藏控件列表).HasColumnType("text");
        });

        modelBuilder.Entity<单证列表>(entity =>
        {
            entity.HasKey(e => e.控件名称);

            entity.ToTable("单证列表");

            entity.Property(e => e.控件名称).HasMaxLength(50);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.单证文件名).HasMaxLength(100);
            entity.Property(e => e.单证标题).HasMaxLength(50);
        });

        modelBuilder.Entity<厂家价格>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.价格日期).HasColumnType("datetime");
            entity.Property(e => e.厂家价格1).HasColumnName("厂家价格");
            entity.Property(e => e.厂家名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.美元价格).HasColumnType("money");
        });

        modelBuilder.Entity<发柬埔寨出货单>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("发柬埔寨出货单");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.件数单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.净重)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("净重");
            entity.Property(e => e.发货方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.可编辑人员)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.外形尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.实际出货数量米公斤支个)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("实际出货数量(米/公斤/支/个)");
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.描述)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("描述");
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量箱卷)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("数量(箱/卷)");
            entity.Property(e => e.文件名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.新建部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料颜色)
                .HasMaxLength(150)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发票记录>(entity =>
        {
            entity.HasKey(e => e.流水号);

            entity.ToTable("发票记录");

            entity.Property(e => e.流水号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单日期).HasColumnType("datetime");
            entity.Property(e => e.发票号码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开票单位)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.开票品名)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.开票日期).HasColumnType("datetime");
            entity.Property(e => e.收票人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发票费用明细>(entity =>
        {
            entity.HasKey(e => new { e.发票号, e.序号 });

            entity.ToTable("发票费用明细");

            entity.Property(e => e.发票号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.花型图片).HasColumnType("image");
            entity.Property(e => e.花型颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.货代名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.费用名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发票费用明细汇总view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("发票费用明细汇总View");

            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发票费用汇总view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("发票费用汇总View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("smalldatetime");
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.成交条件)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.货代名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.输入状态)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发票金额汇总view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("发票金额汇总View");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("smalldatetime");
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.报关品名).HasColumnType("text");
            entity.Property(e => e.订单号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发货单>(entity =>
        {
            entity.ToTable("发货单");
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.出货日期).HasColumnType("datetime");
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收货地址)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发货单明细>(entity =>
        {
            entity.HasKey(e => new { e.发货单号, e.序号 });

            entity.ToTable("发货单明细");

            entity.Property(e => e.发货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.CellColor)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasComment("导入时单元格的颜色");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.箱号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发货单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("发货单明细View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.出货日期).HasColumnType("datetime");
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发货申请单>(entity =>
        {
            entity.HasKey(e => e.申请单号);

            entity.ToTable("发货申请单");

            entity.Property(e => e.申请单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.买方名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.买方简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.卖方简称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.申请人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发货申请单明细>(entity =>
        {
            entity.HasKey(e => new { e.申请单号, e.序号 });

            entity.ToTable("发货申请单明细");

            entity.Property(e => e.申请单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发货申请单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("发货申请单明细VIEW");

            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.买方名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.买方简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.卖方简称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.申请人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发货计划>(entity =>
        {
            entity.HasKey(e => e.计划号);

            entity.ToTable("发货计划");

            entity.Property(e => e.计划号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.买方名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.买方简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发货日期).HasColumnType("datetime");
            entity.Property(e => e.变更备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.备注2).HasColumnType("text");
            entity.Property(e => e.币别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.是否分批装运)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.溢短装)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.装箱箱型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订仓日期).HasColumnType("datetime");
            entity.Property(e => e.订仓状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.销售类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("外销/内销");
            entity.Property(e => e.预计发货日期).HasColumnType("datetime");
            entity.Property(e => e.验货人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.验货日期).HasColumnType("datetime");
            entity.Property(e => e.验货状态)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发货计划明细>(entity =>
        {
            entity.HasKey(e => new { e.计划号, e.序号 });

            entity.ToTable("发货计划明细");

            entity.Property(e => e.计划号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Fhjhuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FHJHuuid");
            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Sku)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户po号)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("客户PO号");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发货计划明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("发货计划明细View");

            entity.Property(e => e.Fhjhuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FHJHuuid");
            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Sku)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.买方名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.买方简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发货日期).HasColumnType("datetime");
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户po号)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("客户PO号");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.计划号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.销售类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发运计划>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<发运计划明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发运方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发运方式更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.增值税发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.开票时间).HasColumnType("datetime");
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.更改人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更改数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
            entity.Property(e => e.验货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<变更记录>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.单据名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.变更人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.变更内容).HasColumnType("text");
            entity.Property(e => e.变更摘要)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.变更日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<周生产计划>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("周生产计划");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.Ctdid).HasColumnName("CTDID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.数量).HasComment("订单数量");
            entity.Property(e => e.更新人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新时间).HasColumnType("datetime");
            entity.Property(e => e.类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("裁剪/缝纫/包装");
            entity.Property(e => e.组别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.结束日期).HasColumnType("datetime");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.起始日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<备妥货通知单>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.仓管员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.其他说明)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.唛头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<备妥货通知单明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发运方式更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.托盘体积)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.托盘号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.托盘材料)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.更改人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更改数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
        });

        modelBuilder.Entity<备料申请表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务主管签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.供应部签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备料申请号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.总经理签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.申请备料原因).HasColumnType("text");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<备料申请表明细>(entity =>
        {
            entity.HasKey(e => new { e.备料申请号, e.序号 });

            entity.ToTable("备料申请表明细");

            entity.Property(e => e.备料申请号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.交期).HasColumnType("datetime");
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.助剂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.特殊工艺)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色或坯布)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<外发加工单>(entity =>
        {
            entity.HasKey(e => e.加工单号);

            entity.ToTable("外发加工单");

            entity.Property(e => e.加工单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.加工单位)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.加工单位简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.加工单位编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外发负责人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.领货日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<外发加工单明细>(entity =>
        {
            entity.HasKey(e => new { e.加工单号, e.序号 });

            entity.ToTable("外发加工单明细");

            entity.Property(e => e.加工单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.做工要求)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.加工内容)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.橡皮条)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.洗标)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.衬)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.计量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.铅线)
                .HasMaxLength(10)
                .IsFixedLength();
        });

        modelBuilder.Entity<外销单证数量余额>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("外销单证数量余额");

            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<外销合同>(entity =>
        {
            entity.HasKey(e => e.合同号);

            entity.ToTable("外销合同");

            entity.HasIndex(e => new { e.合同号, e.客户编号, e.客户简称, e.客户订单号, e.运输方式 }, "IX_外销合同");

            entity.Property(e => e.合同号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Fob合计金额).HasColumnName("FOB合计金额");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.业务提示).HasColumnType("text");
            entity.Property(e => e.中间银行名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.中间银行帐号)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.中间银行编号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.主管意见).HasColumnType("text");
            entity.Property(e => e.主管日期).HasColumnType("datetime");
            entity.Property(e => e.主管签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.付款方式)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.付款说明)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.代理公司)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.价格条款)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.保险方)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.保险比例)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.到港日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.制单员部门)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.受益人)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外币币别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.天数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批经理)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.审批领导)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户传真)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.总经理意见).HasColumnType("text");
            entity.Property(e => e.总经理日期).HasColumnType("datetime");
            entity.Property(e => e.总经理签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.手册号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.打印内容).HasColumnType("text");
            entity.Property(e => e.报价单号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.收款日期)
                .HasComment("记录最后一次收款日期")
                .HasColumnType("datetime");
            entity.Property(e => e.收款金额).HasColumnType("money");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.是否分批装运)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.有效期止).HasColumnType("datetime");
            entity.Property(e => e.有效期起).HasColumnType("datetime");
            entity.Property(e => e.本公司名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.本公司开户行)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.溢短装)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.特色)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.电子邮件)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.目的港口)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.船唛).HasColumnType("text");
            entity.Property(e => e.补充条款).HasColumnType("text");
            entity.Property(e => e.装箱方式)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.装箱箱型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.装船时间).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.贸易方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.起运港口)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.运输方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.部门名称)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.销售毛利).HasColumnType("decimal(18, 2)");
            entity.Property(e => e.险种)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<外销合同明细>(entity =>
        {
            entity.ToTable("外销合同明细");
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => new { e.合同号, e.产品编号 }, "IX_外销合同明细");

            entity.HasIndex(e => new { e.合同号, e.Id }, "IX_外销合同明细_1");

            entity.HasIndex(e => new { e.合同号, e.厂家编号 }, "IX_外销合同明细_2");

            entity.Property(e => e.Fob单价).HasColumnName("FOB单价");
            entity.Property(e => e.Fob金额).HasColumnName("FOB金额");
            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.一级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.二级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.件数单位)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.制版)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包缸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.历史价格)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户询价单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.报价单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.报价单号id).HasColumnName("报价单号ID");
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.数量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.目标采购价).HasColumnType("money");
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.类别)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.类型2)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.花型名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.门幅)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<外销合同明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("外销合同明细VIEW");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.价格条款)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.外币币别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.数量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.目的港口)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.装船时间).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单品名)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.运输方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<外销采购余额>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("外销采购余额");

            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(15)
                .IsUnicode(false);
        });

        modelBuilder.Entity<完工单>(entity =>
        {
            entity.HasKey(e => e.完工单号);

            entity.ToTable("完工单");

            entity.Property(e => e.完工单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<完工单明细>(entity =>
        {
            entity.HasKey(e => new { e.完工单号, e.序号 });

            entity.ToTable("完工单明细");

            entity.Property(e => e.完工单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.完工人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.完工部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工价来源)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.手工序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.来源工价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.来源序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.统计品名)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<完工工序汇总表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.关键字)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.关键字2)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.标志)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.统计品名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<定制订单>(entity =>
        {
            entity.HasKey(e => e.定制订单号);

            entity.ToTable("定制订单");

            entity.Property(e => e.定制订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下单人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(130)
                .IsUnicode(false);
            entity.Property(e => e.产品尺寸)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.公司抬头)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.发货日期).HasColumnType("datetime");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.总数量)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<定制订单明细>(entity =>
        {
            entity.HasKey(e => new { e.定制订单号, e.序号 });

            entity.ToTable("定制订单明细");

            entity.Property(e => e.定制订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.做工要求)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.包装要求)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.成品尺寸)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.花型图片).HasColumnType("image");
            entity.Property(e => e.裁剪尺寸)
                .HasMaxLength(180)
                .IsUnicode(false);
        });

        modelBuilder.Entity<实际发运清单>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<实际发运清单明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发运方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发运方式更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.增值税发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.开票时间).HasColumnType("datetime");
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.更改人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更改数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
        });

        modelBuilder.Entity<客供出货通知单>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.导入文件名)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.库存库位)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.库存数量).HasComment("实时计算");
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.补货数量).HasComment("实时计算");
            entity.Property(e => e.补货订单)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.货品名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.货品编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<客户发件箱>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主体).HasColumnType("image");
            entity.Property(e => e.主题)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发件人名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.发件人地址)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发送日期).HasColumnType("datetime");
            entity.Property(e => e.抄送人地址)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.收件人地址)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.状态)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.附件).HasColumnType("image");
        });

        modelBuilder.Entity<客户工厂询价明细>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("客户工厂询价明细");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户询价id).HasColumnName("客户询价ID");
            entity.Property(e => e.客户询价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.工厂询价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.询价日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<客户工厂询报价列表>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("客户工厂询报价列表");

            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<客户开发跟踪记录表>(entity =>
        {
            entity.HasKey(e => e.客户id);

            entity.ToTable("客户开发跟踪记录表");

            entity.Property(e => e.客户id)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("客户ID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.三次回访时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.三次回访记录).HasColumnType("text");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.二次回访时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.二次回访记录).HasColumnType("text");
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户国家)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户地址)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.客户来源)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户销售平台)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户销售规模)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户首次接触描述).HasColumnType("text");
            entity.Property(e => e.意向产品)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.成交难点)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.报价情况)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.样品情况)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.跟踪备注).HasColumnType("text");
            entity.Property(e => e.邮箱微信)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.首次拜访时间)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<客户收件箱>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主体).HasColumnType("image");
            entity.Property(e => e.主题)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发件人地址)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.对方日期).HasColumnType("datetime");
            entity.Property(e => e.接收日期).HasColumnType("datetime");
            entity.Property(e => e.收件人地址)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.状态)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.附件).HasColumnType("image");
        });

        modelBuilder.Entity<客户表>(entity =>
        {
            entity.HasKey(e => e.客户编号);

            entity.ToTable("客户表");

            entity.HasIndex(e => e.客户简称, "IX_客户表_KHJC").IsUnique();

            entity.HasIndex(e => new { e.删除, e.客户名称 }, "IX_客户表_KHMC").IsUnique();

            entity.Property(e => e.客户编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.使用部门)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.公司印章).HasColumnType("image");
            entity.Property(e => e.到付帐号)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.到付帐号2)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.到付帐号3)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.到付帐号4)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.单证金额).HasColumnType("money");
            entity.Property(e => e.国别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.城市)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.声母)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外销合同金额).HasColumnType("money");
            entity.Property(e => e.委托代理人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户产品).HasColumnType("text");
            entity.Property(e => e.客户传真)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户地址).HasColumnType("text");
            entity.Property(e => e.客户电话)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户网址)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人).HasColumnType("text");
            entity.Property(e => e.客户邮编)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开发人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.开发状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.开户银行)
                .HasMaxLength(254)
                .IsUnicode(false);
            entity.Property(e => e.开证托收行).HasColumnType("text");
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.最新修改日期).HasColumnType("datetime");
            entity.Property(e => e.样品地址).HasColumnType("text");
            entity.Property(e => e.法定代表人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.注册人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.注册部门)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.电子邮件)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.省份)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.移动电话)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.税号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经营类别).HasColumnType("text");
            entity.Property(e => e.经营项目).HasColumnType("text");
            entity.Property(e => e.英文名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.英文地址).HasColumnType("text");
            entity.Property(e => e.采购合同金额).HasColumnType("money");
            entity.Property(e => e.银行帐号)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<客户表备份>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.使用部门)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.到付帐号)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.到付帐号2)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.到付帐号3)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.到付帐号4)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.单证金额).HasColumnType("money");
            entity.Property(e => e.国别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.城市)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.声母)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外销合同金额).HasColumnType("money");
            entity.Property(e => e.委托代理人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户传真)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户地址).HasColumnType("text");
            entity.Property(e => e.客户电话)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户网址)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人).HasColumnType("text");
            entity.Property(e => e.客户邮编)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开发人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.开发状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.开户银行)
                .HasMaxLength(254)
                .IsUnicode(false);
            entity.Property(e => e.开证托收行).HasColumnType("text");
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.最新修改日期).HasColumnType("datetime");
            entity.Property(e => e.样品地址).HasColumnType("text");
            entity.Property(e => e.法定代表人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.注册人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.注册部门)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.电子邮件)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.省份)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.移动电话)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.经营类别).HasColumnType("text");
            entity.Property(e => e.经营项目).HasColumnType("text");
            entity.Property(e => e.英文名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.英文地址).HasColumnType("text");
            entity.Property(e => e.采购合同金额).HasColumnType("money");
            entity.Property(e => e.银行帐号)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<客户询价单>(entity =>
        {
            entity.HasKey(e => e.询价单号);

            entity.ToTable("客户询价单");

            entity.Property(e => e.询价单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.价格条款)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.单位抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.合计金额).HasColumnType("money");
            entity.Property(e => e.国别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.询价日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<客户询价单明细>(entity =>
        {
            entity.ToTable("客户询价单明细");
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Is录入).HasColumnName("IS录入");
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品包装).HasColumnType("text");
            entity.Property(e => e.产品名称).HasColumnType("text");
            entity.Property(e => e.产品特征).HasColumnType("text");
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格).HasColumnType("text");
            entity.Property(e => e.单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.图片).HasColumnType("image");
            entity.Property(e => e.图片文件)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户询价id).HasColumnName("客户询价ID");
            entity.Property(e => e.工厂询价id).HasColumnName("工厂询价ID");
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.明细币别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.证书).HasColumnType("text");
            entity.Property(e => e.询价单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
        });

        modelBuilder.Entity<客户跟踪表>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("客户跟踪表");

            entity.HasIndex(e => new { e.日期, e.客户简称 }, "IX_客户跟踪表");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下单周期)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.下单累计金额)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.公司网站)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户国别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户等级)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.市场)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开发人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开发人2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开发人3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开发人4)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.成交时间).HasColumnType("text");
            entity.Property(e => e.成交状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.成交订单).HasColumnType("text");
            entity.Property(e => e.成交金额).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.来源)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.联系方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.跟进情况)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.邮箱)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购产品).HasColumnType("text");
        });

        modelBuilder.Entity<客户邮件地址>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.抄送人员).HasColumnType("text");
            entity.Property(e => e.电子邮件)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.邮件联系人)
                .HasMaxLength(40)
                .IsUnicode(false);
        });

        modelBuilder.Entity<属性表>(entity =>
        {
            entity.HasKey(e => e.属性名);

            entity.ToTable("属性表");

            entity.Property(e => e.属性名)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.属性值)
                .HasMaxLength(1000)
                .IsUnicode(false);
            entity.Property(e => e.属性类型)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工价主表>(entity =>
        {
            entity.HasKey(e => e.工价单号);

            entity.ToTable("工价主表");

            entity.Property(e => e.工价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.制单日期).HasColumnType("datetime");
            entity.Property(e => e.最新修改日期).HasColumnType("smalldatetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工价主表view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("工价主表View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.制单日期).HasColumnType("datetime");
            entity.Property(e => e.加工单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.操作人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.最新修改日期).HasColumnType("smalldatetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工价明细表>(entity =>
        {
            entity.HasKey(e => new { e.工价单号, e.序号 });

            entity.ToTable("工价明细表");

            entity.HasIndex(e => new { e.工价单号, e.手工序号 }, "IX_工价明细表").IsUnique();

            entity.Property(e => e.工价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.手工序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.最新修改人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.最新修改日期).HasColumnType("datetime");
            entity.Property(e => e.统计品名)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工价明细表view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("工价明细表View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.手工序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.最新修改人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.最新修改日期).HasColumnType("datetime");
            entity.Property(e => e.统计品名)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工作量统计表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.关键字)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.统计项目)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.项目编号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工厂询价单>(entity =>
        {
            entity.HasKey(e => e.询价单号);

            entity.ToTable("工厂询价单");

            entity.Property(e => e.询价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.价格条款)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.单位抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.城市)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户传真)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户询价单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.询价日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工厂询价单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("工厂询价单VIEW");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.价格有效期)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.价格条款)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.含税)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.含运费)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.询价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.询价日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工厂询价单明细>(entity =>
        {
            entity.HasKey(e => new { e.询价单号, e.序号 });

            entity.ToTable("工厂询价单明细");

            entity.Property(e => e.询价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.价格有效期)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.含税)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.含运费)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户询价id).HasColumnName("客户询价ID");
            entity.Property(e => e.客户询价单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工资表主表>(entity =>
        {
            entity.HasKey(e => e.工资单号);

            entity.ToTable("工资表主表");

            entity.Property(e => e.工资单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.实发工资总额).HasColumnType("money");
            entity.Property(e => e.应付工资总额).HasColumnType("money");
            entity.Property(e => e.开始日期).HasColumnType("datetime");
            entity.Property(e => e.生成日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.终止日期).HasColumnType("datetime");
            entity.Property(e => e.计件工资总额).HasColumnType("money");
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工资表主表2016>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工资单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.应付工资总额).HasColumnType("money");
            entity.Property(e => e.开始日期).HasColumnType("datetime");
            entity.Property(e => e.生成日期).HasColumnType("datetime");
            entity.Property(e => e.终止日期).HasColumnType("datetime");
            entity.Property(e => e.计件工资总额).HasColumnType("money");
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工资表主表行政>(entity =>
        {
            entity.HasKey(e => e.工资单号);

            entity.ToTable("工资表主表_行政");

            entity.Property(e => e.工资单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.实发工资总额).HasColumnType("money");
            entity.Property(e => e.应付工资总额).HasColumnType("money");
            entity.Property(e => e.开始日期).HasColumnType("datetime");
            entity.Property(e => e.生成日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.终止日期).HasColumnType("datetime");
            entity.Property(e => e.计件工资总额).HasColumnType("money");
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工资表明细>(entity =>
        {
            entity.HasKey(e => new { e.工资单号, e.所属部门, e.姓名 });

            entity.ToTable("工资表明细");

            entity.Property(e => e.工资单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.所属部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.姓名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.个税).HasComment("0.00");
            entity.Property(e => e.住宿补贴).HasComment("0.00");
            entity.Property(e => e.全勤奖).HasComment("0.00");
            entity.Property(e => e.其他扣款).HasComment("0.00");
            entity.Property(e => e.出勤天数).HasComment("0");
            entity.Property(e => e.出差天数).HasComment("0");
            entity.Property(e => e.出差补贴).HasComment("0.00");
            entity.Property(e => e.加班天数).HasComment("0");
            entity.Property(e => e.加班工资).HasComment("0.00");
            entity.Property(e => e.加班补贴).HasComment("0.00");
            entity.Property(e => e.基本工资).HasComment("0.00");
            entity.Property(e => e.夜餐天数).HasComment("0");
            entity.Property(e => e.夜餐补贴).HasComment("0.00");
            entity.Property(e => e.实发工资).HasComment("0.00");
            entity.Property(e => e.岗位津贴).HasComment("0.00");
            entity.Property(e => e.工伤天数).HasComment("0");
            entity.Property(e => e.工伤补贴).HasComment("0.00");
            entity.Property(e => e.带班费).HasComment("0.00");
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false)
                .HasComment("显示序号");
            entity.Property(e => e.应付工资).HasComment("0.00");
            entity.Property(e => e.旷工金额).HasComment("0.00");
            entity.Property(e => e.未打卡).HasComment("0.00");
            entity.Property(e => e.水电费).HasComment("0.00");
            entity.Property(e => e.社保).HasComment("0.00");
            entity.Property(e => e.补上月).HasComment("0.00");
            entity.Property(e => e.补卡费).HasComment("0.00");
            entity.Property(e => e.计件工资).HasComment("0.00");
            entity.Property(e => e.车票).HasComment("0.00");
            entity.Property(e => e.车票代扣).HasComment("0.00");
            entity.Property(e => e.餐费补贴).HasComment("0.00");
            entity.Property(e => e.高温补贴).HasComment("0.00");
        });

        modelBuilder.Entity<工资表明细2016>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.姓名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工资单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.部门)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<工资表明细行政>(entity =>
        {
            entity.HasKey(e => new { e.工资单号, e.所属部门, e.姓名 });

            entity.ToTable("工资表明细_行政");

            entity.Property(e => e.工资单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.所属部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.姓名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.个税).HasComment("0.00");
            entity.Property(e => e.住宿补贴).HasComment("0.00");
            entity.Property(e => e.全勤奖).HasComment("0.00");
            entity.Property(e => e.其他扣款).HasComment("0.00");
            entity.Property(e => e.出勤天数).HasComment("0");
            entity.Property(e => e.出差天数).HasComment("0");
            entity.Property(e => e.出差补贴).HasComment("0.00");
            entity.Property(e => e.加班天数).HasComment("0");
            entity.Property(e => e.加班工资).HasComment("0.00");
            entity.Property(e => e.加班补贴).HasComment("0.00");
            entity.Property(e => e.基本工资).HasComment("0.00");
            entity.Property(e => e.夜餐天数).HasComment("0");
            entity.Property(e => e.夜餐补贴).HasComment("0.00");
            entity.Property(e => e.实发工资).HasComment("0.00");
            entity.Property(e => e.岗位津贴).HasComment("0.00");
            entity.Property(e => e.工伤天数).HasComment("0");
            entity.Property(e => e.工伤补贴).HasComment("0.00");
            entity.Property(e => e.带班费).HasComment("0.00");
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false)
                .HasComment("显示序号");
            entity.Property(e => e.应付工资).HasComment("0.00");
            entity.Property(e => e.旷工金额).HasComment("0.00");
            entity.Property(e => e.未打卡).HasComment("0.00");
            entity.Property(e => e.水电费).HasComment("0.00");
            entity.Property(e => e.社保).HasComment("0.00");
            entity.Property(e => e.补上月).HasComment("0.00");
            entity.Property(e => e.补卡费).HasComment("0.00");
            entity.Property(e => e.车票).HasComment("0.00");
            entity.Property(e => e.车票代扣).HasComment("0.00");
            entity.Property(e => e.餐费补贴).HasComment("0.00");
            entity.Property(e => e.高温补贴).HasComment("0.00");
        });

        modelBuilder.Entity<库存余额表>(entity =>
        {
            entity.HasKey(e => new { e.年月, e.产品编号 });

            entity.ToTable("库存余额表");

            entity.Property(e => e.年月)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
        });

        modelBuilder.Entity<库存余额表160921bak>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品编号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.年月)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<库存余额表aaa>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
        });

        modelBuilder.Entity<库存汇总表>(entity =>
        {
            entity.HasKey(e => e.标识码);

            entity.ToTable("库存汇总表");

            entity.Property(e => e.标识码)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.仓库)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.码尺)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<库存流水表view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("库存流水表View");

            entity.Property(e => e.Mxid).HasColumnName("MXID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.仓库)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.入库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.出库单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.类型)
                .HasMaxLength(2)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<库存结余view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("库存结余View");

            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.库存结余).HasColumnType("decimal(18, 2)");
            entity.Property(e => e.结余匹数).HasColumnType("decimal(18, 2)");
            entity.Property(e => e.结余重量).HasColumnType("decimal(18, 2)");
        });

        modelBuilder.Entity<应付帐款期初余额表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.工厂简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.已付金额).HasColumnType("money");
            entity.Property(e => e.年月)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.应付金额).HasColumnType("money");
            entity.Property(e => e.开票未付).HasColumnType("money");
            entity.Property(e => e.所属公司)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.期初余额).HasColumnType("money");
            entity.Property(e => e.期初未开票金额).HasColumnType("money");
            entity.Property(e => e.期末余额).HasColumnType("money");
            entity.Property(e => e.期末未开票金额).HasColumnType("money");
            entity.Property(e => e.本期已开票金额).HasColumnType("money");
        });

        modelBuilder.Entity<应付帐款期初余额表bak>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.工厂简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.已付金额).HasColumnType("money");
            entity.Property(e => e.年月)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.应付金额).HasColumnType("money");
            entity.Property(e => e.开票未付).HasColumnType("money");
            entity.Property(e => e.所属公司)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.期初余额).HasColumnType("money");
            entity.Property(e => e.期初未开票金额).HasColumnType("money");
            entity.Property(e => e.期末余额).HasColumnType("money");
            entity.Property(e => e.期末未开票金额).HasColumnType("money");
            entity.Property(e => e.本期已开票金额).HasColumnType("money");
        });

        modelBuilder.Entity<开票原始单据明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.凭证号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.增殖税发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.开票日期).HasColumnType("datetime");
            entity.Property(e => e.开票通知号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.说明)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<开票记录>(entity =>
        {
            entity.HasKey(e => e.单据编号);

            entity.ToTable("开票记录");

            entity.Property(e => e.单据编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.发票号码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.对账标识)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.开票单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.开票品名)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.开票日期).HasColumnType("datetime");
            entity.Property(e => e.开票申请号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.结算单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<开票通知>(entity =>
        {
            entity.HasKey(e => e.开票通知号);

            entity.ToTable("开票通知");

            entity.Property(e => e.开票通知号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.制单员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.工厂电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开票备注).HasColumnType("text");
            entity.Property(e => e.开票抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.总经理意见).HasColumnType("text");
            entity.Property(e => e.总经理日期).HasColumnType("datetime");
            entity.Property(e => e.总经理签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收汇差额).HasColumnType("money");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.特别备注).HasColumnType("text");
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.邮寄地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<开票通知明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.处理意见)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.工厂名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.开票通知号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.报关发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.核销单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
        });

        modelBuilder.Entity<快递单>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.到付帐号)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.寄件人vat号)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("寄件人VAT号");
            entity.Property(e => e.寄件人传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.寄件人公司名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.寄件人国家)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.寄件人地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.寄件人城市)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.寄件人姓名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.寄件人州省)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.寄件人帐号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.寄件人电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.寄件人电邮)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.寄件人联邦帐号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.寄件人邮编)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.快递公司)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.快递单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.总金额).HasColumnType("money");
            entity.Property(e => e.提单号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.收件人vat号)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("收件人VAT号");
            entity.Property(e => e.收件人传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件人公司名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.收件人国家)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件人地址).HasColumnType("text");
            entity.Property(e => e.收件人城市)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.收件人姓名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件人州省)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.收件人电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件人电邮)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件人编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.收件人邮编)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流水号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货物说明)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(40)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.部门编号)
                .HasMaxLength(10)
                .IsUnicode(false)
                .IsFixedLength();
        });

        modelBuilder.Entity<成品入库单明细结余view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("成品入库单明细结余VIEW");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Rkuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("RKUUID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.单据号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.存放区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(250)
                .IsUnicode(false);
        });

        modelBuilder.Entity<成品条码库位库存view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("成品条码库位库存VIEW");

            entity.Property(e => e.库位名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<打印任务>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主键名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.号码)
                .HasMaxLength(1000)
                .IsUnicode(false);
            entity.Property(e => e.时间).HasColumnType("datetime");
            entity.Property(e => e.机器名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.用户)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<打印报表列表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主键名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.报表列表)
                .HasMaxLength(500)
                .IsUnicode(false);
        });

        modelBuilder.Entity<打样表>(entity =>
        {
            entity.HasKey(e => e.打样计划号);

            entity.ToTable("打样表");

            entity.Property(e => e.打样计划号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.A要求)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.B要求)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.中)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.交期)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.价格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.传真)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.使用人员)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.其他)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.出样数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.加工方法)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.包边料或中绵).HasColumnType("image");
            entity.Property(e => e.包边料或中绵注释)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.地址)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.定额)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.审批人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.寄样时间).HasColumnType("datetime");
            entity.Property(e => e.手机)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.打样人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.打样数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.担当名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.担当编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.电话)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.联系人)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.表)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.表面料).HasColumnType("image");
            entity.Property(e => e.表面料注释)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.要求出样时间).HasColumnType("datetime");
            entity.Property(e => e.设计图).HasColumnType("image");
            entity.Property(e => e.设计图注释)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.起订量)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.里)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.里子料).HasColumnType("image");
            entity.Property(e => e.里子料注释)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.面料工厂)
                .HasMaxLength(150)
                .IsUnicode(false);
        });

        modelBuilder.Entity<报价单>(entity =>
        {
            entity.HasKey(e => e.报价单号);

            entity.ToTable("报价单");

            entity.Property(e => e.报价单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.中间银行名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.中间银行帐号)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.中间银行编号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.主管意见).HasColumnType("text");
            entity.Property(e => e.主管日期).HasColumnType("datetime");
            entity.Property(e => e.主管签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.代理公司)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.价格条款)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.保险方)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.保险比例)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.包装方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.受益人)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.外币币别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.天数)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.审批经理)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户传真)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.录入员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.总经理意见).HasColumnType("text");
            entity.Property(e => e.总经理日期).HasColumnType("datetime");
            entity.Property(e => e.总经理签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.手册号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.报价人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.收汇方式)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.收汇说明)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.本公司名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.本公司开户行)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.电子邮件)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.目的港口)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.船唛).HasColumnType("text");
            entity.Property(e => e.补充条款).HasColumnType("text");
            entity.Property(e => e.装箱方式)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.装船时间).HasColumnType("smalldatetime");
            entity.Property(e => e.贸易方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.起运港口)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.险种)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<报价单明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Oem号)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("OEM号");
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.件数单位)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.价格条件)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.做工要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.功率)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.包装要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.厂家号1)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号2)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号3)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.参考图片).HasColumnType("image");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户商品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户询价id).HasColumnName("客户询价ID");
            entity.Property(e => e.序号)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.报价人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.报价单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.报价有效期).HasColumnType("datetime");
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.数量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.特征)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.电压)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类别)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.类型2)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.系列)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.花型英文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.认证)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.询价单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.面料要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<报价单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("报价单明细View");

            entity.Property(e => e.BjdId).HasColumnName("BjdID");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.价格条件)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.做工要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.包装要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.外币币别)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户商品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.录入员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.报价人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.报价单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.报价部门)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类别)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.花型名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.花型英文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.面料要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<报价成本>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.出口报价).HasColumnType("money");
            entity.Property(e => e.合计成本).HasColumnType("money");
            entity.Property(e => e.录入日期).HasColumnType("datetime");
            entity.Property(e => e.料工金额).HasColumnType("money");
            entity.Property(e => e.物料编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.销售费用).HasColumnType("money");
            entity.Property(e => e.间接费用).HasColumnType("money");
        });

        modelBuilder.Entity<报价成本明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.具体名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("money");
            entity.Property(e => e.大类)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.总金额).HasColumnType("money");
            entity.Property(e => e.物料编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.细类)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.计量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.项目)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<报价档案>(entity =>
        {
            entity.HasKey(e => e.报价单号);

            entity.ToTable("报价档案");

            entity.Property(e => e.报价单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务录入日期).HasColumnType("datetime");
            entity.Property(e => e.国别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.报价产品)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.采购人员)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.采购可报价人员).HasColumnType("text");
            entity.Property(e => e.采购最新报价日期).HasColumnType("datetime");
            entity.Property(e => e.采购部门)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<报关退税差额汇总表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Mx1id).HasColumnName("MX1ID");
            entity.Property(e => e.Mx2id).HasColumnName("MX2ID");
            entity.Property(e => e.产品规格)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("datetime");
            entity.Property(e => e.合同号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.处理意见)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<报关退税差额表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Mx1id).HasColumnName("MX1ID");
            entity.Property(e => e.Mx2id).HasColumnName("MX2ID");
            entity.Property(e => e.产品规格)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.处理意见)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<报表列表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.报表sql)
                .HasColumnType("text")
                .HasColumnName("报表SQL");
            entity.Property(e => e.报表主键)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.报表内容).HasColumnType("image");
            entity.Property(e => e.报表标题)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.文件日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<报销申请签审view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("报销申请签审VIEW");

            entity.Property(e => e.一级日期).HasColumnType("datetime");
            entity.Property(e => e.一级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.三级日期).HasColumnType("datetime");
            entity.Property(e => e.三级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.二级日期).HasColumnType("datetime");
            entity.Property(e => e.二级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.五级日期).HasColumnType("datetime");
            entity.Property(e => e.五级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据号码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.四级日期).HasColumnType("datetime");
            entity.Property(e => e.四级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<拣货订单商品明细>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("拣货订单商品明细");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Email)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("E-mail");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.交易号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.其他折扣)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单价)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.商品条形码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商家备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.商店名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.图案)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.均摊金额)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户留言)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.尺码代码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.尺码名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.快递方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.手机号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拣货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.支付方式)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.收货人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.标准价)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.物流单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.用户昵称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.订单编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货架)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.运费)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.邮编)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色代码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色名称)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("颜色名称");
        });

        modelBuilder.Entity<提醒消息>(entity =>
        {
            entity.HasKey(e => e.编号);

            entity.ToTable("提醒消息");

            entity.Property(e => e.编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主题)
                .HasMaxLength(220)
                .IsUnicode(false);
            entity.Property(e => e.创建人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.创建日期).HasColumnType("datetime");
            entity.Property(e => e.完成)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.循环模式)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.提醒对象)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.提醒日期).HasColumnType("datetime");
            entity.Property(e => e.状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.结束日期).HasColumnType("datetime");
            entity.Property(e => e.详细描述).HasColumnType("text");
        });

        modelBuilder.Entity<提醒设置>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.关键字段)
                .HasMaxLength(40)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.提醒信息).HasColumnType("text");
            entity.Property(e => e.提醒栏目)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期字段)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编号).ValueGeneratedNever();
            entity.Property(e => e.表名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门关联表)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<操作日志>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.号码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.操作)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.操作员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.表)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.计算机)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<收付款记录view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("收付款记录View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.单据编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.摘要)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.款项类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.结算单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.账户抬头)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.账目类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
            entity.Property(e => e.银行名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<收款订单明细>(entity =>
        {
            entity.HasKey(e => new { e.收款编号, e.序号 });

            entity.ToTable("收款订单明细");

            entity.Property(e => e.收款编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.摘要)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
        });

        modelBuilder.Entity<收款记录>(entity =>
        {
            entity.HasKey(e => e.收款编号);

            entity.ToTable("收款记录");

            entity.Property(e => e.收款编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.付款人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.凭证号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.摘要)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.收款人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.收款方式)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.收款银行)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.有否单据)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.款项类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.结汇编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.结算单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.账目类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
        });

        modelBuilder.Entity<明细数据一>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Dk)
                .HasColumnType("money")
                .HasColumnName("DK");
            entity.Property(e => e.Et)
                .HasColumnType("money")
                .HasColumnName("ET");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Oem号)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("OEM号");
            entity.Property(e => e.Vatno)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("VATNo");
            entity.Property(e => e.Vat财务审核).HasColumnName("VAT财务审核");
            entity.Property(e => e.一级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.二级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.件数单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.催开vat).HasColumnName("催开VAT");
            entity.Property(e => e.入库单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.功率)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装方式).HasMaxLength(50);
            entity.Property(e => e.厂家号1)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号2)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号3)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发运方式更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.唛头).HasColumnType("text");
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.处理意见)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.数量单位).HasMaxLength(40);
            entity.Property(e => e.更改人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更改数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.核销单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.格式品名).HasColumnType("ntext");
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.特征).HasColumnType("text");
            entity.Property(e => e.申报要素)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.电压)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.箱号).HasMaxLength(50);
            entity.Property(e => e.类别)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.系列)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.认证)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.财务审核人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.货号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.采购id).HasColumnName("采购ID");
            entity.Property(e => e.项号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<明细数据一view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("明细数据一VIEW");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.件数单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("smalldatetime");
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.币制)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.成交条件)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.提单日期).HasColumnType("datetime");
            entity.Property(e => e.数量单位).HasMaxLength(40);
            entity.Property(e => e.目的港).HasMaxLength(50);
            entity.Property(e => e.箱号).HasMaxLength(50);
            entity.Property(e => e.装运期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.货代名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.贸易国别)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<明细数据三>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Dk)
                .HasColumnType("money")
                .HasColumnName("DK");
            entity.Property(e => e.Et)
                .HasColumnType("money")
                .HasColumnName("ET");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Oem号)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("OEM号");
            entity.Property(e => e.Vatno)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("VATNo");
            entity.Property(e => e.Vat财务审核).HasColumnName("VAT财务审核");
            entity.Property(e => e.一级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.二级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.件数单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.催开vat).HasColumnName("催开VAT");
            entity.Property(e => e.入库单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.功率)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装方式).HasMaxLength(50);
            entity.Property(e => e.厂家号1)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号2)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号3)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发运方式更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.唛头).HasColumnType("text");
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.处理意见)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.数量单位).HasMaxLength(40);
            entity.Property(e => e.更改人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更改数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.核销单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.格式品名).HasColumnType("ntext");
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.特征).HasColumnType("text");
            entity.Property(e => e.申报要素)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.电压)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.箱号).HasMaxLength(50);
            entity.Property(e => e.类别)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.系列)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.认证)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.财务审核人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.货号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.采购id).HasColumnName("采购ID");
            entity.Property(e => e.项号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<明细数据二>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Dk)
                .HasColumnType("money")
                .HasColumnName("DK");
            entity.Property(e => e.Et)
                .HasColumnType("money")
                .HasColumnName("ET");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Oem号)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("OEM号");
            entity.Property(e => e.Vatno)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("VATNo");
            entity.Property(e => e.Vat财务审核).HasColumnName("VAT财务审核");
            entity.Property(e => e.一级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.二级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.件数单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.催开vat).HasColumnName("催开VAT");
            entity.Property(e => e.入库单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.功率)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装方式).HasMaxLength(50);
            entity.Property(e => e.厂家号1)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号2)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号3)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发运方式更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.唛头).HasColumnType("text");
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.处理意见)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.报关发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.数量单位).HasMaxLength(40);
            entity.Property(e => e.更改人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更改数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.核销单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.格式品名).HasColumnType("ntext");
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.特征).HasColumnType("text");
            entity.Property(e => e.申报要素)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.电压)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.箱号).HasMaxLength(50);
            entity.Property(e => e.类别)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.系列)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.认证)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.财务审核人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.货号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.采购id).HasColumnName("采购ID");
            entity.Property(e => e.项号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<明细数据二view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("明细数据二VIEW");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.件数单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("smalldatetime");
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.币制)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.成交条件)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.提单日期).HasColumnType("datetime");
            entity.Property(e => e.数量单位).HasMaxLength(40);
            entity.Property(e => e.目的港).HasMaxLength(50);
            entity.Property(e => e.箱号).HasMaxLength(50);
            entity.Property(e => e.装运期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.货代名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.贸易国别)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<明细数据五>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.处理意见)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.托盘体积)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.托盘号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.托盘材料)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.报关发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.核销单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.箱号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<明细数据四>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.处理意见)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.托盘体积)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.托盘号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.托盘材料)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.箱号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<查询条件自定义>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.字段名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.操作符)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.条件组合方式)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.查询值)
                .HasMaxLength(200)
                .IsUnicode(false);
        });

        modelBuilder.Entity<柬埔寨面料计划>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => new { e.面料名称, e.颜色 }, "IX_柬埔寨面料计划_面料名称");

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.导入批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新人).HasColumnType("datetime");
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.计划数).HasColumnType("money");
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<柬埔寨面料计划导入日志>(entity =>
        {
            entity.HasKey(e => e.导入批次号);

            entity.ToTable("柬埔寨面料计划导入日志");

            entity.Property(e => e.导入批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.导入人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.文件内容).HasColumnType("image");
            entity.Property(e => e.文件名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.文件路径)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<柬埔寨面料顺序view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("柬埔寨面料顺序View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.面料名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<柬埔寨面料颜色idview>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("柬埔寨面料颜色IDView");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.面料名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<样品开发单>(entity =>
        {
            entity.HasKey(e => e.开发单号);

            entity.ToTable("样品开发单");

            entity.Property(e => e.开发单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.工厂列表)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.打样类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<样品开发单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("样品开发单View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.MxId).HasColumnName("MxID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.定单号)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开发单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.打样制版费)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.打样类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.材质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.样品类型)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.样品需要米数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.目标开发完成时间).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.要求完成时间)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.订单号)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.起订量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<样品开发单明细>(entity =>
        {
            entity.HasKey(e => new { e.开发单号, e.序号 });

            entity.ToTable("样品开发单明细");

            entity.Property(e => e.开发单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品图片).HasColumnType("image");
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.定单号)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.打样制版费)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.样品类型)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.样品需要米数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.目标开发完成时间).HasColumnType("datetime");
            entity.Property(e => e.要求完成时间)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.订单号)
                .HasMaxLength(10)
                .IsFixedLength();
            entity.Property(e => e.起订量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<样品明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.供应商)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("money");
            entity.Property(e => e.厂家名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.图片).HasColumnType("image");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.序号)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.样品单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
            entity.Property(e => e.金额).HasColumnType("money");
        });

        modelBuilder.Entity<样品明细b>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("money");
            entity.Property(e => e.图片).HasColumnType("image");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.数量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.邮寄单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
        });

        modelBuilder.Entity<样品表>(entity =>
        {
            entity.HasKey(e => e.样品单号);

            entity.ToTable("样品表");

            entity.Property(e => e.样品单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Usd费用).HasColumnName("USD费用");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.件数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.体积)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.公司抬头)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.到付帐号)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.城市)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.客户地址).HasColumnType("text");
            entity.Property(e => e.客户电话)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户邮编)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.录入员)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.总重量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.描述).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.省份)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.确认人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.确认日期).HasColumnType("datetime");
            entity.Property(e => e.类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.联系电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货物类型)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.邮寄公司)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.邮寄单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<样品表b>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.寄件人公司)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.寄件人名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.寄件人国家)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.寄件人地址).HasColumnType("text");
            entity.Property(e => e.寄件人城市)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.寄件人电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.寄件人邮编)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.录入员)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.描述).HasColumnType("text");
            entity.Property(e => e.收件人公司)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.收件人名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.收件人国家)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.收件人地址).HasColumnType("text");
            entity.Property(e => e.收件人城市)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.收件人电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件人邮编)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.收寄类型)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.确认人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.确认日期).HasColumnType("datetime");
            entity.Property(e => e.邮寄公司)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.邮寄单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<核价单字段>(entity =>
        {
            entity.HasKey(e => e.字段名称);

            entity.ToTable("核价单字段");

            entity.Property(e => e.字段名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下拉项列表)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.字段描述)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.字段类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("文本/数字/日期");
            entity.Property(e => e.提示颜色)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("白色/黄色/天蓝色/灰色/红色");
            entity.Property(e => e.显示格式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.表格号).HasComment("1/2");
            entity.Property(e => e.输入框类型)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("文本框/数字框/百分比/下拉框/按钮框/日期框");
        });

        modelBuilder.Entity<核价单字段bak>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.字段名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.字段描述)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.字段类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.提示颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.显示格式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.输入框类型)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<核价单明细>(entity =>
        {
            entity.HasKey(e => e.SysId);

            entity.ToTable("核价单明细");

            entity.HasIndex(e => new { e.业务员名称, e.业务员 }, "IX_核价单明细");

            entity.HasIndex(e => new { e.业务员, e.业务员名称 }, "IX_核价单明细_1");

            entity.HasIndex(e => e.报价日期, "IX_核价单明细_2");

            entity.Property(e => e.SysId)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasColumnName("SysID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.价格填写人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.价格条件)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.包装要求)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.参考图片).HasColumnType("image");
            entity.Property(e => e.含佣)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.填写价格人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.审批人)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.报价人)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.报价单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.报价日期).HasColumnType("datetime");
            entity.Property(e => e.有效期)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.本公司名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.状态)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.起订量)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.面料要求)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<核销单>(entity =>
        {
            entity.HasKey(e => e.核销单号);

            entity.ToTable("核销单");

            entity.Property(e => e.核销单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员代码)
                .HasMaxLength(5)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.买入人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.买入日期).HasColumnType("datetime");
            entity.Property(e => e.人民币金额).HasColumnType("money");
            entity.Property(e => e.出口口岸)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.出口金额).HasColumnType("money");
            entity.Property(e => e.发票号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("datetime");
            entity.Property(e => e.国家)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.应退税金额).HasColumnType("money");
            entity.Property(e => e.报关单号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.报关日期).HasColumnType("datetime");
            entity.Property(e => e.报关金额).HasColumnType("money");
            entity.Property(e => e.抬头简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.操作员代码)
                .HasMaxLength(5)
                .IsUnicode(false);
            entity.Property(e => e.操作员名称)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.核销单抬头)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.核销日期).HasColumnType("datetime");
            entity.Property(e => e.核销金额).HasColumnType("money");
            entity.Property(e => e.水单申报号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申报日期).HasColumnType("datetime");
            entity.Property(e => e.申报状态)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.货代公司)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.货物名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.退回人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.退回日期).HasColumnType("datetime");
            entity.Property(e => e.退税日期).HasColumnType("datetime");
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.部门代码)
                .HasMaxLength(1)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
            entity.Property(e => e.领用日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<模具合同>(entity =>
        {
            entity.HasKey(e => e.合同编号);

            entity.ToTable("模具合同");

            entity.Property(e => e.合同编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.乙方代表)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.乙方名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.乙方日期).HasColumnType("datetime");
            entity.Property(e => e.合同抬头)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.合同类型)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.甲方代表)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.甲方名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.甲方日期).HasColumnType("datetime");
            entity.Property(e => e.详细内容).HasColumnType("text");
            entity.Property(e => e.部门名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<水星家纺代发明细>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("水星家纺代发明细");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下料)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("下料");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.买家会员名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.加工方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.图案)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("图案");
            entity.Property(e => e.地址)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.尺寸)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("尺寸");
            entity.Property(e => e.工艺)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("工艺");
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.快递单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.成品宽度)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.成品高度)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件区县)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件市)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件省)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.旺旺号)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("旺旺号");
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.本厂型号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.窗帘名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.联系电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货品简称)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("货品简称");
            entity.Property(e => e.货品编码)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("货品编码");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<洽谈记录>(entity =>
        {
            entity.HasKey(e => e.洽谈编号);

            entity.ToTable("洽谈记录");

            entity.Property(e => e.洽谈编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.国别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.审核人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.审核日期).HasColumnType("datetime");
            entity.Property(e => e.客人名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.客户传真)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户地址)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(10)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.客户编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.执行情况).HasColumnType("text");
            entity.Property(e => e.本公司参加人员)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.洽谈产品)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.洽谈内容).HasColumnType("text");
            entity.Property(e => e.洽谈日期).HasColumnType("datetime");
            entity.Property(e => e.电子邮件)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.记录员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.记录员编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.记录员部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.记录员部门编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<洽谈记录明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Cifusd)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("CIFUSD");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.产品货号)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.加工方法)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.序号)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.洽谈编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.照片图纸).HasColumnType("image");
            entity.Property(e => e.表)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.里)
                .HasMaxLength(150)
                .IsUnicode(false);
        });

        modelBuilder.Entity<流转码初始库存>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.库位名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<物料编码库>(entity =>
        {
            entity.HasKey(e => e.Mtuuid);

            entity.ToTable("物料编码库");

            entity.Property(e => e.Mtuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("MTuuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Md5)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("MD5");
            entity.Property(e => e.Sku)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.供应商)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单耗).HasColumnType("numeric(18, 5)");
            entity.Property(e => e.图片1).HasColumnType("image");
            entity.Property(e => e.处理)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.材质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.物料单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.物料名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.物料类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.物料编码)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.辅料大类)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<现金账主表>(entity =>
        {
            entity.HasKey(e => e.对账单号);

            entity.ToTable("现金账主表");

            entity.HasIndex(e => new { e.公司, e.年月 }, "IX_现金账主表").IsUnique();

            entity.Property(e => e.对账单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制单日期).HasColumnType("datetime");
            entity.Property(e => e.审核ok).HasColumnName("审核OK");
            entity.Property(e => e.年月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<现金账余额表>(entity =>
        {
            entity.HasKey(e => new { e.公司, e.年月 });

            entity.ToTable("现金账余额表");

            entity.Property(e => e.公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.年月)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
        });

        modelBuilder.Entity<现金账明细>(entity =>
        {
            entity.HasKey(e => new { e.对账单号, e.序号 });

            entity.ToTable("现金账明细");

            entity.Property(e => e.对账单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.事项摘要)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.凭证编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.年月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.日期)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产人员工资>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.工资).HasColumnType("money");
            entity.Property(e => e.所属部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产日)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(10)
                .IsUnicode(false)
                .HasComment("类型:日月年");
            entity.Property(e => e.计算日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<生产传递单>(entity =>
        {
            entity.HasKey(e => e.生产传递单号);

            entity.ToTable("生产传递单");

            entity.HasIndex(e => e.日期, "IX_日期");

            entity.HasIndex(e => e.订单号, "IX_订单号").IsUnique();

            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下单人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.产品名称)
                .HasMaxLength(130)
                .IsUnicode(false);
            entity.Property(e => e.产地)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.做工要求).HasColumnType("text");
            entity.Property(e => e.做工要求示例图).HasColumnType("image");
            entity.Property(e => e.内帘)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.包装要求).HasColumnType("text");
            entity.Property(e => e.包装要求图).HasColumnType("image");
            entity.Property(e => e.坯布数量).HasColumnType("text");
            entity.Property(e => e.坯布要求).HasColumnType("text");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批领导)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.工价方案)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.工厂交货日期).HasColumnType("datetime");
            entity.Property(e => e.工厂订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工艺已审核日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.总数量)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.成品要求).HasColumnType("text");
            entity.Property(e => e.技术人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.技术签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拼接材料)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.提交时间).HasColumnType("datetime");
            entity.Property(e => e.数量要求)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.格式类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.洗标图).HasColumnType("image");
            entity.Property(e => e.溢短装)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.理单人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱唛).HasColumnType("text");
            entity.Property(e => e.箱唛图).HasColumnType("image");
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.缝制已审核日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.胚布日期).HasColumnType("datetime");
            entity.Property(e => e.色胚日期).HasColumnType("datetime");
            entity.Property(e => e.装箱要求及箱唛).HasColumnType("text");
            entity.Property(e => e.计划号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订仓计划)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.辅料日期).HasColumnType("datetime");
            entity.Property(e => e.辅料明细).HasColumnType("text");
            entity.Property(e => e.辅料明细图).HasColumnType("image");
            entity.Property(e => e.追踪码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.面布)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.面料已审核日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料明细).HasColumnType("text");
            entity.Property(e => e.面料要求).HasColumnType("text");
            entity.Property(e => e.验货日期).HasColumnType("datetime");
            entity.Property(e => e.验货状态)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单Del2465>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下单人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.产品名称)
                .HasMaxLength(130)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.做工要求).HasColumnType("text");
            entity.Property(e => e.做工要求示例图).HasColumnType("image");
            entity.Property(e => e.内帘)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.包装要求).HasColumnType("text");
            entity.Property(e => e.包装要求图).HasColumnType("image");
            entity.Property(e => e.坯布数量).HasColumnType("text");
            entity.Property(e => e.坯布要求).HasColumnType("text");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批领导)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.工价方案)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.工艺已审核日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.总数量)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.成品要求).HasColumnType("text");
            entity.Property(e => e.技术人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.技术签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拼接材料)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.提交时间).HasColumnType("datetime");
            entity.Property(e => e.数量要求)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.格式类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.洗标图).HasColumnType("image");
            entity.Property(e => e.溢短装)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.理单人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱唛).HasColumnType("text");
            entity.Property(e => e.箱唛图).HasColumnType("image");
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.缝制已审核日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.胚布日期).HasColumnType("datetime");
            entity.Property(e => e.色胚日期).HasColumnType("datetime");
            entity.Property(e => e.装箱要求及箱唛).HasColumnType("text");
            entity.Property(e => e.计划号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.辅料日期).HasColumnType("datetime");
            entity.Property(e => e.辅料明细).HasColumnType("text");
            entity.Property(e => e.辅料明细图).HasColumnType("image");
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.面布)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.面料已审核日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料明细).HasColumnType("text");
            entity.Property(e => e.面料要求).HasColumnType("text");
            entity.Property(e => e.验货日期).HasColumnType("datetime");
            entity.Property(e => e.验货状态)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产传递单View");

            entity.Property(e => e.下单人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.产品名称)
                .HasMaxLength(130)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.总数量)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.格式类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单列标题表>(entity =>
        {
            entity.HasKey(e => new { e.生产传递单号, e.颜色字段 });

            entity.ToTable("生产传递单列标题表");

            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.颜色字段)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.字段标题)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单定额单>(entity =>
        {
            entity.HasKey(e => new { e.生产传递单号, e.序号 });

            entity.ToTable("生产传递单_定额单");

            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.供应商)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.单价)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.定额备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.定额数)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.实发数)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.实际出仓数量)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.实际到货日期)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.实际进仓数量)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.预计进货日期)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.领用人)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.领用日期)
                .HasMaxLength(200)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单工价方案>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.工价方案名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单明细>(entity =>
        {
            entity.HasKey(e => new { e.生产传递单号, e.序号 });

            entity.ToTable("生产传递单明细");

            entity.HasIndex(e => e.Id, "IX_ID");

            entity.HasIndex(e => e.产品编号, "IX_产品编号");

            entity.HasIndex(e => e.流转码, "IX_流转码").IsUnique();

            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Upc码)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasColumnName("UPC码");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Wxid).HasColumnName("WXID");
            entity.Property(e => e.中包条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品箱唛).HasColumnType("text");
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.价格贴)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.割边宽度)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装)
                .HasMaxLength(220)
                .IsUnicode(false);
            entity.Property(e => e.卷两边包衬工价).HasColumnName("卷两边_包衬工价");
            entity.Property(e => e.卷两边包衬数).HasColumnName("卷两边_包衬数");
            entity.Property(e => e.卷两边包衬补贴工价).HasColumnName("卷两边_包衬补贴工价");
            entity.Property(e => e.卷边订袋子工价).HasColumnName("卷边_订袋子工价");
            entity.Property(e => e.卷边订袋子数).HasColumnName("卷边_订袋子数");
            entity.Property(e => e.卷边订袋子补贴工价).HasColumnName("卷边_订袋子补贴工价");
            entity.Property(e => e.发货国别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.大扣数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大扣颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.底边处理)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.彩卡及条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.彩卡条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.扣眼数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拷扣数量)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.拼接颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.挂钩)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.挂钩或打孔数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.明细工价方案)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.是否定位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.有无挂钩)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.柜型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.款号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.法律标).HasColumnType("image");
            entity.Property(e => e.洗标)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.洗标图).HasColumnType("image");
            entity.Property(e => e.洗标条码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.混装号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.箱规条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱贴条码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.绣花片计划上线日期).HasColumnType("datetime");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.花型稿图).HasColumnType("image");
            entity.Property(e => e.衬板尺寸)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.袋子)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.袋子条码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.袋贴数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.裁剪尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.裁剪尺寸id).HasColumnName("裁剪尺寸ID");
            entity.Property(e => e.装箱明细)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.装箱比例)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.锁眼数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面布颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.面料类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.面料规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单明细Del2465>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Upc码)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasColumnName("UPC码");
            entity.Property(e => e.Wxid).HasColumnName("WXID");
            entity.Property(e => e.中包条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品箱唛).HasColumnType("text");
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.价格贴)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装)
                .HasMaxLength(220)
                .IsUnicode(false);
            entity.Property(e => e.单箱数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.卷两边包衬工价).HasColumnName("卷两边_包衬工价");
            entity.Property(e => e.卷两边包衬数).HasColumnName("卷两边_包衬数");
            entity.Property(e => e.卷两边包衬补贴工价).HasColumnName("卷两边_包衬补贴工价");
            entity.Property(e => e.卷边订袋子工价).HasColumnName("卷边_订袋子工价");
            entity.Property(e => e.卷边订袋子数).HasColumnName("卷边_订袋子数");
            entity.Property(e => e.卷边订袋子补贴工价).HasColumnName("卷边_订袋子补贴工价");
            entity.Property(e => e.发货国别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.大扣数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大扣颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.底边处理)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.彩卡及条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.彩卡条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.扣眼数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拷扣数量)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.拼接颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.挂钩)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.挂钩或打孔数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.明细工价方案)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.是否定位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.有无挂钩)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.柜型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.款号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.法律标).HasColumnType("image");
            entity.Property(e => e.洗标)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.洗标图).HasColumnType("image");
            entity.Property(e => e.洗标条码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.箱规条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱贴条码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.花型稿图).HasColumnType("image");
            entity.Property(e => e.衬板尺寸)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.袋子)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.袋子条码)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.袋贴数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.装箱比例)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.锁眼数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面布颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.面料类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.面料规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单明细okView>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产传递单明细OkView");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.下单人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.大扣数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大扣颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.工价方案)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.工厂交货日期).HasColumnType("datetime");
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.扣眼数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拉链尺寸)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拷扣数量)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.拼接颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.挂钩)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.柬语名称).HasMaxLength(200);
            entity.Property(e => e.柬语商标).HasMaxLength(100);
            entity.Property(e => e.柬语拉链颜色).HasMaxLength(100);
            entity.Property(e => e.柬语颜色).HasMaxLength(100);
            entity.Property(e => e.格式类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.洗标)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.混装号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.绣花片计划上线日期).HasColumnType("datetime");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.花型图片).HasColumnType("image");
            entity.Property(e => e.花型确认)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.袋子)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.裁剪尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.追踪码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面布颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产传递单明细View");

            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.下单人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.单件净重)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.单件毛重)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.商标)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商标4)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.柜型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.柬语名称).HasMaxLength(200);
            entity.Property(e => e.柬语商标).HasMaxLength(100);
            entity.Property(e => e.柬语拉链颜色).HasMaxLength(100);
            entity.Property(e => e.柬语颜色).HasMaxLength(100);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.混装号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.线号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.花型确认)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.追踪码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(200)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单明细数量view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产传递单明细数量View");

            entity.Property(e => e.数量)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单明细条码数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产传递单明细条码数VIEW");

            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单明细生产>(entity =>
        {
            entity.HasKey(e => e.SysId);

            entity.ToTable("生产传递单明细_生产");

            entity.HasIndex(e => new { e.生产人员, e.生产日期 }, "IX_生产人员生产日期");

            entity.HasIndex(e => new { e.FromId, e.工序名称 }, "IX_生产传递单明细_生产_FROM_ID");

            entity.HasIndex(e => e.Lduuid, "IX_生产传递单明细_生产_LDUUID");

            entity.HasIndex(e => new { e.订单号, e.FromId }, "IX_生产传递单明细_生产_订单号");

            entity.HasIndex(e => new { e.生产码, e.工序名称 }, "idx_生产码_工序名称").IsUnique();

            entity.Property(e => e.SysId)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasColumnName("SysID");
            entity.Property(e => e.EditDate)
                .HasColumnType("datetime")
                .HasColumnName("Edit_Date");
            entity.Property(e => e.FromId).HasColumnName("FROM_ID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDUUID");
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.卷两边包衬工价).HasColumnName("卷两边_包衬工价");
            entity.Property(e => e.卷两边包衬工时).HasColumnName("卷两边_包衬工时");
            entity.Property(e => e.卷两边包衬数).HasColumnName("卷两边_包衬数");
            entity.Property(e => e.卷两边包衬补贴工价).HasColumnName("卷两边_包衬补贴工价");
            entity.Property(e => e.卷边订袋子工价).HasColumnName("卷边_订袋子工价");
            entity.Property(e => e.卷边订袋子工时).HasColumnName("卷边_订袋子工时");
            entity.Property(e => e.卷边订袋子数).HasColumnName("卷边_订袋子数");
            entity.Property(e => e.卷边订袋子补贴工价).HasColumnName("卷边_订袋子补贴工价");
            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.报工人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.检验人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.次品原因)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产日期).HasColumnType("datetime");
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.计时原因)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.项号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.验扣人员)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单明细生产20240905>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.EditDate)
                .HasColumnType("datetime")
                .HasColumnName("Edit_Date");
            entity.Property(e => e.FromId).HasColumnName("FROM_ID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDUUID");
            entity.Property(e => e.SysId)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasColumnName("SysID");
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.卷两边包衬工价).HasColumnName("卷两边_包衬工价");
            entity.Property(e => e.卷两边包衬工时).HasColumnName("卷两边_包衬工时");
            entity.Property(e => e.卷两边包衬数).HasColumnName("卷两边_包衬数");
            entity.Property(e => e.卷两边包衬补贴工价).HasColumnName("卷两边_包衬补贴工价");
            entity.Property(e => e.卷边订袋子工价).HasColumnName("卷边_订袋子工价");
            entity.Property(e => e.卷边订袋子工时).HasColumnName("卷边_订袋子工时");
            entity.Property(e => e.卷边订袋子数).HasColumnName("卷边_订袋子数");
            entity.Property(e => e.卷边订袋子补贴工价).HasColumnName("卷边_订袋子补贴工价");
            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.报工人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.检验人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.次品原因)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产日期).HasColumnType("datetime");
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.计时原因)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.项号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单明细生产平车拼片>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.EditDate)
                .HasColumnType("datetime")
                .HasColumnName("Edit_Date");
            entity.Property(e => e.FromId).HasColumnName("FROM_ID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDUUID");
            entity.Property(e => e.SysId)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasColumnName("SysID");
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.卷两边包衬工价).HasColumnName("卷两边_包衬工价");
            entity.Property(e => e.卷两边包衬工时).HasColumnName("卷两边_包衬工时");
            entity.Property(e => e.卷两边包衬数).HasColumnName("卷两边_包衬数");
            entity.Property(e => e.卷两边包衬补贴工价).HasColumnName("卷两边_包衬补贴工价");
            entity.Property(e => e.卷边订袋子工价).HasColumnName("卷边_订袋子工价");
            entity.Property(e => e.卷边订袋子工时).HasColumnName("卷边_订袋子工时");
            entity.Property(e => e.卷边订袋子数).HasColumnName("卷边_订袋子数");
            entity.Property(e => e.卷边订袋子补贴工价).HasColumnName("卷边_订袋子补贴工价");
            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.报工人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.检验人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.次品原因)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产日期).HasColumnType("datetime");
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.计时原因)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.项号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单明细辅料>(entity =>
        {
            entity.HasKey(e => new { e.生产传递单号, e.序号 });

            entity.ToTable("生产传递单明细_辅料");

            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .HasMaxLength(10)
                .IsFixedLength()
                .HasColumnName("ID");
            entity.Property(e => e.Uuid)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.供应商简称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(80)
                .IsUnicode(false)
                .HasComment("可以根据客户产品编号从型库中获取图片");
            entity.Property(e => e.工艺要求)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.计划到厂时间)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.辅料图).HasColumnType("image");
        });

        modelBuilder.Entity<生产传递单装箱单>(entity =>
        {
            entity.HasKey(e => new { e.生产传递单号, e.序号 });

            entity.ToTable("生产传递单_装箱单");

            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.单件净重)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.单件毛重)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.箱号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺寸)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.装箱备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产传递单装箱单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产传递单装箱单明细View");

            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.箱重)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(200)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产入库扫码>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主机)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false)
                .HasComment("尺寸");
            entity.Property(e => e.修改记录)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.原始条码)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.成品入库单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.托盘号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.扫码人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次条码)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.混装号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.码类型)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasComment("流转码,员工码,无效码");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false)
                .HasComment("花型名称");
            entity.Property(e => e.装箱描述)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产包包周计划>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.Uuid)
                .HasMaxLength(40)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.新建人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<生产包装数>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.出货日期).HasColumnType("datetime");
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产包装数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_包装数View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拉链尺寸)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.追踪码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产包装汇总数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_包装汇总数view");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
        });

        modelBuilder.Entity<生产扫码已处理>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.DealDate).HasColumnType("datetime");
            entity.Property(e => e.DealMsg)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.Depart)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.EmpFac)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.EmpXm)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("EmpXM");
            entity.Property(e => e.FacRoom)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.GunId)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasColumnName("GunID");
            entity.Property(e => e.GxMc)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("GxMC");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.OrderNo)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Qrcode)
                .HasMaxLength(1024)
                .IsUnicode(false)
                .HasColumnName("QRCode");
            entity.Property(e => e.Qrhost)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("QRHost");
            entity.Property(e => e.ScanDate).HasColumnType("datetime");
            entity.Property(e => e.Scm)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("SCM");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
        });

        modelBuilder.Entity<生产扫码待处理>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Depart)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.EmpFac)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.EmpXm)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("EmpXM");
            entity.Property(e => e.FacRoom)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.GunId)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("GunID");
            entity.Property(e => e.GxMc)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("GxMC");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.OrderNo)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Qrcode)
                .HasMaxLength(1024)
                .IsUnicode(false)
                .HasColumnName("QRCode");
            entity.Property(e => e.Qrhost)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("QRHost");
            entity.Property(e => e.ScanDate).HasColumnType("datetime");
            entity.Property(e => e.Scm)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("SCM");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
        });

        modelBuilder.Entity<生产扫码日志>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => e.GunId, "IX_GunID");

            entity.Property(e => e.CodeUuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("CodeUUID");
            entity.Property(e => e.GunId)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("GunID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Qrcode)
                .HasMaxLength(1024)
                .IsUnicode(false)
                .HasColumnName("QRCode");
            entity.Property(e => e.RemoteIp)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("remoteIP");
            entity.Property(e => e.RemotePort).HasColumnName("remotePort");
            entity.Property(e => e.ScanDate).HasColumnType("datetime");
            entity.Property(e => e.处理时间).HasColumnType("datetime");
            entity.Property(e => e.处理状态)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.所属部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.扫码人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.车间)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产扫码枪地址池>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.NetTime)
                .HasColumnType("datetime")
                .HasColumnName("netTime");
            entity.Property(e => e.RemoteIp)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasColumnName("remoteIP");
            entity.Property(e => e.RemotePort).HasColumnName("remotePort");
        });

        modelBuilder.Entity<生产报工产品>(entity =>
        {
            entity.HasKey(e => e.Uuid).HasName("PK_生产_报工UUID");

            entity.ToTable("生产_报工产品");

            entity.Property(e => e.Uuid)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Md5)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("MD5");
            entity.Property(e => e.Md52)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("MD52");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(36)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(36)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.工序备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.报工单号)
                .HasMaxLength(36)
                .IsUnicode(false);
            entity.Property(e => e.柜型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(36)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.计量单位)
                .HasMaxLength(36)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(36)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产报工产品产量>(entity =>
        {
            entity.HasKey(e => new { e.Uuid, e.员工姓名 });

            entity.ToTable("生产_报工产品产量");

            entity.Property(e => e.Uuid)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.员工姓名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.报工单号)
                .HasMaxLength(36)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产报工产量>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.员工姓名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产报工产量汇总view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_报工产量汇总VIEW");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产报工单>(entity =>
        {
            entity.HasKey(e => e.报工单号);

            entity.ToTable("生产_报工单");

            entity.Property(e => e.报工单号)
                .HasMaxLength(36)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.关联订单号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.制单人员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制单部门)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.报工产品名称)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.生产人员)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产报工工价>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产数量变更通知单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产数量变更通知单View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.变更描述)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.生产工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.调整原因)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.调整编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产检验数>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产检验数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_检验数View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拉链尺寸)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.追踪码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产检验汇总数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_检验汇总数view");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
        });

        modelBuilder.Entity<生产流转码>(entity =>
        {
            entity.HasKey(e => e.流转码);

            entity.ToTable("生产_流转码");

            entity.Property(e => e.流转码)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.创建人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<生产生产任务>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("生产_生产任务");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.生产工序)
                .HasMaxLength(300)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产生产任务view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_生产任务View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.下单人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.大扣颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂交货日期).HasColumnType("datetime");
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.拼接颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产工序)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.裁剪尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面布颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产生产数量变更通知单>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.制单员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.变更描述)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.调整原因)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.调整编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产生产明细管理view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_生产明细管理View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.大扣颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.拼接颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.绣花片计划上线日期).HasColumnType("datetime");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.花型确认)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.追踪码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面布颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产生产码表>(entity =>
        {
            entity.HasKey(e => e.生产码);

            entity.ToTable("生产_生产码表");

            entity.HasIndex(e => e.Ldid, "IX_生产_生产码表_LDID");

            entity.HasIndex(e => e.Lduuid, "IX_生产_生产码表_LDUUID");

            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDID");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDUUID");
            entity.Property(e => e.修改日志).HasColumnType("text");
            entity.Property(e => e.冲孔)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.删除人).HasMaxLength(50);
            entity.Property(e => e.删除时间).HasColumnType("datetime");
            entity.Property(e => e.包装)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.已扫工序)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.打印人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.打印日志)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.打印时间).HasColumnType("datetime");
            entity.Property(e => e.打环)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.检验)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产工序)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.申请人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请日期).HasColumnType("datetime");
            entity.Property(e => e.申请机器)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.终检)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.缝制)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.裁剪)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产生产码表view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_生产码表View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDID");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDUUID");
            entity.Property(e => e.生产工序)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.生产码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产箱贴格式1>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Desc)
                .HasMaxLength(250)
                .IsUnicode(false)
                .HasColumnName("DESC");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ponumber)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("PONumber");
            entity.Property(e => e.ProductCode)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Qty)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Weight)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.条码数字)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产箱贴格式2>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Carton)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Dept)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ponumber)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("PONumber");
            entity.Property(e => e.SentFrom)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Stores)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产绣片数>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.入库日期).HasColumnType("datetime");
            entity.Property(e => e.出库日期).HasColumnType("datetime");
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.生产入库片数).HasComment("生产入库片数=完成片数-次品数");
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产绣片数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_绣片数View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.入库日期).HasColumnType("datetime");
            entity.Property(e => e.入库绣花金额).HasColumnType("numeric(18, 2)");
            entity.Property(e => e.出库日期).HasColumnType("datetime");
            entity.Property(e => e.出库绣花金额).HasColumnType("numeric(18, 2)");
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拉链尺寸)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.追踪码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产绣片每日数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_绣片每日数View");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
        });

        modelBuilder.Entity<生产绣片汇总数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_绣片汇总数view");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
        });

        modelBuilder.Entity<生产缝纫数>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产缝纫数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_缝纫数View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拉链尺寸)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.追踪码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产缝纫汇总数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_缝纫汇总数view");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
        });

        modelBuilder.Entity<生产裁剪数>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产裁剪数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_裁剪数View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拉链尺寸)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.追踪码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产裁剪汇总数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_裁剪汇总数view");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
        });

        modelBuilder.Entity<生产跟踪单>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.出货状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装袋到位期)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.商标到位期)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.外彩到位期)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.彩卡到位期)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.成箱)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.操作人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.生产工厂)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.纸箱到位期)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.缝制)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.船期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.裁剪)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.装柜送货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.评审交期)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.质检跟单人员)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.跟单员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.面料)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.面料到位期)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.验货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产防尘袋数>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产防尘袋数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_防尘袋数View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Ldid).HasColumnName("LDid");
            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
            entity.Property(e => e.产品款式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.完成日期).HasColumnType("datetime");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.小组)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拉链尺寸)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.拉链颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.排单日期).HasColumnType("datetime");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.追踪码)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<生产防尘袋汇总数view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_防尘袋汇总数view");

            entity.Property(e => e.Lduuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("LDuuid");
        });

        modelBuilder.Entity<生产阿米巴算料表>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("生产_阿米巴算料表");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("默认=生产传递单明细之生产传递单号-序号")
                .HasColumnName("uuid");
            entity.Property(e => e.HasInit).HasColumnName("hasInit");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
        });

        modelBuilder.Entity<生产阿米巴算料表view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("生产_阿米巴算料表View");

            entity.Property(e => e.HasInit).HasColumnName("hasInit");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.大扣颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.拼接颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.格式类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.面布颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
        });

        modelBuilder.Entity<用户数据权限表>(entity =>
        {
            entity.HasKey(e => new { e.姓名, e.主表表名 });

            entity.ToTable("用户数据权限表");

            entity.Property(e => e.姓名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.主表表名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主表别名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.查看对象)
                .HasMaxLength(1000)
                .IsUnicode(false);
            entity.Property(e => e.编辑对象)
                .HasMaxLength(1000)
                .IsUnicode(false);
        });

        modelBuilder.Entity<用户查看对象表>(entity =>
        {

            entity.ToTable("用户查看对象表");

            entity.Property(e => e.姓名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.查看对象).HasColumnType("text");
            entity.Property(e => e.编辑对象).HasColumnType("text");
        });

        modelBuilder.Entity<用户表>(entity =>
        {
            entity.HasKey(e => e.编号);

            entity.ToTable("用户表");

            entity.Property(e => e.姓名)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Email)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("EMAIL");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.上级领导)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品属性权限).HasColumnType("text");
            entity.Property(e => e.人员类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.员工签名).HasColumnType("image");
            entity.Property(e => e.审批经理)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户列表).HasColumnType("text");
            entity.Property(e => e.密码)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.密码日期).HasColumnType("datetime");
            entity.Property(e => e.岗位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.所属工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.按钮权限)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新时间).HasColumnType("datetime");
            entity.Property(e => e.查看对象).HasColumnType("text");
            entity.Property(e => e.状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编号)
                .HasMaxLength(5)
                .IsUnicode(false);
            entity.Property(e => e.编辑对象).HasColumnType("text");
            entity.Property(e => e.职务)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.英文名)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.菜单权限).HasColumnType("text");
            entity.Property(e => e.邮箱地址)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(5)
                .IsUnicode(false);
            entity.Property(e => e.部门英文名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<电商成品库存表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.修改人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.修改日期).HasColumnType("datetime");
            entity.Property(e => e.出仓日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.制单日期).HasColumnType("datetime");
            entity.Property(e => e.客户)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.条形码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱规)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.规格)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.进仓日期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<电放申请表>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("电放申请表");

            entity.Property(e => e.Uuid)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.关联订单号)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票金额)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.审批意见).HasColumnType("text");
            entity.Property(e => e.审批日期).HasColumnType("datetime");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.申请日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.船期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货款情况).HasColumnType("text");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<窗体类别表>(entity =>
        {
            entity.HasKey(e => e.窗体类别);

            entity.ToTable("窗体类别表");

            entity.HasIndex(e => e.窗体类别, "IX_窗体类别表");

            entity.Property(e => e.窗体类别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.主表表名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.从表表名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.单据名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.控件列表).HasColumnType("text");
        });

        modelBuilder.Entity<窗帘大货贴纸>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("窗帘大货贴纸");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品数量)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("产品数量");
            entity.Property(e => e.商品名)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("商品名");
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("备注");
            entity.Property(e => e.尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.材质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱数)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("箱数");
            entity.Property(e => e.袋数)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("袋数");
            entity.Property(e => e.装箱单位)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("装箱单位");
            entity.Property(e => e.装箱数)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("装箱数");
            entity.Property(e => e.装箱数条)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货品编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<签审任务列表>(entity =>
        {
            entity.HasKey(e => e.任务id);

            entity.ToTable("签审任务列表");

            entity.Property(e => e.任务id)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("任务ID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.单据主键)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据号码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.实体表名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.当前主审人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新时间).HasColumnType("datetime");
            entity.Property(e => e.服务器地区)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请日期).HasColumnType("datetime");
            entity.Property(e => e.签审意见).HasColumnType("text");
            entity.Property(e => e.签审摘要)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.签审日期).HasColumnType("datetime");
            entity.Property(e => e.签审签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审结论)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("numeric(18, 2)");
        });

        modelBuilder.Entity<签审规则表>(entity =>
        {
            entity.HasKey(e => e.单据名称);

            entity.ToTable("签审规则表");

            entity.Property(e => e.单据名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.一级签审)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.一级起评金额).HasColumnType("money");
            entity.Property(e => e.七级签审)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.七级起评金额).HasColumnType("money");
            entity.Property(e => e.三级签审)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.三级起评金额).HasColumnType("money");
            entity.Property(e => e.九级签审)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.九级起评金额).HasColumnType("money");
            entity.Property(e => e.二级签审)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.二级起评金额).HasColumnType("money");
            entity.Property(e => e.五级签审)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.五级起评金额).HasColumnType("money");
            entity.Property(e => e.八级签审)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.八级起评金额).HasColumnType("money");
            entity.Property(e => e.六级签审)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.六级起评金额).HasColumnType("money");
            entity.Property(e => e.四级签审)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.四级起评金额).HasColumnType("money");
            entity.Property(e => e.实体表名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.明细数据源)
                .HasMaxLength(150)
                .IsUnicode(false)
                .HasComment("商品明细数据源");
            entity.Property(e => e.窗体类名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.金额字段)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<结汇记录>(entity =>
        {
            entity.HasKey(e => e.收款编号);

            entity.ToTable("结汇记录");

            entity.Property(e => e.收款编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.人民币金额).HasColumnType("money");
            entity.Property(e => e.凭证号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.原始单据号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.发票金额).HasColumnType("money");
            entity.Property(e => e.合同金额).HasColumnType("money");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外币币别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.外销发票号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.外销合同号)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.录入员)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.扣费).HasColumnType("money");
            entity.Property(e => e.收款人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.收款特殊说明)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.收款类型)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.收款银行)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.收汇差额).HasColumnType("money");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.款项项目)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.结汇日期).HasColumnType("datetime");
            entity.Property(e => e.美金金额).HasColumnType("money");
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.记账收款编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(20)
                .IsUnicode(false);
        });

        modelBuilder.Entity<统计资料>(entity =>
        {
            entity.HasKey(e => e.发票号);

            entity.ToTable("统计资料");

            entity.Property(e => e.发票号).HasMaxLength(30);
            entity.Property(e => e.Fob价).HasColumnName("FOB价");
            entity.Property(e => e.Forma).HasColumnName("FORMA");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务费).HasColumnType("money");
            entity.Property(e => e.中转费).HasColumnType("money");
            entity.Property(e => e.代理公司毛利).HasColumnType("money");
            entity.Property(e => e.佣金支付日期).HasColumnType("datetime");
            entity.Property(e => e.保费支付日期).HasColumnType("datetime");
            entity.Property(e => e.信用证费用).HasColumnType("money");
            entity.Property(e => e.其他单据)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.划汇日期).HasColumnType("datetime");
            entity.Property(e => e.单据特殊要求).HasColumnType("text");
            entity.Property(e => e.合同号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注1).HasColumnType("ntext");
            entity.Property(e => e.备注2).HasColumnType("ntext");
            entity.Property(e => e.奖金).HasColumnType("money");
            entity.Property(e => e.审核人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.录入员)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.总备注).HasColumnType("text");
            entity.Property(e => e.我司预计毛利润).HasColumnType("money");
            entity.Property(e => e.扣款原因).HasColumnType("text");
            entity.Property(e => e.报关总金额).HasColumnType("money");
            entity.Property(e => e.收款特殊说明)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.收款部门)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.收汇差额).HasColumnType("money");
            entity.Property(e => e.毛利润).HasColumnType("money");
            entity.Property(e => e.测算毛利).HasColumnType("money");
            entity.Property(e => e.结汇日期).HasColumnType("datetime");
            entity.Property(e => e.贴息).HasColumnType("money");
            entity.Property(e => e.运费外币支付日期).HasColumnType("datetime");
            entity.Property(e => e.运费本币支付日期).HasColumnType("datetime");
            entity.Property(e => e.运费条款)
                .HasMaxLength(25)
                .IsUnicode(false);
            entity.Property(e => e.预计回款日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<绣花价格表>(entity =>
        {
            entity.HasNoKey();

            entity.Property(e => e.产品描述).HasMaxLength(255);
            entity.Property(e => e.产品编号).HasMaxLength(255);
        });

        modelBuilder.Entity<网络代发订单>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("网络代发订单");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下料)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.买家会员名)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("买家会员名");
            entity.Property(e => e.原始单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.图案)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.地址)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("工艺");
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.快递单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件区县)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件市)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.收件省)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.旺旺号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.本厂型号)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("本厂型号");
            entity.Property(e => e.窗帘名称)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("窗帘名称");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.联系电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货品简称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.货品编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasComment("颜色");
        });

        modelBuilder.Entity<自定义数据>(entity =>
        {
            entity.HasKey(e => e.发票号);

            entity.ToTable("自定义数据");

            entity.Property(e => e.发票号).HasMaxLength(30);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.手册号).HasMaxLength(40);
            entity.Property(e => e.文本2).HasMaxLength(80);
            entity.Property(e => e.文本3).HasMaxLength(80);
            entity.Property(e => e.文本4).HasMaxLength(80);
            entity.Property(e => e.文本5).HasMaxLength(80);
            entity.Property(e => e.文本6).HasMaxLength(80);
            entity.Property(e => e.文本7).HasMaxLength(80);
            entity.Property(e => e.文本8).HasMaxLength(80);
            entity.Property(e => e.日期2).HasColumnType("smalldatetime");
            entity.Property(e => e.日期3).HasColumnType("smalldatetime");
            entity.Property(e => e.日期4).HasColumnType("smalldatetime");
            entity.Property(e => e.日期5).HasColumnType("smalldatetime");
            entity.Property(e => e.格式文本10).HasColumnType("ntext");
            entity.Property(e => e.格式文本9).HasColumnType("ntext");
        });

        modelBuilder.Entity<航线价格表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.目的港)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.起运港)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.运输方式)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<节假日>(entity =>
        {
            entity.HasKey(e => e.日期);

            entity.ToTable("节假日");

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.是否放假)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<节假日Bak>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.是否放假)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<衔接生产计划>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.交期1)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.交期2)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.交期3)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.交期4)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.序号号)
                .HasMaxLength(10)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.计划书号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.货号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<衔接计划书>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.中)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.出口公司)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.加工工厂)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.加工方法)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.包装图).HasColumnType("image");
            entity.Property(e => e.包装方法)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.包边)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.唛头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.总交期).HasColumnType("datetime");
            entity.Property(e => e.担当人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.担当人电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.担当人部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.目的港口)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.联系人电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.表)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.计划书号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.设计图).HasColumnType("image");
            entity.Property(e => e.调整日).HasColumnType("datetime");
            entity.Property(e => e.货号)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.里)
                .HasMaxLength(150)
                .IsUnicode(false);
        });

        modelBuilder.Entity<衔接辅料计划>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.加工工厂)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.品名)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.计划书号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<补单申请表>(entity =>
        {
            entity.HasKey(e => e.补单号);

            entity.ToTable("补单申请表");

            entity.Property(e => e.补单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.主管签字)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("money");
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.总经理签字)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.总经理签字日期).HasColumnType("datetime");
            entity.Property(e => e.数量)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.申请人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.补单原因).HasColumnType("text");
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.责任部门签字)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
            entity.Property(e => e.需补相关面附料数量)
                .HasMaxLength(150)
                .IsUnicode(false);
        });

        modelBuilder.Entity<表结构>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.允许空)
                .HasMaxLength(10)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.字段名称)
                .HasMaxLength(30)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.数据类型)
                .HasMaxLength(30)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.表名)
                .HasMaxLength(30)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.说明)
                .HasMaxLength(50)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.长度)
                .HasMaxLength(10)
                .IsUnicode(false)
                .IsFixedLength();
        });

        modelBuilder.Entity<裁剪开料单>(entity =>
        {
            entity.HasKey(e => e.开料单号);

            entity.ToTable("裁剪开料单");

            entity.Property(e => e.开料单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.组号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<裁剪开料单明细>(entity =>
        {
            entity.HasKey(e => new { e.开料单号, e.序号 });

            entity.ToTable("裁剪开料单明细");

            entity.Property(e => e.开料单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Ctdmxid).HasColumnName("CTDMXID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.实际理论用料).HasComment("单位用料*实际裁剪数*1.03");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.裁剪尺寸)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.计划用料).HasComment("单位用料*裁剪开单数*1.03");
        });

        modelBuilder.Entity<裁剪开料单明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("裁剪开料单明细VIEW");

            entity.Property(e => e.Ctdmxid).HasColumnName("CTDMXID");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.开料单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.组号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.裁剪尺寸)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<装运记录>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.传真)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.发票号码)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.工型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.拖柜).HasColumnType("datetime");
            entity.Property(e => e.提单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.提单日期).HasColumnType("datetime");
            entity.Property(e => e.登记日期).HasColumnType("datetime");
            entity.Property(e => e.目的港)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.船期).HasColumnType("datetime");
            entity.Property(e => e.进仓).HasColumnType("datetime");
        });

        modelBuilder.Entity<订单号表>(entity =>
        {
            entity.HasKey(e => e.订单号);

            entity.ToTable("订单号表");

            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品款式)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产地)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.佣金).HasColumnType("money");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.加工单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.包装上线时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装完工时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装齐套时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.印染齐套时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.号码类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.坯布齐套时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.外加工费).HasColumnType("money");
            entity.Property(e => e.外购成本).HasColumnType("money");
            entity.Property(e => e.外采完成时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.工厂交期2)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂加工费).HasColumnType("money");
            entity.Property(e => e.工厂完成时间)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.操作人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数字订单号)
                .HasMaxLength(32)
                .IsUnicode(false)
                .HasComment("订单号中仅保留数字的部分");
            entity.Property(e => e.数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.本公司名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.核算人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.核算日期).HasColumnType("datetime");
            entity.Property(e => e.汇率).HasColumnType("money");
            entity.Property(e => e.溢短装)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.理单人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.瓶颈工序)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.生产st).HasColumnName("生产ST");
            entity.Property(e => e.电商订单)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.目的港)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.统计开始日).HasColumnType("datetime");
            entity.Property(e => e.统计结束日).HasColumnType("datetime");
            entity.Property(e => e.缝纫上线时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.缝纫完工时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.缝纫齐套时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.船期)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.裁剪上线时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.裁剪完工时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单备注)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.订单来源)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单状态)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.评审交期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.辅料情况)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.辅料成本).HasColumnType("money");
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.销售金额).HasColumnType("money");
            entity.Property(e => e.面料交期止).HasColumnType("datetime");
            entity.Property(e => e.面料交期起).HasColumnType("datetime");
            entity.Property(e => e.面料情况)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.面料成本).HasColumnType("money");
            entity.Property(e => e.验货状态)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<订单号表20200618>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.加工单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.号码类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.子订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.操作人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.本公司名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.理单人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.电商订单)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.目的港)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.统计开始日).HasColumnType("datetime");
            entity.Property(e => e.统计结束日).HasColumnType("datetime");
            entity.Property(e => e.船期)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.订单备注)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.订单来源)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单状态)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.辅料情况)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.面料情况)
                .HasMaxLength(255)
                .IsUnicode(false);
        });

        modelBuilder.Entity<订单号表20240809>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.加工单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.包装上线时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装完工时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.包装齐套时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.印染齐套时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.号码类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.坯布齐套时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.外采完成时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂完成时间)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.操作人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数字订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.本公司名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.溢短装)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.理单人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.电商订单)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.目的港)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.统计开始日).HasColumnType("datetime");
            entity.Property(e => e.统计结束日).HasColumnType("datetime");
            entity.Property(e => e.缝纫上线时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.缝纫完工时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.缝纫齐套时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.船期)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.裁剪上线时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.裁剪完工时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单备注)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.订单来源)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单状态)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.评审交期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.辅料情况)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.面料交期止).HasColumnType("datetime");
            entity.Property(e => e.面料交期起).HasColumnType("datetime");
            entity.Property(e => e.面料情况)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.验货状态)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<订单号表view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("订单号表VIEW");

            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.加工单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.所属公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.操作人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.理单人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.目的港)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.统计开始日).HasColumnType("datetime");
            entity.Property(e => e.统计结束日).HasColumnType("datetime");
            entity.Property(e => e.船期)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.销售金额).HasColumnType("money");
        });

        modelBuilder.Entity<订单号表已生产view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("订单号表已生产VIEW");

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.加工单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.操作人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.理单人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.目的港)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.统计开始日).HasColumnType("datetime");
            entity.Property(e => e.统计结束日).HasColumnType("datetime");
            entity.Property(e => e.船期)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.销售金额).HasColumnType("money");
        });

        modelBuilder.Entity<订单总成本汇总view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("订单总成本汇总View");

            entity.Property(e => e.订单号)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.费用金额).HasColumnType("numeric(38, 4)");
        });

        modelBuilder.Entity<订单执行情况>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.交期更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品要求).HasColumnType("text");
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.催货人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.催货备注).HasColumnType("text");
            entity.Property(e => e.催货日志号)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.催货日期).HasColumnType("datetime");
            entity.Property(e => e.其他备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.到库时间).HasColumnType("datetime");
            entity.Property(e => e.加入日期).HasColumnType("datetime");
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.厂家名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.发运方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发运方式更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.外销金额).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.工厂发货日期).HasColumnType("datetime");
            entity.Property(e => e.工厂确认交期1).HasColumnType("datetime");
            entity.Property(e => e.工厂确认交期2).HasColumnType("datetime");
            entity.Property(e => e.工厂确认交期3).HasColumnType("datetime");
            entity.Property(e => e.工厂确认日期).HasColumnType("datetime");
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开票时间).HasColumnType("datetime");
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.更改人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更改数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.标志人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.标志日期).HasColumnType("datetime");
            entity.Property(e => e.货物性质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货物状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.通知单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
            entity.Property(e => e.采购日期).HasColumnType("datetime");
            entity.Property(e => e.金额).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.验货单号)
                .HasMaxLength(200)
                .IsUnicode(false);
        });

        modelBuilder.Entity<订单执行情况已完毕>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => e.采购id, "IX_订单执行情况已完毕");

            entity.HasIndex(e => e.发票号, "IX_订单执行情况已完毕_1");

            entity.HasIndex(e => new { e.合同号, e.合同编号 }, "IX_订单执行情况已完毕_2");

            entity.HasIndex(e => e.外销id, "IX_订单执行情况已完毕_3");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.SysId)
                .ValueGeneratedNever()
                .HasColumnName("SysID");
            entity.Property(e => e.交期更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品要求).HasColumnType("text");
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.催货人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.催货备注).HasColumnType("text");
            entity.Property(e => e.催货日志号)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.催货日期).HasColumnType("datetime");
            entity.Property(e => e.其他备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.到库时间).HasColumnType("datetime");
            entity.Property(e => e.加入日期).HasColumnType("datetime");
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.厂家名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.发运方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发运方式更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.外销金额).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.工厂发货日期).HasColumnType("datetime");
            entity.Property(e => e.工厂确认交期1).HasColumnType("datetime");
            entity.Property(e => e.工厂确认交期2).HasColumnType("datetime");
            entity.Property(e => e.工厂确认交期3).HasColumnType("datetime");
            entity.Property(e => e.工厂确认日期).HasColumnType("datetime");
            entity.Property(e => e.库位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开票时间).HasColumnType("datetime");
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.更改人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更改数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.标志人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.标志日期).HasColumnType("datetime");
            entity.Property(e => e.货物性质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货物状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.通知单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
            entity.Property(e => e.采购日期).HasColumnType("datetime");
            entity.Property(e => e.金额).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.验货单号)
                .HasMaxLength(200)
                .IsUnicode(false);
        });

        modelBuilder.Entity<订单评审表>(entity =>
        {
            entity.HasKey(e => e.评审号);

            entity.ToTable("订单评审表");

            entity.Property(e => e.评审号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Pmc签名)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("PMC签名");
            entity.Property(e => e.Pmc签名时间)
                .HasColumnType("datetime")
                .HasColumnName("PMC签名时间");
            entity.Property(e => e.Pmc评审交期)
                .HasColumnType("datetime")
                .HasColumnName("PMC评审交期");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务审核判定)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务审核判定签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务审核判定签名时间).HasColumnType("datetime");
            entity.Property(e => e.业务审核判定说明)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务签名时间).HasColumnType("datetime");
            entity.Property(e => e.产前样确认时间a)
                .HasColumnType("datetime")
                .HasColumnName("产前样确认时间A");
            entity.Property(e => e.产前样确认时间b)
                .HasColumnType("datetime")
                .HasColumnName("产前样确认时间B");
            entity.Property(e => e.产前样确认时间c)
                .HasColumnType("datetime")
                .HasColumnName("产前样确认时间C");
            entity.Property(e => e.产品名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.包装实际时间).HasColumnType("datetime");
            entity.Property(e => e.包装开始时间).HasColumnType("datetime");
            entity.Property(e => e.包装材料确认时间a)
                .HasColumnType("datetime")
                .HasColumnName("包装材料确认时间A");
            entity.Property(e => e.包装材料确认时间b)
                .HasColumnType("datetime")
                .HasColumnName("包装材料确认时间B");
            entity.Property(e => e.包装材料确认时间c)
                .HasColumnType("datetime")
                .HasColumnName("包装材料确认时间C");
            entity.Property(e => e.包装结束时间).HasColumnType("datetime");
            entity.Property(e => e.包装辅料实际时间).HasColumnType("datetime");
            entity.Property(e => e.包装辅料开始时间).HasColumnType("datetime");
            entity.Property(e => e.包装辅料结束时间).HasColumnType("datetime");
            entity.Property(e => e.印花实际时间).HasColumnType("datetime");
            entity.Property(e => e.印花开始时间).HasColumnType("datetime");
            entity.Property(e => e.印花结束时间).HasColumnType("datetime");
            entity.Property(e => e.可供辅料时间a)
                .HasColumnType("datetime")
                .HasColumnName("可供辅料时间A");
            entity.Property(e => e.可供辅料时间b)
                .HasColumnType("datetime")
                .HasColumnName("可供辅料时间B");
            entity.Property(e => e.可供辅料时间c)
                .HasColumnType("datetime")
                .HasColumnName("可供辅料时间C");
            entity.Property(e => e.坯布实际时间).HasColumnType("datetime");
            entity.Property(e => e.坯布开始时间).HasColumnType("datetime");
            entity.Property(e => e.坯布结束时间).HasColumnType("datetime");
            entity.Property(e => e.外发完成实际时间).HasColumnType("datetime");
            entity.Property(e => e.外发完成开始时间).HasColumnType("datetime");
            entity.Property(e => e.外发完成结束时间).HasColumnType("datetime");
            entity.Property(e => e.外购配料实际时间).HasColumnType("datetime");
            entity.Property(e => e.外购配料开始时间).HasColumnType("datetime");
            entity.Property(e => e.外购配料结束时间).HasColumnType("datetime");
            entity.Property(e => e.客户下单日期).HasColumnType("datetime");
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户要货日期).HasColumnType("datetime");
            entity.Property(e => e.客户订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.染色实际时间).HasColumnType("datetime");
            entity.Property(e => e.染色开始时间).HasColumnType("datetime");
            entity.Property(e => e.染色结束时间).HasColumnType("datetime");
            entity.Property(e => e.生产签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产签名时间).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.缝纫实际时间).HasColumnType("datetime");
            entity.Property(e => e.缝纫开始时间).HasColumnType("datetime");
            entity.Property(e => e.缝纫结束时间).HasColumnType("datetime");
            entity.Property(e => e.缝纫辅料实际时间).HasColumnType("datetime");
            entity.Property(e => e.缝纫辅料开始时间).HasColumnType("datetime");
            entity.Property(e => e.缝纫辅料确认时间a)
                .HasColumnType("datetime")
                .HasColumnName("缝纫辅料确认时间A");
            entity.Property(e => e.缝纫辅料确认时间b)
                .HasColumnType("datetime")
                .HasColumnName("缝纫辅料确认时间B");
            entity.Property(e => e.缝纫辅料确认时间c)
                .HasColumnType("datetime")
                .HasColumnName("缝纫辅料确认时间C");
            entity.Property(e => e.缝纫辅料结束时间).HasColumnType("datetime");
            entity.Property(e => e.裁剪实际时间).HasColumnType("datetime");
            entity.Property(e => e.裁剪开始时间).HasColumnType("datetime");
            entity.Property(e => e.裁剪结束时间).HasColumnType("datetime");
            entity.Property(e => e.订单信息完整时间a)
                .HasColumnType("datetime")
                .HasColumnName("订单信息完整时间A");
            entity.Property(e => e.订单信息完整时间b)
                .HasColumnType("datetime")
                .HasColumnName("订单信息完整时间B");
            entity.Property(e => e.订单信息完整时间c)
                .HasColumnType("datetime")
                .HasColumnName("订单信息完整时间C");
            entity.Property(e => e.订单数量)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.评审确认日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购签名时间).HasColumnType("datetime");
            entity.Property(e => e.面料品质样确认时间a)
                .HasColumnType("datetime")
                .HasColumnName("面料品质样确认时间A");
            entity.Property(e => e.面料品质样确认时间b)
                .HasColumnType("datetime")
                .HasColumnName("面料品质样确认时间B");
            entity.Property(e => e.面料品质样确认时间c)
                .HasColumnType("datetime")
                .HasColumnName("面料品质样确认时间C");
            entity.Property(e => e.颜色花型稿提供时间a)
                .HasColumnType("datetime")
                .HasColumnName("颜色花型稿提供时间A");
            entity.Property(e => e.颜色花型稿提供时间b)
                .HasColumnType("datetime")
                .HasColumnName("颜色花型稿提供时间B");
            entity.Property(e => e.颜色花型稿提供时间c)
                .HasColumnType("datetime")
                .HasColumnName("颜色花型稿提供时间C");
            entity.Property(e => e.验货时间a)
                .HasColumnType("datetime")
                .HasColumnName("验货时间A");
            entity.Property(e => e.验货时间b)
                .HasColumnType("datetime")
                .HasColumnName("验货时间B");
            entity.Property(e => e.验货时间c)
                .HasColumnType("datetime")
                .HasColumnName("验货时间C");
        });

        modelBuilder.Entity<订单车间数据统计表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.传递单明细id).HasColumnName("传递单明细ID");
            entity.Property(e => e.包装数录入人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.尾货数录入人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.打孔数录入人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.打箱数录入人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.拷扣数录入人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.检验数录入人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.次品数录入人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.缝纫数录入人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.裁剪数录入人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.验扣数录入人)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<询盘记录表>(entity =>
        {
            entity.HasKey(e => e.询盘单号);

            entity.ToTable("询盘记录表");

            entity.HasIndex(e => e.日期, "IX_询盘记录表");

            entity.HasIndex(e => new { e.业务员名称, e.完成, e.日期 }, "IX_询盘记录表_1");

            entity.Property(e => e.询盘单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.公司名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.公司网站)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.国家)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.本公司名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.联系人)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.联系方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.询盘来源)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.跟单人)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.跟进时间)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.邮箱)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.采购内容)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.重要客户)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<货代公司>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.地址)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.货代公司1)
                .HasMaxLength(150)
                .IsUnicode(false)
                .HasColumnName("货代公司");
            entity.Property(e => e.邮编)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<货运港口信息>(entity =>
        {
            entity.HasKey(e => e.发票号);

            entity.ToTable("货运港口信息");

            entity.Property(e => e.发票号).HasMaxLength(30);
            entity.Property(e => e.Eta日期)
                .HasColumnType("datetime")
                .HasColumnName("ETA日期");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.一程船名).HasMaxLength(50);
            entity.Property(e => e.二程船名).HasMaxLength(50);
            entity.Property(e => e.交单日期).HasColumnType("datetime");
            entity.Property(e => e.付款方式).HasMaxLength(50);
            entity.Property(e => e.代理).HasMaxLength(100);
            entity.Property(e => e.其他单据说明).HasColumnType("text");
            entity.Property(e => e.分批).HasMaxLength(50);
            entity.Property(e => e.卸货港).HasMaxLength(50);
            entity.Property(e => e.合同号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("ntext");
            entity.Property(e => e.寄单日期).HasColumnType("datetime");
            entity.Property(e => e.寄单经办人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.封条号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.开船日期).HasColumnType("datetime");
            entity.Property(e => e.提单份数new)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("提单份数New");
            entity.Property(e => e.提单号).HasMaxLength(50);
            entity.Property(e => e.提单日期).HasColumnType("datetime");
            entity.Property(e => e.收货地点).HasMaxLength(80);
            entity.Property(e => e.柜型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.消费国)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.特殊条款).HasColumnType("ntext");
            entity.Property(e => e.目的港).HasMaxLength(50);
            entity.Property(e => e.航班号).HasMaxLength(50);
            entity.Property(e => e.装运期).HasColumnType("datetime");
            entity.Property(e => e.装运期止).HasColumnType("datetime");
            entity.Property(e => e.议付日期).HasColumnType("datetime");
            entity.Property(e => e.起运国).HasMaxLength(50);
            entity.Property(e => e.起运港).HasMaxLength(50);
            entity.Property(e => e.转运).HasMaxLength(50);
            entity.Property(e => e.转运港).HasMaxLength(50);
            entity.Property(e => e.运抵国).HasMaxLength(50);
            entity.Property(e => e.运费名).HasMaxLength(50);
            entity.Property(e => e.运费支付地).HasMaxLength(80);
            entity.Property(e => e.运费方式).HasMaxLength(50);
            entity.Property(e => e.运输工具).HasMaxLength(80);
            entity.Property(e => e.运输方式).HasMaxLength(50);
            entity.Property(e => e.集装箱号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.预计回款日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<购销合同>(entity =>
        {
            entity.HasKey(e => e.合同编号);

            entity.ToTable("购销合同");

            entity.HasIndex(e => e.外销合同号, "IX_购销合同");

            entity.HasIndex(e => e.本公司名称, "IX_购销合同_1");

            entity.HasIndex(e => e.客户编号, "IX_购销合同_2");

            entity.HasIndex(e => new { e.客户简称, e.客户名称 }, "IX_购销合同_3");

            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.业务提示).HasColumnType("text");
            entity.Property(e => e.主管意见).HasColumnType("text");
            entity.Property(e => e.主管日期).HasColumnType("datetime");
            entity.Property(e => e.主管签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.交货地点).HasColumnType("text");
            entity.Property(e => e.交货时间).HasColumnType("datetime");
            entity.Property(e => e.交货时间要求).HasColumnType("text");
            entity.Property(e => e.产品合格率).HasColumnType("text");
            entity.Property(e => e.产品质量要求).HasColumnType("text");
            entity.Property(e => e.付款人民币金额).HasColumnType("money");
            entity.Property(e => e.付款方式).HasColumnType("text");
            entity.Property(e => e.付款方式备注).HasColumnType("text");
            entity.Property(e => e.付款日期)
                .HasComment("记录最后一次的付款日期")
                .HasColumnType("datetime");
            entity.Property(e => e.付款期限).HasColumnType("datetime");
            entity.Property(e => e.付款金额).HasColumnType("money");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.供方简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.侧唛名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.侧唛型号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.入库日期).HasColumnType("datetime");
            entity.Property(e => e.入库金额).HasColumnType("money");
            entity.Property(e => e.出货日期).HasColumnType("datetime");
            entity.Property(e => e.包装).HasColumnType("text");
            entity.Property(e => e.包装尺寸).HasColumnType("text");
            entity.Property(e => e.包装说明).HasColumnType("text");
            entity.Property(e => e.单位抬头)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.合同有效期止).HasColumnType("datetime");
            entity.Property(e => e.合同有效期起).HasColumnType("datetime");
            entity.Property(e => e.合同条款).HasColumnType("text");
            entity.Property(e => e.合同类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.城市)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外观要求).HasColumnType("text");
            entity.Property(e => e.外销合同号)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批经理)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.客户地址).HasColumnType("text");
            entity.Property(e => e.客户委托代理人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户开户银行)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.客户法定代表人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户英文名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.客户英文地址).HasColumnType("text");
            entity.Property(e => e.客户账号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户邮箱)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.客户邮编)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.总经理意见).HasColumnType("text");
            entity.Property(e => e.总经理日期).HasColumnType("datetime");
            entity.Property(e => e.总经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.支付币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.本公司传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.本公司名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.本公司地址).HasColumnType("text");
            entity.Property(e => e.本公司委托代理人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.本公司开户银行)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.本公司法定代表人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.本公司电话)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.本公司英文名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.本公司英文地址).HasColumnType("text");
            entity.Property(e => e.本公司账号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.本公司邮编)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.正唛).HasColumnType("text");
            entity.Property(e => e.确认回传电话).HasColumnType("text");
            entity.Property(e => e.签订地点)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签订时间).HasColumnType("datetime");
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.解决纠纷方式).HasColumnType("text");
            entity.Property(e => e.货样).HasColumnType("text");
            entity.Property(e => e.运输方式及费用).HasColumnType("text");
            entity.Property(e => e.违约责任).HasColumnType("text");
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.附件).HasColumnType("text");
            entity.Property(e => e.验货).HasColumnType("text");
            entity.Property(e => e.验货质量报告).HasColumnType("text");
            entity.Property(e => e.验货费用).HasColumnType("text");
        });

        modelBuilder.Entity<购销合同明细>(entity =>
        {
            entity.ToTable("购销合同明细");
            entity.HasKey(e => e.Id);

            entity.HasIndex(e => e.合同编号, "IX_购销合同明细");

            entity.HasIndex(e => new { e.外销合同号, e.合同编号 }, "IX_购销合同明细_1");

            entity.HasIndex(e => e.产品编号, "IX_购销合同明细_2");

            entity.HasIndex(e => new { e.合同编号, e.厂家编号 }, "IX_购销合同明细_3");

            entity.HasIndex(e => new { e.合同编号, e.Id }, "IX_购销合同明细_4");

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Oem号)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("OEM号");
            entity.Property(e => e.一级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.二级类别)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.交期更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.人民币金额).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.包装方式)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.单价).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.厂家号1)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号2)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家号3)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.发票号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.唛头).HasColumnType("text");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.外销合同号)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.外销金额).HasColumnType("numeric(18, 4)");
            entity.Property(e => e.客户号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.序号)
                .HasMaxLength(3)
                .IsUnicode(false);
            entity.Property(e => e.换汇成本).HasColumnType("money");
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.明细币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.海关编码)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.目标采购价).HasColumnType("money");
            entity.Property(e => e.类别)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.类型2)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.退税金额).HasColumnType("money");
            entity.Property(e => e.金额).HasColumnType("numeric(18, 4)");
        });

        modelBuilder.Entity<购销合同监视>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.修改人)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.修改时间).HasColumnType("datetime");
            entity.Property(e => e.合同编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.操作类型)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.机器名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<购销合同附件>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.合同编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.文件内容).HasColumnType("image");
            entity.Property(e => e.文件名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<贸易采购报价单>(entity =>
        {
            entity.HasKey(e => e.报价单号);

            entity.ToTable("贸易采购报价单");

            entity.Property(e => e.报价单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.价格条款)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.单位抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户传真)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<贸易采购报价单view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("贸易采购报价单View");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.价格条件)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.供应商简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.做工说明)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.包装说明)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.参考图片).HasColumnType("image");
            entity.Property(e => e.含税)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.国别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.报价单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.报价有效期).HasColumnType("datetime");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.生产周期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<贸易采购报价单明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.价格条件)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.供应商简称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.供应商编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.做工说明)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.包装说明)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.单位)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.参考图片).HasColumnType("image");
            entity.Property(e => e.含税)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.报价单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.报价有效期).HasColumnType("datetime");
            entity.Property(e => e.生产周期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.起订量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<费用项目>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.费用项目1)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("费用项目");
        });

        modelBuilder.Entity<辅料计划主表>(entity =>
        {
            entity.HasKey(e => e.计划号);

            entity.ToTable("辅料计划主表");

            entity.Property(e => e.计划号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.来源传递单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<辅料计划主表view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("辅料计划主表View");

            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.加工单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.操作人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.计划号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<辅料计划基准交期view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("辅料计划基准交期View");

            entity.Property(e => e.订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
        });

        modelBuilder.Entity<辅料计划明细>(entity =>
        {
            entity.HasKey(e => new { e.计划号, e.序号 }).HasName("PK_辅助计划明细");

            entity.ToTable("辅料计划明细");

            entity.Property(e => e.计划号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Mtuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("MTuuid");
            entity.Property(e => e.Sku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.下推合同号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.供应商)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.图片).HasColumnType("image");
            entity.Property(e => e.处理)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.实际完成时间).HasColumnType("datetime");
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.辅料大类)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.采购合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.领出日期)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.领用人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<辅料计划明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("辅料计划明细View");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.供应商)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.计划号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.辅料大类)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.采购合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.领用人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<辅料采购>(entity =>
        {
            entity.HasKey(e => e.采购编号);

            entity.ToTable("辅料采购");

            entity.Property(e => e.采购编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.下单人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审核ok).HasColumnName("审核OK");
            entity.Property(e => e.审核人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.本公司抬头)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.生产单位)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.联系人)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.联系电话)
                .HasMaxLength(64)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.送货地点)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<辅料采购明细>(entity =>
        {
            entity.HasKey(e => new { e.采购编号, e.序号 });

            entity.ToTable("辅料采购明细");

            entity.Property(e => e.采购编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.SourceId).HasColumnName("SourceID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.质量要求)
                .HasMaxLength(180)
                .IsUnicode(false);
        });

        modelBuilder.Entity<进仓通知>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.仓库联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.仓库联系电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.工厂传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.工厂电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂联系人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.手机)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.联系人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.联系电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.送货日期).HasColumnType("datetime");
            entity.Property(e => e.送货时刻)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.通知单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<进仓通知明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.交期更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.发运方式更改)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.外销id).HasColumnName("外销ID");
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.更改人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.更改数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.毛净重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.纸箱尺码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.通知单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
        });

        modelBuilder.Entity<退换货单>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.厂家名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂家编号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.客户传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户联系人)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.退货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.退货日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<退换货单明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.合同编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.退换货原因).HasColumnType("text");
            entity.Property(e => e.退货单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.采购id).HasColumnName("采购ID");
            entity.Property(e => e.验货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<退税确认表>(entity =>
        {
            entity.HasKey(e => e.确认单号);

            entity.ToTable("退税确认表");

            entity.Property(e => e.确认单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.到账日期).HasColumnType("datetime");
            entity.Property(e => e.制单日期).HasColumnType("datetime");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.相关订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<退税表>(entity =>
        {
            entity.HasKey(e => e.发票号);

            entity.ToTable("退税表");

            entity.Property(e => e.发票号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.出口日期).HasColumnType("datetime");
            entity.Property(e => e.制单员)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.报关单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.报单日期).HasColumnType("datetime");
            entity.Property(e => e.登记日期).HasColumnType("datetime");
            entity.Property(e => e.确认单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.退税日期).HasColumnType("datetime");
        });

        modelBuilder.Entity<退税表view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("退税表View");

            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.出口日期).HasColumnType("datetime");
            entity.Property(e => e.到账日期).HasColumnType("datetime");
            entity.Property(e => e.发票号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.发票日期).HasColumnType("smalldatetime");
            entity.Property(e => e.客户简称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.报关单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.报关品名).HasColumnType("text");
            entity.Property(e => e.报单日期).HasColumnType("datetime");
            entity.Property(e => e.登记日期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.退税日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<邮件内容表>(entity =>
        {
            entity.HasKey(e => e.邮件id);

            entity.ToTable("邮件内容表");

            entity.Property(e => e.邮件id)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("邮件ID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.邮件内容).HasColumnType("image");
        });

        modelBuilder.Entity<邮件发件箱>(entity =>
        {
            entity.HasKey(e => e.邮件id);

            entity.ToTable("邮件发件箱");

            entity.Property(e => e.邮件id)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("邮件ID");
            entity.Property(e => e.Cc地址)
                .HasColumnType("text")
                .HasColumnName("CC地址");
            entity.Property(e => e.From名称)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FROM名称");
            entity.Property(e => e.From地址)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasColumnName("FROM地址");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.To地址)
                .HasMaxLength(200)
                .IsUnicode(false)
                .HasColumnName("TO地址");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.主题)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.发送时间).HasColumnType("datetime");
            entity.Property(e => e.标签)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.注释)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.状态)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<邮件地址管理>(entity =>
        {
            entity.HasKey(e => e.邮件地址);

            entity.ToTable("邮件地址管理");

            entity.Property(e => e.邮件地址)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.国别)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.管理员处理时间).HasColumnType("datetime");
            entity.Property(e => e.转发业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.转发经理)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.邮件来源)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.邮址人名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门经理转发时间).HasColumnType("datetime");
        });

        modelBuilder.Entity<邮件垃圾箱>(entity =>
        {
            entity.HasKey(e => e.邮件id);

            entity.ToTable("邮件垃圾箱");

            entity.Property(e => e.邮件id)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("邮件ID");
            entity.Property(e => e.Cc地址)
                .HasColumnType("text")
                .HasColumnName("CC地址");
            entity.Property(e => e.From名称)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FROM名称");
            entity.Property(e => e.From地址)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasColumnName("FROM地址");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.To地址)
                .HasColumnType("text")
                .HasColumnName("TO地址");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员回复时间).HasColumnType("datetime");
            entity.Property(e => e.业务员回复签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员是否已读)
                .HasMaxLength(10)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.业务员签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员阅读时间).HasColumnType("datetime");
            entity.Property(e => e.主题)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.接收时间).HasColumnType("datetime");
            entity.Property(e => e.时区)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.标签)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.注释)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.状态)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.管理员签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.管理员转发时间).HasColumnType("datetime");
            entity.Property(e => e.管理员转发类型)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.邮件时间).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门经理阅读时间).HasColumnType("datetime");
            entity.Property(e => e.阅读人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.阅读时间).HasColumnType("datetime");
        });

        modelBuilder.Entity<邮件收件箱>(entity =>
        {
            entity.HasKey(e => e.邮件id);

            entity.ToTable("邮件收件箱");

            entity.Property(e => e.邮件id)
                .HasMaxLength(20)
                .IsUnicode(false)
                .HasColumnName("邮件ID");
            entity.Property(e => e.Cc地址)
                .HasColumnType("text")
                .HasColumnName("CC地址");
            entity.Property(e => e.From名称)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("FROM名称");
            entity.Property(e => e.From地址)
                .HasMaxLength(100)
                .IsUnicode(false)
                .HasColumnName("FROM地址");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.To地址)
                .HasColumnType("text")
                .HasColumnName("TO地址");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员回复时间).HasColumnType("datetime");
            entity.Property(e => e.业务员回复签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员是否已读)
                .HasMaxLength(10)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.业务员签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员阅读时间).HasColumnType("datetime");
            entity.Property(e => e.主题)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.接收时间).HasColumnType("datetime");
            entity.Property(e => e.时区)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.标签)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.注释)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.状态)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.管理员签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.管理员转发时间).HasColumnType("datetime");
            entity.Property(e => e.管理员转发类型)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.邮件时间).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门经理阅读时间).HasColumnType("datetime");
            entity.Property(e => e.阅读人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.阅读时间).HasColumnType("datetime");
        });

        modelBuilder.Entity<部门表>(entity =>
        {
            entity.HasKey(e => e.部门名称);

            entity.ToTable("部门表");

            entity.Property(e => e.部门名称)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.中文地址)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.英文名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.英文地址)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.部门经理)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(5)
                .IsUnicode(false);
        });

        modelBuilder.Entity<采购加工合同>(entity =>
        {
            entity.HasKey(e => e.合同号);

            entity.ToTable("采购加工合同");

            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.供方代表人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.供方传真)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.供方名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.供方电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.供方简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.供方编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.合同条款).HasColumnType("text");
            entity.Property(e => e.合同类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.审批领导)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.审核ok).HasColumnName("审核OK");
            entity.Property(e => e.工厂po号)
                .HasMaxLength(80)
                .IsUnicode(false)
                .HasColumnName("工厂PO号");
            entity.Property(e => e.币别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.来源计划号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签订地址)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.超料采购原因)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.采购类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.需方代表人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.需方传真)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.需方名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.需方简称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<采购加工合同view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("采购加工合同VIEW");

            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.供方简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制单日期).HasColumnType("datetime");
            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.合同类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.品名简述)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.订单号)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<采购加工合同明细>(entity =>
        {
            entity.HasKey(e => new { e.合同号, e.序号 });

            entity.ToTable("采购加工合同明细");

            entity.HasIndex(e => new { e.产品编号, e.产品名称, e.产品规格, e.门幅, e.颜色, e.花型编号 }, "IX_采购加工合同明细");

            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.FromId).HasColumnName("FromID");
            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("HTMXUUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Sku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.交货时间)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.加工类型)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.历史价格)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.品牌)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.图片备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工艺流水号)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.平方单价)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.材质)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单明细id).HasColumnName("生产传递单明细ID");
            entity.Property(e => e.种类)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.花型图片).HasColumnType("image");
            entity.Property(e => e.花型编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.计价方式)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<采购加工合同明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("采购加工合同明细VIEW");

            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("HTMXUUID");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.供方简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制单员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.合同类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.外型尺寸)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.币别)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.花型编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<采购加工合同明细汇总view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("采购加工合同明细汇总View");

            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<采购加工合同辅料明细>(entity =>
        {
            entity.HasKey(e => new { e.合同号, e.序号 });

            entity.ToTable("采购加工合同辅料明细");

            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.发料人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.描述)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<采购申请表>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("采购申请表");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.总经理审核意见).HasColumnType("text");
            entity.Property(e => e.总经理审核日期).HasColumnType("datetime");
            entity.Property(e => e.总经理签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.申请日期).HasColumnType("datetime");
            entity.Property(e => e.申请部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.组长审核意见).HasColumnType("text");
            entity.Property(e => e.组长审核日期).HasColumnType("datetime");
            entity.Property(e => e.组长签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购主管审核意见).HasColumnType("text");
            entity.Property(e => e.采购主管审核日期).HasColumnType("datetime");
            entity.Property(e => e.采购主管签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购周期)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.采购完成时间)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<采购申请表明细>(entity =>
        {
            entity.HasKey(e => new { e.Uuid, e.序号 });

            entity.ToTable("采购申请表明细");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("uuid");
            entity.Property(e => e.序号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<银行账主表>(entity =>
        {
            entity.HasKey(e => e.对账单号);

            entity.ToTable("银行账主表");

            entity.HasIndex(e => new { e.公司, e.年月 }, "IX_银行账主表").IsUnique();

            entity.Property(e => e.对账单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.制单日期).HasColumnType("datetime");
            entity.Property(e => e.审核ok).HasColumnName("审核OK");
            entity.Property(e => e.年月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<银行账余额表>(entity =>
        {
            entity.HasKey(e => new { e.公司, e.年月 });

            entity.ToTable("银行账余额表");

            entity.Property(e => e.公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.年月)
                .HasMaxLength(8)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
        });

        modelBuilder.Entity<银行账明细>(entity =>
        {
            entity.HasKey(e => new { e.对账单号, e.序号 });

            entity.ToTable("银行账明细");

            entity.Property(e => e.对账单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.事项摘要)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.公司)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.凭证编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.年月)
                .HasMaxLength(6)
                .IsUnicode(false);
            entity.Property(e => e.日期)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<销售单>(entity =>
        {
            entity.HasKey(e => e.Uuid).HasName("PK_销售单_1");

            entity.ToTable("销售单");

            entity.Property(e => e.Uuid)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.出库单状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.出库状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.发货日期).HasColumnType("datetime");
            entity.Property(e => e.司机电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.客户地址)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.客户电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.已开发票号码)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新时间).HasColumnType("datetime");
            entity.Property(e => e.物流公司)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理审核)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理审核信息)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.财务审核)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.财务审核信息)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.销售单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<销售单明细>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("销售单明细");

            entity.Property(e => e.Uuid)
                .HasMaxLength(36)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.袋贴数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.销售单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<销售合同>(entity =>
        {
            entity.HasKey(e => e.合同号);

            entity.ToTable("销售合同");

            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.买方代表)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.买方名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.买方地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.买方电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.买方简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.卖方代表)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.卖方电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.卖方简称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.合同条款).HasColumnType("text");
            entity.Property(e => e.合同类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签订地址)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.销售平台)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<销售合同1229>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.买方代表)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.买方名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.买方地址)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.买方电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.买方简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.卖方代表)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.卖方电话)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.卖方简称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.合同条款).HasColumnType("text");
            entity.Property(e => e.合同类型)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.商品描述)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签订地址)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.销售平台)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<销售合同明细>(entity =>
        {
            entity.HasKey(e => new { e.合同号, e.序号 });

            entity.ToTable("销售合同明细");

            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.单箱数)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.历史价格)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.原产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false)
                .HasComment("对应导入时的产品数量");
            entity.Property(e => e.客户产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工艺)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.扣眼数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.挂钩)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.花型编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.袋子)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.袋贴数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<销售合同明细view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("销售合同明细VIEW");

            entity.Property(e => e.Htmxuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("htmxuuid");
            entity.Property(e => e.Id).HasColumnName("ID");
            entity.Property(e => e.Mxid).HasColumnName("MXID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.买方名称)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.买方简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.交货日期).HasColumnType("datetime");
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品条码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.流转码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签订地址)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.销售平台)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<销售合同明细汇总view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("销售合同明细汇总View");

            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<长沙浴帘贴纸>(entity =>
        {
            entity.HasKey(e => e.Uuid);

            entity.ToTable("长沙浴帘贴纸");

            entity.Property(e => e.Uuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("UUID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.厂商)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.商品简名)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.商品编码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.尺寸)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.批次号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新日期).HasColumnType("datetime");
            entity.Property(e => e.款式abc)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("款式ABC");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面料产品库>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.条形码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.箱重Kgs).HasColumnName("箱重(KGS)");
            entity.Property(e => e.花型中文名称)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.花型稿图)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.规格)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面料出入库报表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.修改记录).HasColumnType("text");
            entity.Property(e => e.出入库)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.出库匹数).HasColumnType("money");
            entity.Property(e => e.出库米数).HasColumnType("money");
            entity.Property(e => e.单价).HasColumnType("money");
            entity.Property(e => e.单位)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.品名)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.完整订单号)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.文件名)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.新建日期).HasColumnType("datetime");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.绑定订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.颜色或花型)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面料加工单>(entity =>
        {
            entity.HasKey(e => e.加工单号);

            entity.ToTable("面料加工单");

            entity.Property(e => e.加工单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.交期).HasColumnType("datetime");
            entity.Property(e => e.价格条款)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.其他)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.加工单位)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.加工单位传真)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.加工单位电话)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.包装方式)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.品质要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审核ok).HasColumnName("审核OK");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.注意事项)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.运输方式)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.送货地址联系人)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面料加工单明细>(entity =>
        {
            entity.HasKey(e => new { e.加工单号, e.序号 });

            entity.ToTable("面料加工单明细");

            entity.Property(e => e.加工单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.加工内容)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.半成品门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.成品门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量浮动范围)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.明细备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.花型名称)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.花型图片).HasColumnType("image");
            entity.Property(e => e.花型编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.面料规格)
                .HasMaxLength(200)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面料计划>(entity =>
        {
            entity.HasKey(e => e.计划号);

            entity.ToTable("面料计划");

            entity.HasIndex(e => e.日期, "IX_面料计划");

            entity.Property(e => e.计划号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.审批领导)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.来源传递单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.计划内容).HasColumnType("image");
            entity.Property(e => e.订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面料计划view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("面料计划View");

            entity.Property(e => e.下单日期).HasColumnType("datetime");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.加工单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.审批ok).HasColumnName("审批OK");
            entity.Property(e => e.审批状态)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.客户订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工厂交期).HasColumnType("datetime");
            entity.Property(e => e.操作人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.数量)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.签审状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.计划号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面料计划明细>(entity =>
        {
            entity.HasKey(e => new { e.计划号, e.序号 });

            entity.ToTable("面料计划明细");

            entity.HasIndex(e => new { e.工厂简称, e.产品名称, e.产品规格, e.工序, e.门幅, e.颜色, e.花型编号 }, "IX_面料计划明细");

            entity.Property(e => e.计划号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Mtuuid)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("MTuuid");
            entity.Property(e => e.Sku)
                .HasMaxLength(50)
                .IsUnicode(false)
                .HasColumnName("SKU");
            entity.Property(e => e.下推合同号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.产品数量).HasComment("下单数量（产品数量）=计划用量-库存数量");
            entity.Property(e => e.产品类别)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.图片).HasColumnType("image");
            entity.Property(e => e.处理)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.实际完成时间).HasColumnType("datetime");
            entity.Property(e => e.工厂简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.库存数量).HasComment("库存数量为做计划时所查的库存，非即时库存，不即时更新");
            entity.Property(e => e.数量单位)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.生产传递单明细id).HasColumnName("生产传递单明细ID");
            entity.Property(e => e.花型编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.采购合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.面料类型)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.领用人)
                .HasMaxLength(96)
                .IsUnicode(false);
            entity.Property(e => e.颜色)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面料订购合同>(entity =>
        {
            entity.HasKey(e => e.合同号);

            entity.ToTable("面料订购合同");

            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.交货时间)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.供方名称)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.供方简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.供方编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.供方联系人)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.审核ok).HasColumnName("审核OK");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.需方简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.需方联系人)
                .HasMaxLength(32)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面料订购合同明细>(entity =>
        {
            entity.HasKey(e => new { e.合同号, e.序号 });

            entity.ToTable("面料订购合同明细");

            entity.Property(e => e.合同号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.名称)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.数量单位)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.花型图片).HasColumnType("image");
            entity.Property(e => e.花型编号)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.要求)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.规格)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面料进度表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.克重)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.尺码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.工序)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.更新人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.更新时间).HasColumnType("datetime");
            entity.Property(e => e.缩率)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.计划用量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.跟单员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.进仓数)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.进行中数量)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.门幅)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.预完成日期).HasColumnType("datetime");
            entity.Property(e => e.颜色)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<面辅料成本表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.匹数).HasColumnType("money");
            entity.Property(e => e.单价).HasColumnType("money");
            entity.Property(e => e.品名)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.数量).HasColumnType("money");
            entity.Property(e => e.新建人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.类型)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.编辑人)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
        });

        modelBuilder.Entity<预录单登记表>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.业务员编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.报关单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.收到日期).HasColumnType("datetime");
            entity.Property(e => e.经办人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.部门编号)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.预录单号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<预算单>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(10)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.公司名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.币别)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.部门名称)
                .HasMaxLength(10)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.预算单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.预算月份)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.预算金额).HasColumnType("money");
        });

        modelBuilder.Entity<预算单明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.总经理日期).HasColumnType("datetime");
            entity.Property(e => e.总经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.责任人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.费用金额).HasColumnType("money");
            entity.Property(e => e.费用项目)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.部门)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.预算单号)
                .HasMaxLength(30)
                .IsUnicode(false);
        });

        modelBuilder.Entity<预算默认项目>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.责任人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.费用金额).HasColumnType("money");
            entity.Property(e => e.费用项目)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.部门)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<领款报销>(entity =>
        {
            entity.HasKey(e => e.报销单号);

            entity.ToTable("领款报销");

            entity.Property(e => e.报销单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.使用人员).HasColumnType("text");
            entity.Property(e => e.原始发票号码)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.发票金额).HasColumnType("money");
            entity.Property(e => e.合同号及用途)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.实际付款时间).HasColumnType("datetime");
            entity.Property(e => e.客户简称)
                .HasMaxLength(32)
                .IsUnicode(false);
            entity.Property(e => e.录入员)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.总经理意见).HasColumnType("text");
            entity.Property(e => e.总经理日期).HasColumnType("datetime");
            entity.Property(e => e.总经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.所属公司)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.摘要)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.支付币别)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.支付方式)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.支付金额).HasColumnType("money");
            entity.Property(e => e.支付银行)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.收发票日期).HasColumnType("datetime");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.票据号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.约定付款期)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.经办人)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.经理意见).HasColumnType("text");
            entity.Property(e => e.经理日期).HasColumnType("datetime");
            entity.Property(e => e.经理签名)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.财务意见).HasColumnType("text");
            entity.Property(e => e.财务日期).HasColumnType("datetime");
            entity.Property(e => e.财务签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.银行账号)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.领款人)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.领款单位)
                .HasMaxLength(150)
                .IsUnicode(false);
        });

        modelBuilder.Entity<领款报销明细>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.序号)
                .HasMaxLength(5)
                .IsUnicode(false);
            entity.Property(e => e.报销单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.说明)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.金额).HasColumnType("money");
            entity.Property(e => e.项目)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<领款报销附件>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.报销单号)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.文件内容).HasColumnType("image");
            entity.Property(e => e.文件名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<验货报告>(entity =>
        {
            entity.HasKey(e => e.验货单号);

            entity.ToTable("验货报告");

            entity.Property(e => e.验货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.业务员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.公司抬头)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.备注).HasColumnType("text");
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.验货人员)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<验货报告view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("验货报告View");

            entity.Property(e => e.MxId).HasColumnName("MxID");
            entity.Property(e => e.不合格问题)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.业务员名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品分类)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.处理意见)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.日期).HasColumnType("datetime");
            entity.Property(e => e.检验结果)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.状态)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.部门名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.验货人员)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.验货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.验货种类)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<验货明细>(entity =>
        {
            entity.HasKey(e => new { e.验货单号, e.序号 });

            entity.ToTable("验货明细");

            entity.Property(e => e.验货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.Fromid).HasColumnName("FROMID");
            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.Md5)
                .HasMaxLength(40)
                .IsUnicode(false)
                .HasColumnName("MD5");
            entity.Property(e => e.不合格问题)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品分类)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品名称)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.产品编号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.产品规格)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.厂家简称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.处理意见)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.备注)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.检验结果)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.生产部门)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.订单号)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.验货日期).HasColumnType("datetime");
            entity.Property(e => e.验货种类)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<验货申请单签审view>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("验货申请单签审VIEW");

            entity.Property(e => e.一级日期).HasColumnType("datetime");
            entity.Property(e => e.一级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.三级日期).HasColumnType("datetime");
            entity.Property(e => e.三级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.二级日期).HasColumnType("datetime");
            entity.Property(e => e.二级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.五级日期).HasColumnType("datetime");
            entity.Property(e => e.五级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据号码)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.单据名称)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.四级日期).HasColumnType("datetime");
            entity.Property(e => e.四级签名)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        modelBuilder.Entity<验货附件>(entity =>
        {
            entity.HasKey(e => e.Id);

            entity.Property(e => e.Id)
                .ValueGeneratedOnAdd()
                .HasColumnName("ID");
            entity.Property(e => e.序号)
                .HasMaxLength(4)
                .IsUnicode(false);
            entity.Property(e => e.附件名称)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.验货单号)
                .HasMaxLength(50)
                .IsUnicode(false);
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
