unit Emplo_Mng;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Base_Frm, ExtCtrls, AutoPnl, cxControls, cxContainer, cxEdit, cxImage,
  cxTextEdit, cxMemo, cxRichEdit, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxPC, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ADODB, ComCtrls, Menus, cxLookAndFeelPainters, StdCtrls, cxButtons,
  cxCheckBox, cxGridCustomPopupMenu, cxGridPopupMenu, cxDBEdit, dxGDIPlusClasses,
  cxGeometry, ShellAPI ;

type
  TFrmEmploMng = class(TFrmBase)
    pnlTop: TAutoPanel;
    PnlMain: TAutoPanel;
    PnlLeft: TAutoPanel;
    PnlRight: TAutoPanel;
    Splitter1: TSplitter;
    reFeatures: TcxRichEdit;
    Splitter2: TSplitter;
    cxPYTab: TcxTabControl;
    cdsMain: TADOQuery;
    dsMain: TDataSource;
    OpenTimer: TTimer;
    MsgPnl: TAutoPanel;
    pBar: TProgressBar;
    BtnAdd: TcxButton;
    BtnEdt: TcxButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxButton1: TcxButton;
    cxDBImage1: TcxDBImage;
    cdsImg: TADOQuery;
    dsImg: TDataSource;
    PopupMenu1: TPopupMenu;
    L1: TMenuItem;
    S1: TMenuItem;
    cxButton2: TcxButton;
    freshImg: TImage;
    SaveDialog1: TSaveDialog;
    GridSaveMenu: TPopupMenu;
    SaveGridStyleMnu: TMenuItem;
    LoadGridStyleMnu: TMenuItem;
    GridSplitN1: TMenuItem;
    ReCreateStyleMnu: TMenuItem;
    ClearGridStyleMnu: TMenuItem;
    cxGrid1: TcxGrid;
    View1: TcxGridDBTableView;
    Level1: TcxGridLevel;
    View1XM: TcxGridDBColumn;
    View1XB: TcxGridDBColumn;
    View1BIRTH: TcxGridDBColumn;
    View1IDCARD: TcxGridDBColumn;
    View1MZ: TcxGridDBColumn;
    View1BYYJ: TcxGridDBColumn;
    View1ZGXL: TcxGridDBColumn;
    View1HF: TcxGridDBColumn;
    View1DBColumn9: TcxGridDBColumn;
    View1RZRQ: TcxGridDBColumn;
    View1HTDQRQ: TcxGridDBColumn;
    View1SysID: TcxGridDBColumn;
    View1BH: TcxGridDBColumn;
    grp1: TGroupBox;
    lstBox1: TListBox;
    procedure OpenTimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxPYTabDrawTab(AControl: TcxCustomTabControl; ATab: TcxTab;
      var DefaultDraw: Boolean);
    procedure cxPYTabChange(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure BtnAddClick(Sender: TObject);
    procedure BtnEdtClick(Sender: TObject);
    procedure View1CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cdsMainAfterOpen(DataSet: TDataSet);
    procedure L1Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure freshImgClick(Sender: TObject);
    procedure S1Click(Sender: TObject);
    procedure SaveGridStyleMnuClick(Sender: TObject);
    procedure LoadGridStyleMnuClick(Sender: TObject);
    procedure ReCreateStyleMnuClick(Sender: TObject);
    procedure ClearGridStyleMnuClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure View1DblClick(Sender: TObject);
    procedure View1CellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
    procedure lstBox1DblClick(Sender: TObject);
  private
    { Private declarations }
    MainTbl:string;
    KeyFld:string;
    FldLst:string;
    OldSysID:string;
    procedure OpenData;  //打开数据
    procedure OpenImageData(SysID:string); //打开图像数据
    procedure LoadEmploInfoTemplte;  //装载信息模板
    procedure ReplaceInFeatures(const ATokenStr, S: string);
    Procedure ReplaceImageData;  //替换图片数据
    procedure ReplaceOtherData;  //替换其他的文本数据
  public
    { Public declarations }
  end;

var
  FrmEmploMng: TFrmEmploMng;

implementation

uses Sv_Data, MyPublic, Values, Grid_Style, Emplo_Edt, DsetOpr, uAttach;

{$R *.dfm}

procedure TFrmEmploMng.BtnAddClick(Sender: TObject);
begin
  inherited;
  OpenEmploEdit('',cdsMain);
end;

procedure TFrmEmploMng.BtnEdtClick(Sender: TObject);
var
  SysID:string;
begin
  inherited;
//  if View1.Controller.SelectedRowCount=0 then begin
//    MessageWarning('要编辑数据,请选择一条记录');
//    Exit;
//  end;
  if cdsMain.Active=False then Exit;
  SysID := DsetOpr.GetS(cdsMain,'SysID');
  OpenEmploEdit(SysID,cdsMain);
end;

procedure TFrmEmploMng.cdsMainAfterOpen(DataSet: TDataSet);
begin
  inherited;
  OpenImageData(DsetOpr.GetS(cdsMain,'SysID'));  //打开图像数据
end;

procedure TFrmEmploMng.ClearGridStyleMnuClick(Sender: TObject);
begin
  inherited;
//  Grid_Style.ClearGridStyle(View1);
end;

procedure TFrmEmploMng.cxButton1Click(Sender: TObject);
var
  Kdx,Idx:Integer;
  SysID,DelIDs:string;
  Qry:TADOQuery;
begin
  inherited;
  Kdx := View1.GetItemIndex('SysID');
  if Kdx=-1 then Exit;
//  if IsManager=False then begin
//    MessageError('要删除数据,必须有管理人员权限!');
//    Exit;
//  end;
  if View1.Controller.SelectedRowCount=0 then begin
    MessageWarning('要删除数据,请先选择记录!');
    Exit;
  end;
  if MessageYesCancel(Format('您确认想删除该 %d 条记录吗',[View1.Controller.SelectedRowCount]))<>mrYes then Exit;

  DelIDs := '';
  For Idx:=0 to View1.Controller.SelectedRowCount-1 do begin
    SysID := DsetOpr.toS(View1.Controller.SelectedRows[Idx].Values[Kdx]);
    if DelIDs<>'' then DelIDs := DelIDs + ',';
    DelIDs := DelIDs + AddYH(SysID);
  end;
  if DelIDs='' then Exit;
  DelIDs := '('+DelIDs+')';
  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Add('Delete From '+ MainTbl);
    Qry.SQL.Add('Where SysID in '+ DelIDs);
    try
      Qry.ExecSQL;
      View1.Controller.DeleteSelection;
      MessageInformation('删除成功!');
    except
      ShowADOCError('删除失败!');
    end;  
  finally
    Qry.Free;
  end;
end;

procedure TFrmEmploMng.cxButton2Click(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmEmploMng.cxPYTabChange(Sender: TObject);
begin
  inherited;
  OpenData;  //打开数据
end;

procedure TFrmEmploMng.cxPYTabDrawTab(AControl: TcxCustomTabControl;
  ATab: TcxTab; var DefaultDraw: Boolean);
begin
  inherited;
  if ATab.Index=cxPYTab.TabIndex then begin
    ATab.Color := clYellow;
  end;
end;

procedure TFrmEmploMng.FormCreate(Sender: TObject);
begin
  inherited;
  cxPYTab.TabIndex := 0 ;
  MainTbl:='Sys员工信息表';
  KeyFld:='SysID';
  FldLst := '编号,姓名,所属公司,所属部门,性别,出生年月,身份证号,民族,最高学历,婚否,入职类型,入职日期,合同到期日期,删除,SysID,基本工资 ';
  Grid_Style.LoadGridStyle(View1);
  
end;

procedure TFrmEmploMng.FormDestroy(Sender: TObject);
begin
  cxGrid1.Free;
  inherited;
end;

procedure TFrmEmploMng.FormResize(Sender: TObject);
begin
  inherited;
  cxPYTab.Width := 20 ;
end;

procedure TFrmEmploMng.freshImgClick(Sender: TObject);
begin
  inherited;
  OpenData;
end;

procedure TFrmEmploMng.L1Click(Sender: TObject);
var
  Dlg:TOpenDialog;
  Qry:TADOQuery;
  Fld:TBlobField;
begin
  inherited;
  Dlg := TOpenDialog.Create(Self);
  Qry := TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select * From  S_默认条款或内容 ';
    Qry.SQL.Add('Where 主表名='+addYH(MainTbl));

    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter := '模板文件(*.RTF)|*.rtf|所有文件(*.*)|*.*';
    Dlg.FilterIndex := 0 ;
    Dlg.DefaultExt := '.rtf';
    Dlg.FileName := 'ListingEmplo.rtf';
    if Dlg.Execute then begin
      Qry.Open;
      if Qry.RecordCount=0 then
        Qry.Append;
      DsetOpr.SampleData(Qry,'主表名',MainTbl);
      DsetOpr.SampleData(Qry,'最新修改人',PuserName);
      DsetOpr.SampleData(Qry,'最新修改日期',Now);
      if not (Qry.State in [dsInsert,dsEdit]) then Qry.Edit;
      Fld := TBlobField(Qry.FieldByName('默认内容'));
      Fld.LoadFromFile(Dlg.FileName);
      Qry.Post;
    end;
  finally
    Dlg.Free;
    Qry.Free;
  end;
end;

procedure TFrmEmploMng.LoadEmploInfoTemplte;   //装载信息模板
var
  Qry:TADOQuery;
  Stm:TMemoryStream;
begin
  Qry:=TADOQuery.Create(Self);
  Stm := TMemoryStream.Create;
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select 默认内容 From  S_默认条款或内容 ';
    Qry.SQL.Add('Where 主表名='+addYH(MainTbl));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      TBlobField(Qry.Fields[0]).SaveToStream(Stm);
      reFeatures.Lines.BeginUpdate;
      try
        Stm.Position := 0 ;
        reFeatures.Lines.Clear;
        reFeatures.Properties.StreamModes := [];
        reFeatures.Lines.LoadFromStream(Stm);
        reFeatures.Properties.StreamModes := [resmSelection];

//        if DMRealtorWorld.clHomesAndAgents.Locate('ID', DMRealtorWorld.clHomesAndHomes.FieldByName('AgentID').AsInteger, []) then
//          InitializeFeaturesOfAgent;
//        InitializeFeaturesOfHouse;
      finally
        reFeatures.Lines.EndUpdate;
      end;
    end;
    Qry.Close;
  finally
    Stm.Free;
    Qry.Free;
  end;   

end;

procedure TFrmEmploMng.LoadGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.LoadGridStyle(View1);
end;

procedure TFrmEmploMng.lstBox1DblClick(Sender: TObject);
var
  sFile,SysID:string;
begin
  inherited;
  SysID := GetSS(cdsMain,'SysID');
  sFile := DownAttachFile(lstBox1,'Sys员工信息表',SysID,True);

  LockWindowUpdate(Self.Handle);
  try
    shellexecute(handle,'open',pchar(sFile),nil,nil,sw_show);
  finally
    LockWindowUpdate(0);
  end;
  Self.Refresh;
end;

procedure TFrmEmploMng.OpenData; //打开数据
var
  Depts:string;
begin
  if MainTbl='' then Exit;
  Depts := GetFldValue('F_工资部门分配表','部门范围','姓名='+addYH(PuserName));
  if Depts='' then begin
     DSQL.Text := 'INSERT INTO F_工资部门分配表 (编码,姓名,部门范围) ';
     DSQL.Add(Format('VALUES (''01'',''%s'',''$'')',[PuserName]));
     RunSQL(DSQL);
     Depts := '行政';
    // MessageError(Format('没有设置“%s”的工资管理范围,请在“基础代码库->工资部门分配表”中设置！',[PuserName]));
  end;
  Depts :=','+Depts+',';

  if isAdmin or IsManager then begin
    Depts := '$';  //全部部门
  end;

  MsgPnl.ShowPnlCenter;
  try
    pBar.Position := 0 ;
    pBar.Update;
    if cdsMain.Active then cdsMain.Close;
    cdsMain.SQL.Clear;
    cdsMain.SQL.Add('Select '+ FldLst);
    cdsMain.SQL.Add('  From '+ MainTbl +' A ');
    cdsMain.SQL.Add('  Where 1=1 ');
    if cxPYTab.TabIndex>0 then begin
      cdsMain.SQL.Add('  and 拼音码 Like ' + AddYH(cxPYTab.Tabs[cxPYTab.tabIndex].Caption+'%') );
    end;
    if IsManager=False then begin
      cdsMain.SQL.Add('  and isNULL(删除,0)<>1 ');
    end;
    if Pos('$',Depts)>0 then begin   //不包含部门
      cdsMain.SQL.Add('    and CHARINDEX(所属部门,'+AddYH(Depts)+')=0 ');
    end else begin     //包含部门
      cdsMain.SQL.Add('    and CHARINDEX(所属部门,'+AddYH(Depts)+')>0 ');
    end;
    cdsMain.SQL.Add('  Order By 编号,姓名 ');
    cdsMain.ExecuteOptions := [];
    cdsMain.Open;
  finally
    MsgPnl.HidePnl;
  end;
end;

procedure TFrmEmploMng.OpenImageData(SysID: string);  //打开图像数据
begin
  if SysID='' then begin
    SysID := GetSS(cdsMain,'SysID');
  end;
  if SameText(OldSysID,SysID)=True then Exit;
  OldSysID := SysID;
  if cdsImg.Active then cdsImg.Close;
  cdsImg.SQL.Clear;
  cdsImg.SQL.Add('Select * From '+ MainTbl);
  cdsImg.SQL.Add('Where SysID='+addYH(SysID));
  try
    cdsImg.Open;
  except
    ShowADOCError('打开照片时出错:');
  end;
  LoadEmploInfoTemplte;   //装载信息模板
//  ReplaceImageData;   //替换图片数据
  ReplaceOtherData;  //替换其他的文本数据
  FreshAttachList(lstBox1,'Sys员工信息表',SysID);
end;

procedure TFrmEmploMng.OpenTimerTimer(Sender: TObject);
begin
  inherited;
  OpenTimer.Enabled := False;
  OpenData; //打开数据
end;

procedure TFrmEmploMng.ReCreateStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.CreateGridStyle(View1);
end;

procedure TFrmEmploMng.ReplaceImageData;   //替换图片数据
var
  AStream: TStringStream;
  APhoto: TcxImage;
  AImage: TcxBitmap;
  ASelLength: Integer;
  AName, APhone, AMail,TmpFile: string;
begin
  ASelLength := Length('__照片__');
  reFeatures.SelStart := reFeatures.FindTexT('__照片__', 0, -1, []);
  reFeatures.SelLength := ASelLength;
  APhoto := TcxImage.Create(Self);
  AImage := TcxBitmap.CreateSize(100, 120);
  try
    TmpFile := 'c:\TmpImage.jpg';
    TBlobField(cdsImg.FieldByName('照片')).SaveToFile(TmpFile);
    APhoto.Picture.LoadFromFile(TmpFile);
    AImage.cxCanvas.FillRect(AImage.ClientRect, clWindow);
    AImage.Canvas.StretchDraw(cxRectInflate(AImage.ClientRect, -5, -5), APhoto.Picture.Graphic);
    AStream := TStringStream.Create(dxBitmapToRTF(AImage));
    try
      reFeatures.ActiveProperties.StreamModes := [resmSelection];
      reFeatures.Lines.LoadFromStream(AStream);
    finally
      AStream.Free;
    end;
    DeleteFile(TmpFile);
  finally
    AImage.Free;
    APhoto.Free;
  end;
end;

procedure TFrmEmploMng.ReplaceInFeatures(const ATokenStr, S: string);
var
  ASelLength: Integer;
  FindStart:Integer;
begin
  ASelLength := Length(ATokenStr);
  FindStart := reFeatures.FindTexT(ATokenStr, 0, -1, []);
  if (FindStart=-1) then Exit;    //没找到
  reFeatures.SelStart := FindStart;
  reFeatures.SelLength := ASelLength;
  reFeatures.SelText := S;
end;

procedure TFrmEmploMng.ReplaceOtherData;  //替换其他的文本数据
var
  Idx:Integer;
  Fld,sValue:string;
begin
  if cdsImg.Active=False then Exit;
  for Idx := 0 to cdsImg.FieldCount - 1 do begin
    Fld := cdsImg.Fields[Idx].FieldName;
    sValue := cdsImg.Fields[Idx].AsString;
    ReplaceInFeatures('__'+Fld+'__',sValue);
  end;
end;

procedure TFrmEmploMng.S1Click(Sender: TObject);
var
  Dlg:TSaveDialog;
  toFile:String;
  Qry:TADOQuery;
begin
  toFile :='';
  Dlg := TSaveDialog.Create(Self);
  try
    Dlg.InitialDir := ExtractFilePath(ParamStr(0));
    Dlg.Filter := '模板文件(*.RTF)|*.rtf|所有文件(*.*)|*.*';
    Dlg.FilterIndex := 0 ;
    Dlg.DefaultExt := '.rtf';
    Dlg.FileName := 'ListingEmplo.rtf';
    Dlg.Options := [ofOverwritePrompt,ofHideReadOnly,ofEnableSizing];
    if Dlg.Execute then begin
      toFile := Dlg.FileName;
    end;
  finally
    Dlg.Free;
  end;
  if toFile='' then Exit;

  Qry:=TADOQuery.Create(Self);
  try
    Qry.Connection := SvData.ADOC;
    Qry.SQL.Text := 'Select 默认内容 From  S_默认条款或内容 ';
    Qry.SQL.Add('Where 主表名='+addYH(MainTbl));
    Qry.Open;
    if Qry.RecordCount>0 then begin
      if Qry.Fields[0].IsNull=False then begin
        TBlobField(Qry.Fields[0]).SaveToFile(toFile);
        MessageConfirmation('导出文件为:'+toFile);
      end else begin
        MessageWarning('模板内容为空,请先装载模板!');
      end;
    end else begin
      MessageWarning('没有登记过模板,请先装载模板!');
    end;
    Qry.Close;
  finally
    Qry.Free;
  end;
end;

procedure TFrmEmploMng.SaveGridStyleMnuClick(Sender: TObject);
begin
  inherited;
  Grid_Style.SaveGridStyle(View1);
end;

procedure TFrmEmploMng.View1CellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
  var AHandled: Boolean);
begin
  inherited;
  OpenImageData('');  //打开图像数据
end;

procedure TFrmEmploMng.View1CustomDrawCell(Sender: TcxCustomGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
  var ADone: Boolean);
var
  Col:Integer;
  isDEL:Boolean;
begin
  inherited;
  Col := View1.GetColumnByFieldName('删除').Index;
  if Col=-1 then Exit;
  isDEL := DsetOpr.toB(AViewInfo.GridRecord.Values[Col]);
  if isDel then begin
    ACanvas.Font.Style := [fsStrikeOut];
  end;
end;

procedure TFrmEmploMng.View1DblClick(Sender: TObject);
begin
  inherited;
  BtnEdt.Click;
end;

procedure TFrmEmploMng.View1FocusedRecordChanged(Sender: TcxCustomGridTableView;
  APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
  ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if cdsMain.Active=False then Exit;
  if Assigned(AFocusedRecord)=False then Exit;
  OpenImageData(DsetOpr.GetS(cdsMain,'SysID'));  //打开图像数据
end;

end.
