Unit HxdMng;

Interface

Uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxCheckBox, cxCurrencyEdit, RM_dset,
  RM_dbset, RM_class, cxGridCustomPopupMenu, cxGridPopupMenu, ADODB,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, StdCtrls, Buttons,
  cxDropDownEdit, cxCalendar, cxContainer, cxTextEdit, cxMaskEdit,
  ExtCtrls, AutoPnl, DateUtils, ComCtrls, Menus, cxBlobEdit;

Type
  TFrmHxdMng = Class(TForm)
    AutoPanel1: TAutoPanel;
    Bevel2: TBevel;
    Bevel3: TBevel;
    Bevel1: TBevel;
    Label1: TLabel;
    Label2: TLabel;
    FldBox: TcxComboBox;
    Rb0: TRadioButton;
    Rb1: TRadioButton;
    Rb2: TRadioButton;
    Chk1: TCheckBox;
    Chk2: TCheckBox;
    cxDate1: TcxDateEdit;
    cxDate2: TcxDateEdit;
    SeeBtn: TBitBtn;
    ExitBtn: TBitBtn;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    View1HXDH: TcxGridDBColumn;
    Level1: TcxGridLevel;
    HxdQry: TADOQuery;
    HxdQrys: TDataSource;
    GridMenu1: TcxGridPopupMenu;
    RMReport1: TRMReport;
    RMHxdQry: TRMDBDataSet;
    BarPnl: TAutoPanel;
    Label3: TLabel;
    PBar: TProgressBar;
    PopupMenu1: TPopupMenu;
    LyMnu: TMenuItem;
    THMnu: TMenuItem;
    TSMnu: TMenuItem;
    HxMnu: TMenuItem;
    EdtBtn: TBitBtn;
    Z1: TMenuItem;
    View1TTJC: TcxGridDBColumn;
    View1FPH: TcxGridDBColumn;
    View1FPRQ: TcxGridDBColumn;
    View1KHJC: TcxGridDBColumn;
    View1HWMC: TcxGridDBColumn;
    View1CKKA: TcxGridDBColumn;
    View1CKJE: TcxGridDBColumn;
    View1RMBJE: TcxGridDBColumn;
    View1THRQ: TcxGridDBColumn;
    View1HXRQ: TcxGridDBColumn;
    View1TSJE: TcxGridDBColumn;
    View1TSRQ: TcxGridDBColumn;
    View1YWYMC: TcxGridDBColumn;
    View1HDGS: TcxGridDBColumn;
    View1Memo: TcxGridDBColumn;
    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure FormCreate(Sender: TObject);
    Procedure SeeBtnClick(Sender: TObject);
    Procedure Chk1Click(Sender: TObject);
    Procedure Chk2Click(Sender: TObject);
    Procedure ExitBtnClick(Sender: TObject);
    procedure LyMnuClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure EdtBtnMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Z1Click(Sender: TObject);
  Private
    { Private declarations }
    Procedure ShowPnl;
    Procedure HidePnl;
    function GetView1CurHxdh:string;  //返回当前的核销单号
  Public
    { Public declarations }
  End;

Var
  FrmHxdMng: TFrmHxdMng;

Implementation

Uses MyPublic, HXD_REG, PreviewForm, Sv_Data, Values;

{$R *.dfm}

Procedure TFrmHxdMng.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = fsMdiChild Then Action := caFree;
End;

Procedure TFrmHxdMng.FormCreate(Sender: TObject);
Begin
  cxDate1.Date := GoMonth(MonFirstDay(Date), -6);
  cxDate2.Date := MonEndDay(Date);
  FldBox.ItemIndex := 0;
End;

Procedure TFrmHxdMng.ShowPnl;
Begin
  BarPnl.Left := (Width - BarPnl.Width) Div 2;
  BarPnl.Top := (Height - BarPnl.Height) Div 2;
  BarPnl.Visible := True;
  BarPnl.BringToFront;
  PBar.Position := 0;
  Application.ProcessMessages;
End;

Procedure TFrmHxdMng.HidePnl;
Begin
  BarPnl.Visible := False;
  BarPnl.SendToBack;
  Application.ProcessMessages;
End;

Procedure TFrmHxdMng.SeeBtnClick(Sender: TObject);
Var
  Fld, Cond: String;
  Cnt: Integer;
