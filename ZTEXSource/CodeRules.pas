unit CodeRules;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AutoPnl, Buttons, StdCtrls, DB, ADODB;

Type
  TBillType = (cbBJD{报价单}, cbDYD{打样单}, cbJJD{寄件单}, cbWXHT{外销合同}, cbCGTask{采购任务单},
               cbFEE{费用单}, cbGCXJD{工厂询价单}, cbNXHT{内销合同},cbFPH{发票号}, cbRKD{入库单},
               cbCKD{出库单}, cbSD{水单}, cbSKRec{收款记录}, cbFKRec{付款记录},
               cbProduct{产品编号}, cbEnClient{国外客户}, cbCNClient{国内工厂},
               cbWarnInfo{提醒消息} );

function GetNewBillNo(BillType:TBillType;CurcdsMain:TDataSet):string;  //获取新的单据编号

procedure WriteClientBillNo(BillType:TBillType;CurcdsMain:TDataSet);    //根据当前单据信息编写公开单据号

implementation

uses Sv_Data, MyPublic, Values;

function GetNewBillNo(BillType:TBillType;CurcdsMain:TDataSet):string;  //获取新的单据编号
var
  TblName, FldName, DefaLeft: String;
begin
  Result := '';
   case BillType of
     cbBJD: begin
              TblName := '报价单';
              FldName := '报价单号';
              DefaLeft := 'Qtt'+ FormatDateTime('yyyymm',Date);
              Result := GetNextMaxNo(TblName,FldName,DefaLeft,3);
            end;
     cbDYD: begin
              TblName := '打样单';
              FldName := '打样编号';
              DefaLeft := 'SPO'+ FormatDateTime('yyyymm',Date);
              Result := GetNextMaxNo(TblName,FldName,DefaLeft,3);
            end;
     cbJJD: begin
              TblName := '样品表';
              FldName := '样品单号';
              DefaLeft := 'SPL'+ FormatDateTime('yyyymm',Date);
              Result := GetNextMaxNo(TblName,FldName,DefaLeft,3);
            end;
     cbWXHT:begin
              TblName := '外销合同';
              FldName := '合同号';
              DefaLeft := 'TP'+ FormatDateTime('yymm',Date);
              Result := GetNextMaxNo(TblName,FldName,DefaLeft,3);
            end;
     cbCGTask: ;
     cbFEE: ;
     cbGCXJD: ;
     cbNXHT: ;
     cbFPH: ;
     cbRKD: ;
     cbCKD: ;
     cbSD: ;
     cbSKRec: ;
     cbFKRec: ;
     cbProduct: ;
     cbEnClient: ;
     cbCNClient: ;
     cbWarnInfo{提醒消息}: begin
              TblName := '提醒消息';
              FldName := '编号';
              DefaLeft := 'TX'+ FormatDateTime('yy',Date);
              Result := GetNextMaxNo(TblName,FldName,DefaLeft,6);
            end;
   end;


end;

procedure WriteClientBillNo(BillType:TBillType;CurcdsMain:TDataSet);    //根据当前单据信息编写公开单据号
var
  khJC,DefaLeft,NewNo:string;
  TblName, FldName: String;
begin
   FldName := '公开单据号';
   if CurcdsMain.Active=False then Exit;
   if CurcdsMain.FindField('公开单据号')=nil then begin
     MessageWarning(CurcdsMain.Name + '不存在"公开单据号"字段');
     Exit;
   end;
   khJC := GetSS(CurcdsMain,'客户简称');
   DefaLeft := khJC + FormatDateTime('yyyy',Date);

   case BillType of
     cbBJD: begin
              TblName := '报价单';
              NewNo := GetNextMaxNo(TblName,FldName,DefaLeft,3);
              SampleData(CurcdsMain,FldName,NewNo);
            end;
     cbDYD: begin
              TblName := '打样单';
              NewNo := GetNextMaxNo(TblName,FldName,DefaLeft,3);
              SampleData(CurcdsMain,FldName,NewNo);
            end;
     cbJJD: begin
              TblName := '样品表';
              NewNo := GetNextMaxNo(TblName,FldName,DefaLeft,3);
              SampleData(CurcdsMain,FldName,NewNo);
            end;
     cbWXHT:begin
              TblName := '外销合同';
              NewNo := GetNextMaxNo(TblName,FldName,DefaLeft,3);
              SampleData(CurcdsMain,FldName,NewNo);
            end;
     cbCGTask: ;
     cbFEE: ;
     cbGCXJD: ;
     cbNXHT: ;
     cbFPH: ;
     cbRKD: ;
     cbCKD: ;
     cbSD: ;
     cbSKRec: ;
     cbFKRec: ;
     cbProduct: ;
     cbEnClient: ;
     cbCNClient: ;
   end;


end;

end.
