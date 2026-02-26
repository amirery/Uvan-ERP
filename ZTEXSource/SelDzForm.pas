Unit SelDzForm;

Interface

Uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, fcButton, fcImgBtn, ComCtrls, Buttons, fcLabel, Db,
  ADODB, RM_class, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxGraphics, siComp, siLngLnk;

Type
  TzypNeoBorderIcons = Array[1..4] Of Boolean;

  TFrmSelDz = Class(TForm)
    DzLBTbl: TADODataSet;
    XyzTkTbl: TADOQuery;
    MainPanel: TPanel;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    SpeedButton1: TSpeedButton;
    PageList: TPageControl;
    TabSheet1: TTabSheet;
    Bevel1: TBevel;
    Checkboxlabel: TfcLabel;
    fcLabel1: TfcLabel;
    CSeleFileBtn: TSpeedButton;
    SpeedButton3: TSpeedButton;
    fcLabel2: TfcLabel;
    fcLabel3: TfcLabel;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    fcLabel4: TfcLabel;
    fcLabel5: TfcLabel;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    fcLabel6: TfcLabel;
    SpeedButton8: TSpeedButton;
    fcLabel7: TfcLabel;
    SpeedButton9: TSpeedButton;
    fcLabel8: TfcLabel;
    SpeedButton10: TSpeedButton;
    fcLabel9: TfcLabel;
    SpeedButton11: TSpeedButton;
    fcLabel10: TfcLabel;
    SpeedButton12: TSpeedButton;
    Checkboxbtn: TfcImageBtn;
    fcImageBtn1: TfcImageBtn;
    fcImageBtn2: TfcImageBtn;
    fcImageBtn3: TfcImageBtn;
    fcImageBtn4: TfcImageBtn;
    fcImageBtn5: TfcImageBtn;
    fcImageBtn6: TfcImageBtn;
    fcImageBtn7: TfcImageBtn;
    fcImageBtn8: TfcImageBtn;
    fcImageBtn9: TfcImageBtn;
    fcImageBtn10: TfcImageBtn;
    TabSheet2: TTabSheet;
    fcLabel11: TfcLabel;
    SpeedButton13: TSpeedButton;
    fcLabel12: TfcLabel;
    SpeedButton14: TSpeedButton;
    fcLabel13: TfcLabel;
    SpeedButton15: TSpeedButton;
    fcLabel14: TfcLabel;
    SpeedButton16: TSpeedButton;
    fcLabel15: TfcLabel;
    SpeedButton17: TSpeedButton;
    fcLabel16: TfcLabel;
    SpeedButton18: TSpeedButton;
    fcLabel17: TfcLabel;
    SpeedButton19: TSpeedButton;
    fcLabel18: TfcLabel;
    SpeedButton20: TSpeedButton;
    fcLabel19: TfcLabel;
    SpeedButton21: TSpeedButton;
    fcImageBtn11: TfcImageBtn;
    fcImageBtn12: TfcImageBtn;
    fcImageBtn13: TfcImageBtn;
    fcImageBtn14: TfcImageBtn;
    fcImageBtn15: TfcImageBtn;
    fcImageBtn16: TfcImageBtn;
    fcImageBtn17: TfcImageBtn;
    fcImageBtn18: TfcImageBtn;
    fcImageBtn19: TfcImageBtn;
    TabSheet3: TTabSheet;
    fcLabel20: TfcLabel;
    SpeedButton22: TSpeedButton;
    fcLabel21: TfcLabel;
    SpeedButton23: TSpeedButton;
    fcLabel22: TfcLabel;
    SpeedButton24: TSpeedButton;
    fcLabel23: TfcLabel;
    SpeedButton25: TSpeedButton;
    fcLabel24: TfcLabel;
    SpeedButton26: TSpeedButton;
    fcLabel25: TfcLabel;
    SpeedButton27: TSpeedButton;
    fcLabel26: TfcLabel;
    SpeedButton28: TSpeedButton;
    fcLabel27: TfcLabel;
    SpeedButton29: TSpeedButton;
    fcLabel28: TfcLabel;
    SpeedButton30: TSpeedButton;
    fcImageBtn20: TfcImageBtn;
    fcImageBtn21: TfcImageBtn;
    fcImageBtn22: TfcImageBtn;
    fcImageBtn23: TfcImageBtn;
    fcImageBtn24: TfcImageBtn;
    fcImageBtn25: TfcImageBtn;
    fcImageBtn26: TfcImageBtn;
    fcImageBtn27: TfcImageBtn;
    fcImageBtn28: TfcImageBtn;
    TabSheet4: TTabSheet;
    fcLabel29: TfcLabel;
    SpeedButton31: TSpeedButton;
    fcLabel30: TfcLabel;
    SpeedButton32: TSpeedButton;
    fcLabel31: TfcLabel;
    SpeedButton33: TSpeedButton;
    fcLabel32: TfcLabel;
    SpeedButton34: TSpeedButton;
    fcLabel33: TfcLabel;
    SpeedButton35: TSpeedButton;
    fcLabel34: TfcLabel;
    SpeedButton36: TSpeedButton;
    fcLabel35: TfcLabel;
    SpeedButton37: TSpeedButton;
    fcLabel36: TfcLabel;
    SpeedButton38: TSpeedButton;
    fcLabel37: TfcLabel;
    SpeedButton39: TSpeedButton;
    fcImageBtn29: TfcImageBtn;
    fcImageBtn30: TfcImageBtn;
    fcImageBtn31: TfcImageBtn;
    fcImageBtn32: TfcImageBtn;
    fcImageBtn33: TfcImageBtn;
    fcImageBtn34: TfcImageBtn;
    fcImageBtn35: TfcImageBtn;
    fcImageBtn36: TfcImageBtn;
    fcImageBtn37: TfcImageBtn;
    Panel1: TPanel;
    Led1: TfcImageBtn;
    Led2: TfcImageBtn;
    Led3: TfcImageBtn;
    RunBtn: TfcImageBtn;
    fcImageBtn38: TfcImageBtn;
    fcImageBtn39: TfcImageBtn;
    FphComBox: TcxComboBox;
    siLangLinked1: TsiLangLinked;

    Procedure FormClose(Sender: TObject; Var Action: TCloseAction);
    Procedure Led1MouseEnter(Sender: TObject);
    Procedure Led1MouseLeave(Sender: TObject);
    Procedure FormShow(Sender: TObject);
    Procedure CheckboxbtnClick(Sender: TObject);
    Procedure CheckboxlabelClick(Sender: TObject);
    Procedure CSeleFileBtnClick(Sender: TObject);
    Procedure CheckboxlabelMouseEnter(Sender: TObject);
    Procedure CheckboxlabelMouseLeave(Sender: TObject);
    Procedure RunBtnClick(Sender: TObject);
    Procedure Led1Click(Sender: TObject);
    Procedure SpeedButton1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
  Private
    { Private declarations }
    CurMxGs: Integer; //当前明细数据格式
  Public
    { Public declarations }
    DataMxLx: Integer; //打印单证明细数据格式
    Procedure FreshCaption; //刷新单证列表
    Function FindObjByTag(ObjectTag: Integer; ObjectLx: Integer): TObject;
    Function FindObjByName(ObjName: String): TObject;
    Procedure SaveRptInfo(SetLbl: TfcLabel); //保存单证文件名信息
  End;

