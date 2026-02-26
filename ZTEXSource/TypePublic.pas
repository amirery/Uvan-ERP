unit TypePublic;

interface

Uses SysUtils, Messages, Classes;

Type
  TBllState = (btEdit,btForceEdit, btReadOnly, btExamine);  //编辑,强制可编辑,只读,审批
  TQsResult = (QrPass,QrunPass,QrStop,QsNone);       //通过不通过中止,未审   //签审状态:未提交，待审, 已撤消，审批中，已退回，已通过，已中止
  TCKD_Lx   = (ML_LLD,FL_LLD,NET_LLD,NM_CKD,SALE_CKD_EN,SALE_CKD_CN);  //面料领料单，辅料领料单，正常出库单,外销销售出库单，内销销售出库单
  TkcCPLX   = (kcML, kcFL, kcBCP, kcCP, kcTM);    //库存产品类型:面料、辅料、半成品、成品、条码
  TAccType  = (atCash,atBank);   //现金，银行
  TQSMode   = (qmSingle,qmBatch);  //签审模式：单一模式；批量签审模式
  TRCKOpenMode = (omAuto,omJCCX,omCCCX) ;     //入出库查询打开模式
  TCkSMType = (smCPRK,smCPCK);   //成品扫码入库，成品扫码出库

implementation

uses
  Sv_Data,DFSQEdt,FhSqd_Edt, CJKLD_Edt,BLsqdEdt;

initialization
  RegisterClass(TFrmDFSQ);   //电放申请单
  RegisterClass(TFrmFhSqdEdt);   //发货申请单
  RegisterClass(TFrmCjkldEdt);   //裁剪开料单
  RegisterClass(TFrmBLsqbEdt);   //备料申请表

finalization
  UnregisterClass(TFrmDFSQ);
  UnregisterClass(TFrmFhSqdEdt);
  UnregisterClass(TFrmCjkldEdt);
  UnregisterClass(TFrmBLsqbEdt);

end.
