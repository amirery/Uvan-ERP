unit Pic_Stretch;
//图片缩放单元

interface

Uses
  Windows, Forms, SysUtils, Messages, Classes, DB, ADODB, StdCtrls, Controls,
  Dialogs, Graphics ;

procedure StretchPicMoreToOne(cdsSou:TDataSet;SouFld:string;WrtSet:TDataSet;WrtFld:string);  //将多条记录的图片绽放到一条记录的图片字段中

implementation

uses jpeg;

procedure StretchPicMoreToOne(cdsSou:TDataSet;SouFld:string;WrtSet:TDataSet;WrtFld:string);  //将多条记录的图片绽放到一条记录的图片字段中
var
  BMP,TmpBMP:TBitMap;
  Jpg,ZJpg:TJPEGImage;
  Stm,ZStm:TMemoryStream;
  PerWid, toWid,toHgt,toLeft, stHgt:Integer;
  Rect:TRect;
  tmpFile:string;
begin
  if (cdsSou.Active=False) or (WrtSet.Active=False) then raise Exception.Create('数据没有打开!');
  PerWid := 80;
  toHgt := PerWid;
  toWid := (PerWid + 10) * cdsSou.RecordCount;
  BMP := TBitmap.Create;
  ZJpg := TJPEGImage.Create;
  ZStm := TMemoryStream.Create;
  try
    BMP.Width := toWid;
    BMP.Height := toHgt;

    cdsSou.First;
    toLeft := 0 ;
    while not cdsSou.Eof do begin
      if cdsSou.FieldByName(SouFld).IsNull then begin
        cdsSou.Next;
        Continue;
      end;
      if cdsSou.FindField('花型编号')<>nil then begin
        if Trim(cdsSou.FieldByName('花型编号').AsString)='' then begin
          cdsSou.Next;    //没有花型编号的数据，不缩放图片
          Continue;
        end;
      end;
      Stm := TMemoryStream.Create;
      Jpg := TJPEGImage.Create;
      TmpBMP := TBitmap.Create;
      try
        TBlobField(cdsSou.FieldByName(SouFld)).SaveToStream(Stm);
        Stm.Position;
        tmpFile := ExtractFilePath(ParamStr(0))+'tmpJpg00001.jpg';
        Stm.SaveToFile(tmpFile);
        Jpg.LoadFromFile(tmpFile);
        DeleteFile(tmpFile);
        TmpBMP.Width := Jpg.Width;
        TmpBMP.Height := Jpg.Height;
        TmpBMP.Canvas.Draw(0,0,Jpg);

        stHgt := Trunc(Jpg.Height * (PerWid/Jpg.Width));
        if stHgt>toHgt then stHgt := toHgt;

        Rect.Left := toLeft;
        Rect.Top := toHgt - stHgt;
        Rect.Right := toLeft + PerWid;
        Rect.Bottom := stHgt;
        BMP.Canvas.StretchDraw(Rect,TmpBMP);
        toLeft := toLeft + PerWid + 10;
      finally
        Stm.Free;
        Jpg.Free;
        TmpBMP.Free;
      end;
      cdsSou.Next;
    end;
    ZJpg.Assign(BMP);
    ZJpg.SaveToStream(ZStm);
    ZStm.Position :=0 ;
    if WrtSet.IsEmpty then WrtSet.Append;
    if not (WrtSet.State in [dsInsert,dsEdit]) then WrtSet.Edit;
    TBlobField(WrtSet.FieldByName(WrtFld)).LoadFromStream(ZStm);
    if WrtSet.State in [dsInsert,dsEdit] then WrtSet.Post;
  finally
    BMP.Free;
    ZJpg.Free;
    ZStm.Free;
  end;
end;


end.