Var
  FrmSelDz: TFrmSelDz;

Implementation

Uses Values, MyPublic, SetRptFileForm, Sv_Data,  
  PreviewForm, BillManager, Wait;

{$R *.DFM}
Const
  cIconTop = 6;


Function TFrmSelDz.FindObjByTag(ObjectTag: Integer; ObjectLx: Integer): TObject;
Var
  i, j: Integer;
  tab: TtabSheet;
Begin
  Result := Nil;
  For j := 0 To PageList.PageCount - 1 Do
  Begin
    tab := PageList.Pages[j];
    For i := 0 To Tab.ControlCount - 1 Do
    Begin
      Case ObJectLx Of
        1: //查找检查框
          If Tab.Controls[i].Tag = ObjectTag Then
            If Tab.Controls[i] Is TfcImageBtn Then
            Begin
              Result := Tab.Controls[i];
              Break;
            End;
        2: //查找标题
          If Tab.Controls[i].Tag = ObjectTag Then
            If Tab.Controls[i] Is TfcLabel Then
            Begin
              Result := Tab.Controls[i];
              Break;
            End;
        3: //查找按钮
          If Tab.Controls[i].Tag = ObjectTag Then
            If Tab.Controls[i] Is TSpeedButton Then
            Begin
              Result := Tab.Controls[i];
              Break;
            End;
        Else
          Break;
      End;
    End;
  End;
End;

Function TFrmSelDz.FindObjByName(ObjName: String): TObject;
Var
  i, j: Integer;
  tab: TtabSheet;