Begin
  If SeeBtn.Enabled = False Then Exit;
  Try
    SeeBtn.Enabled := False;
    If HxdQry.Active Then HxdQry.Close;
    With HxdQry Do Begin
      SQL.Clear;
      SQL.Add('Where (1=1)');
      If Rb1.Checked Then
        SQL.Add(' and (IsNULL(使用情况,0)=1)')
      Else
        If Rb2.Checked Then
        SQL.Add(' and (IsNULL(使用情况,0)=0)');
      Fld := '';
      If FldBox.ItemIndex <> -1 Then
        Fld := Trim(FldBox.Properties.Items[FldBox.itemIndex]);
      If Fld <> '' Then Begin
        If (Chk1.Checked) And (YearOf(cxDate1.Date) > 1910) Then Begin
          SQL.Add(' and (Convert(varchar(8),' + Fld + ',112)>=' + addYH(cxDate1.Date) + ')');
        End;
        If (Chk2.Checked) And (YearOf(cxDate2.Date) > 1910) Then Begin
          SQL.Add(' and (Convert(varchar(8),' + Fld + ',112)<=' + addYH(cxDate2.Date) + ')');
        End;
      End;
      Cond := SQL.Text;
      SQL.Insert(0, 'Select * From 核销单');
      If Fld <> '' Then
        SQL.Add('Order By ' + Fld + ' DESC,核销单号 DESC ');
      Cnt := GetRecCount('核销单', '核销单号', Cond);
      PBar.Max := Cnt;
      ShowPnl;
      View1.BeginUpdate;
      Try
        If Cnt = 0 Then Begin
          Open;
        End
        Else Begin
          Open;
          While RecordCount < Cnt Do
            Application.ProcessMessages;
          Application.ProcessMessages;
          PBar.Position := PBar.Max;
        End;
      Except
        CopyTo(SQL.Text);
        ShowADOCError;
      End;
    end;
  Finally
    SeeBtn.Enabled := True;
    View1.EndUpdate;
    HidePnl;
  End;
End;

Procedure TFrmHxdMng.Chk1Click(Sender: TObject);
Begin
  CxDate1.Enabled := Chk1.Checked;
  SeeBtn.Click;
End;

Procedure TFrmHxdMng.Chk2Click(Sender: TObject);
Begin
  CxDate2.Enabled := Chk2.Checked;
  SeeBtn.Click;
End;

Procedure TFrmHxdMng.ExitBtnClick(Sender: TObject);
Begin
  Close;
End;

function TFrmHxdMng.GetView1CurHxdh:string;  //返回当前的核销单号
var
  Kdx:Integer;
  Hxdh:string;
begin
  Result:='';
  Kdx:=View1.GetItemIndex('核销单号');
  if Kdx=-1 then Exit;
  if View1.Controller.SelectedRowCount=0 then Exit;
  Hxdh:=VariantAsString(View1.Controller.SelectedRecords[0].Values[Kdx]);
  Result:=Trim(Hxdh);
end;

procedure TFrmHxdMng.LyMnuClick(Sender: TObject);
var
  Hxdh:string;
  aTag:Integer;
begin
  aTag:=(Sender as TMenuItem).Tag;
  Hxdh:=GetView1CurHxdh;  //返回当前的核销单号
  if Hxdh='' then Exit;
  OpenHxd(Hxdh,aTag,False,HxdQry);
end;

procedure TFrmHxdMng.PopupMenu1Popup(Sender: TObject);
begin
  LyMnu.Enabled:=View1.Controller.SelectedRowCount>0;
  THMnu.Enabled:=View1.Controller.SelectedRowCount>0;
  TSMnu.Enabled:=View1.Controller.SelectedRowCount>0;
  HXMnu.Enabled:=View1.Controller.SelectedRowCount>0;
end;

procedure TFrmHxdMng.EdtBtnMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  px,py:Integer;
  pp:TPoint;
  Ctl:TControl;
begin
  Ctl:=(Sender as TControl);
  px:=Ctl.Left;
  py:=Ctl.Top+Ctl.Height;
  while Assigned(Ctl.Parent) and (Ctl.Parent<>Ctl.Owner) do begin
    px:=px+Ctl.Parent.Left;
    py:=py+Ctl.Parent.Top;
    Ctl:=Ctl.Parent;
  end;
  pp.X:=px;
  pp.Y:=py;
  pp:=ClientToScreen(pp);
  PopupMenu1.Popup(pp.X,pp.Y);
end;

procedure TFrmHxdMng.Z1Click(Sender: TObject);
var
  Kdx:Integer;
  Hxdh:string;
  OldZF:Boolean;
  Qry:TADOQuery;
begin
  Kdx:=View1.GetItemIndex('核销单号');
  if Kdx=-1 then Exit;
  if View1.Controller.SelectedRowCount=0 then Exit;
  Hxdh:=VariantAsString(View1.Controller.SelectedRecords[0].Values[Kdx]);
  Hxdh:=Trim(Hxdh);
  if Hxdh='' then Exit;
  Kdx:=View1.GetItemIndex('是否作废');
  if Kdx=-1 then Exit;
  OldZF:=VariantAsBoolean(View1.Controller.SelectedRecords[0].Values[Kdx]);
  if MessageDlg('您确实想将['+Hxdh+']'+IIF(OldZF=False,'作废','取消作废')+'吗?',mtWarning,[mbYes,mbCancel],0)<>mrYes then Exit;
  OldZF:=not OldZF;

  Qry:=TADOQuery.Create(Self);
  Qry.Connection:=SvData.ADOC;
  Qry.SQL.Text:='UpDate 核销单';
  Qry.SQL.Add('  Set 是否作废='+iif(OldZF,'1','0'));
  Qry.SQL.Add('Where 核销单号='+addYH(Hxdh));
  try
    try
      Qry.ExecSQL;
      SampleData(HxdQry,'是否作废',OldZF);
    except
      ShowADOCError;
    end;

  finally
    Qry.Free;
  end;
end;

End.