Begin
  ObjName := UpperCase(ObjName);
  Result := Nil;
  For j := 0 To PageList.PageCount - 1 Do
  Begin
    tab := PageList.Pages[j];
    For i := 0 To Tab.ControlCount - 1 Do
    Begin
      If UpperCase(Tab.Controls[i].Name) = ObjName Then
      Begin
        Result := Tab.Controls[i];
        Break;
      End;
    End;
  End;
End;

Procedure TFrmSelDz.FreshCaption; //刷新单证列表
Var
  Btn: TFcImageBtn;
  Obj: TObject;
  Lbl: TfcLabel;
  Ntag: Integer;
  i, j: Integer;
  tab: TtabSheet;
  SetCaption, SetFile: String;
  OldCursor: TCursor;
Begin
  OldCurSor := Screen.Cursor;
  Screen.Cursor := CrHourGlass;
  DzLbTbl.Open;
  For j := 0 To PageList.PageCount - 1 Do
  Begin
    tab := PageList.Pages[j];
    For i := 0 To Tab.ControlCount - 1 Do
    Begin
      If Tab.Controls[i] Is TFcLabel Then
      Begin
        Lbl := Tab.Controls[i] As TFcLabel;
        Ntag := Lbl.Tag;
        If DzLbTbl.Locate('控件名称', Lbl.Name, [loCaseInsensitive]) Then
        Begin
          SetCaption := Trim(DzLbTbl.FieldByName('单证标题').AsString);
          SetFile := Trim(DzLbTbl.FieldByName('单证文件名').AsString);
          Lbl.Caption := SetCaption;
          Lbl.Hint := SetFile;
        End
        Else
        Begin
          DzLbTbl.Append;
          DzLbTbl.FieldByName('控件名称').AsString := Lbl.Name;
          DzLbTbl.FieldByName('单证标题').AsString := Lbl.Caption;
          DzLbTbl.FieldByName('单证文件名').AsString := Lbl.Hint;
          If DzLbTbl.Modified Then
            DzLbTbl.Post;
        End;
        Lbl.Hint := Trim(Lbl.Hint);
        Lbl.Enabled := Lbl.Hint <> '';
        Obj := FindObjByTag(Ntag, 1);
        If Obj <> Nil Then
        Begin
          Btn := Obj As TFcImageBtn;
          Btn.Down := False;
          Btn.Enabled := Lbl.Hint <> '';
        End;
      End;
    End;
  End;
  DzLbTbl.Close;
  Screen.Cursor := OldCursor;
End;

Procedure TFrmSelDz.FormClose(Sender: TObject; Var Action: TCloseAction);
Begin
  If FormStyle = FsMDIChild Then
    Action := CaFree;
End;

Procedure TFrmSelDz.Led1MouseEnter(Sender: TObject);
Begin
  (Sender As TfcImageBtn).Color := ClGreen;
End;

Procedure TFrmSelDz.Led1MouseLeave(Sender: TObject);
Begin
  (Sender As TfcImageBtn).Color := ClWindow;
End;

Procedure TFrmSelDz.FormShow(Sender: TObject);
Var
  OldCursor: TCursor;
  LastFph:string;
  Kdx:Integer;
Begin
  OldCurSor := Screen.Cursor;
  Screen.Cursor := CrHourGlass;
  FreshCaption; //刷新单证列表
  FreshComboBox(FphComBox.Properties.Items,'信用证条款','发票号');  //刷新单证号列表
  Screen.Cursor := OldCurSor;
  If (CurMxGs < 1) Or (CurMxGs > 3) Then
    CurMxGs := 1; //当前明细数据格式
  Led1.Down := CurMxGs = 1;
  Led2.Down := CurMxGs = 2;
  Led3.Down := CurMxGs = 3;
  LastFph:=Get_Prop(GetComputerName+'上次单证号码');
  Kdx:=FphComBox.Properties.Items.IndexOf(LastFph);
  if Kdx=-1 then Kdx:=0;
  FphComBox.ItemIndex:=Kdx;
End;

Procedure TFrmSelDz.CheckboxbtnClick(Sender: TObject);
Var
  Obj: TObject;
  Btn: TfcImageBtn;
  Lbl: TfcLabel;
  nTag: Integer;
  AFile: String;
Begin
  Btn := Sender As TfcImageBtn;
  nTag := Btn.Tag;
  Obj := FindObjByTag(Ntag, 2);
  If Obj = Nil Then
  Begin
    Btn.Down := False;
    Exit;
  End;
  Lbl := Obj As TfcLabel;
  AFile := Trim(Lbl.Hint);
  If Not ReportExist(AFile) Then
  Begin
    Btn.Down := False;
    ShowMessage('警告:报表文件' + #13 + AFile + #13 + '不存在,请检查');
    Exit;
  End;
End;

Procedure TFrmSelDz.CheckboxlabelClick(Sender: TObject);
Var
  Obj: TObject;
  Btn: TfcImageBtn;
  Lbl: TfcLabel;
  nTag: Integer;
  AFile: String;
Begin
  Lbl := Sender As TfcLabel;
  nTag := Lbl.Tag;
  Obj := FindObjByTag(Ntag, 1);
  If Obj = Nil Then
  Begin
    Exit;
  End;
  Btn := Obj As TfcImageBtn;
  Btn.Down := Not Btn.Down;
  If Btn.Down Then
  Begin
    AFile := Trim(Lbl.Hint);
    If Not ReportExist(AFile) Then
    Begin
      Btn.Down := False;
      ShowMessage('警告:报表文件' + #13 + AFile + #13 + '不存在,请检查');
      Exit;
    End;
  End;
End;

Procedure TFrmSelDz.CSeleFileBtnClick(Sender: TObject);
Var
  Obj: TObject;
  Btn: TfcImageBtn;
  Lbl: TfcLabel;
  nTag: Integer;
  FrmSetRptFile: TFrmSetRptFile;
Begin
  Ntag := (Sender As TSpeedButton).Tag;
  Obj := FindObjByTag(Ntag, 2);
  If Obj <> Nil Then
  Begin
    Lbl := Obj As TfcLabel;
    FrmSetRptFile := TFrmSetRptFile.Create(Application);
    With FrmSetRptFile Do
    Begin
      Edit1.Text := Lbl.Caption;
      ComboEdit1.Text := Lbl.Hint;
      If ShowModal = MrOk Then
      Begin
        Lbl.Caption := Trim(Edit1.Text);
        Lbl.Hint := Trim(ComboEdit1.Text);
        Lbl.Enabled := Lbl.Hint <> '';
        SaveRptInfo(Lbl); //保存至数据库
        Obj := FindObjByTag(Ntag, 1);
        If Obj <> Nil Then
        Begin
          Btn := Obj As TfcImageBtn;
          Btn.Enabled := Lbl.Enabled;
        End;
      End;
      Free;
    End;
  End;
End;

Procedure TFrmSelDz.SaveRptInfo(SetLbl: TfcLabel); //保存单证文件名信息
Begin
  Try
    DzLbTbl.Open;
  Except
    Exit;
  End;
  With DzLbTbl Do
  Begin
    If Not Locate('控件名称', SetLbl.Name, [loCaseInsensitive]) Then
      Append;
    Edit;
    FieldByName('控件名称').AsString := SetLbl.Name;
    FieldByName('单证标题').AsString := SetLbl.Caption;
    FieldByName('单证文件名').AsString := SetLbl.Hint;
    If Modified Then
      Post;
    SaveDataSet(DzLbTbl);
    Close;
  End;
End;

Procedure TFrmSelDz.CheckboxlabelMouseEnter(Sender: TObject);
Var
  Lbl: TfcLabel;
Begin
  Lbl := Sender As TfcLabel;
  Lbl.Font.Color := ClBlue;
  If Assigned(Lbl.Parent) Then
    Bevel1.Parent := Lbl.Parent;
  Bevel1.Left := Lbl.Left - 2;
  Bevel1.Top := Lbl.Top - 4;
  Bevel1.Height := Lbl.Height + 8;
  Bevel1.Width := Lbl.Width + 4;
  Bevel1.Visible := True;
  Lbl.BringToFront;
End;

Procedure TFrmSelDz.CheckboxlabelMouseLeave(Sender: TObject);
Var
  Lbl: TfcLabel;
Begin
  Bevel1.Visible := False;
  Lbl := Sender As TfcLabel;
  Lbl.Font.Color := ClBlack;
End;

Procedure TFrmSelDz.RunBtnClick(Sender: TObject);
Var
  OpenFph, Khbh, sGSMc: String;
  CaptionList, FileNameList: TStrings;
  FrmPreview: TFrmPreview;
  i, j: Integer;
  Lbl: TfcLabel;
  Btn: TfcImageBtn;
  Obj: TObject;
  MailAddress: String;
  Rpt: TRmReport;
Begin
  OpenFph := Trim(FphComBox.Text);
  If FphComBox.Properties.Items.IndexOf(OpenFph)=-1 Then Begin
    if FldValueExist('信用证条款','发票号',OpenFph)=False then begin
      ShowMessage('发票号['+OpenFph+']不存在!');
      Exit;
    end;
  End;
  CaptionList := TStringList.Create;
  FileNameList := TStringList.Create;
  Khbh := Trim(GetFldValue('信用证条款', '客户名称', '发票号=''' + OpenFph + ''''));
  MailAddress := Trim(GetFldValue('客户表', '电子邮件', '客户名称=''' + KhBh + ''''));

  Set_Prop(GetComputerName+'上次单证号码',OpenFph);
  For j := 0 To PageList.PageCount - 1 Do
  Begin
    With PageList.Pages[j] Do
      For i := 0 To ControlCount - 1 Do
      Begin
        If Controls[i] Is TfcLabel Then
        Begin
          Lbl := Controls[i] As TfcLabel;
          Obj := FindObjByTag(Lbl.Tag, 1);
          If Obj <> Nil Then
          Begin
            Btn := Obj As TfcImageBtn;
            If Btn.Down Then
            Begin
              CaptionList.Add(Trim(Lbl.Caption));
              FileNameList.Add(Trim(Lbl.Hint));
            End;
          End;
        End;
      End;
  End;
  If CaptionList.Count = 0 Then
  Begin
    ShowMessage('信息:您没有选择要打印预览的单证!');
    Exit;
  End;
  ShowWait('正在准备单证数据,请稍候');
  sGSMc:=GetFldValue('信用证条款','单证抬头','发票号='+addYH(OpenFph));
  LocateGsMc(sGSMc);
  AddPrnTask('信用证条款',OpenFph);
  FrmPreview := TFrmPreview.Create(Application);
  Rpt:=TRmReport.Create(FrmPreview);
  FrmPreview.RMReport1:=Rpt;
  FrmPreview.RptList.Assign(CaptionList);
  FrmPreview.RptFile.Assign(FileNameList);
  FrmPreview.OpenBillNo := OpenFph;
  FrmPreview.CurMxLx := CurMxGs;
  FrmPreview.NowIsViewBill := True;
  FrmPreview.RMReport1.MailAddress := MailAddress;
  FrmPreview.LinkTbl := '信用证条款';
  FrmPreview.LinkFld := '发票号';
  FrmPreview.LinkValue := OpenFph ;

  CaptionList.Free;
  FileNameList.Free;

{ TODO -o蔡永良 : 修改单证打印界面为MDI }
//  FrmPreview.ShowModal;
  ShowMdiForm(FrmPreview,Application.MainForm);
  FreeWait;
//  FrmPreview.FormStyle := fsMDIChild;
//  OpenAsMdiForm(TFrmPreview, FrmPreview, Self);
//  FrmPreview.Free;
End;

Procedure TFrmSelDz.Led1Click(Sender: TObject);
Begin
  CurMxGs := (Sender As TfcImageBtn).Tag;
End;

Procedure TFrmSelDz.SpeedButton1Click(Sender: TObject);
Var
  SelFph: String;
  List: TStringList;
Begin
  SelFph := GetBillFph;
  List := TStringList.Create;
  Try
    List.Assign(FphComBox.Properties.Items);
    If (List.IndexOf(SelFph) = -1) And (SelFph <> '') Then
        List.Add(SelFph);
    FphComBox.Properties.Items.Assign(List);
    If FphComBox.Properties.Items.IndexOf(SelFph) <> -1 Then
    Begin
      FphComBox.ItemIndex := FphComBox.Properties.Items.IndexOf(SelFph);
    End;
  Finally
    List.Free;
  End;
End;

procedure TFrmSelDz.FormCreate(Sender: TObject);
begin
  DataMxLx := 1; //默认为格式一
  PageList.ActivePageIndex := 0;
  CurMxGs := 1; //当前明细数据格式
end;

procedure TFrmSelDz.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (ssAlt in Shift) and (Key=vk_F4) then begin
    Key := 0;  
    Close;
  end;
  if (ssAlt in Shift) and ((Key=Word('x')) or (Key=Word('X'))) then begin
    Key := 0;
    Close;
  end;
  if Key=13 then begin {回车号}
    RunBtn.Click;
  end;
end;

procedure TFrmSelDz.FormActivate(Sender: TObject);
begin
  if FphComBox.CanFocus then FphComBox.SetFocus;
end;

End.
