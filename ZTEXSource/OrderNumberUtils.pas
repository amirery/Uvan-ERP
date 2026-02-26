unit OrderNumberUtils;        //订单号处理工具

interface

uses
  SysUtils, Classes;

function SmartCombineOrderNumbers(const OrderStr: string): string;    //转换为完整的订单号列表

implementation

// 智能重组订单号函数
function SmartCombineOrderNumbers(const OrderStr: string): string;   //转换为完整的订单号列表
var
  Parts: TStringList;
  I, J: Integer;
  CurrentPart, BasePart, Suffix, FullOrder: string;
  BaseNumber, LastFullBase: string;
  HasSuffix: Boolean;
begin
  Result := '';
  
  if Trim(OrderStr) = '' then
    Exit;
    
  Parts := TStringList.Create;
  try
    // 分割字符串，支持 '/' 和 '-' 作为分隔符
    Parts.Delimiter := '/';
    Parts.DelimitedText := OrderStr;
    
    if Parts.Count = 0 then
      Exit;
    
    LastFullBase := '';
    
    for I := 0 to Parts.Count - 1 do
    begin
      CurrentPart := Trim(Parts[I]);
      if CurrentPart = '' then
        Continue;
      
      // 检查是否有后缀（如 -1, -2 等）
      HasSuffix := False;
      BasePart := CurrentPart;
      Suffix := '';
      
      // 分离基础部分和后缀
      for J := Length(CurrentPart) downto 1 do
      begin
        if CurrentPart[J] = '-' then
        begin
          BasePart := Copy(CurrentPart, 1, J - 1);
          Suffix := Copy(CurrentPart, J, MaxInt);
          HasSuffix := True;
          Break;
        end;
      end;
      
      // 判断当前部分是否是完整订单号
      if (Length(BasePart) >= 5) and (BasePart[1] in ['0'..'9']) then
      begin
        // 完整的订单号
        FullOrder := CurrentPart;
        LastFullBase := BasePart;
      end
      else
      begin
        // 不完整的订单号，需要智能补全
        if LastFullBase <> '' then
        begin
          // 获取完整基础号码的前几位
          if Length(BasePart) = 3 then
          begin
            // 3位数字的情况，使用前2位作为前缀
            if Length(LastFullBase) >= 2 then
              BaseNumber := Copy(LastFullBase, 1, 2) + BasePart
            else
              BaseNumber := LastFullBase + BasePart;
          end
          else if Length(BasePart) = 2 then
          begin
            // 2位数字的情况，使用前3位作为前缀
            if Length(LastFullBase) >= 3 then
              BaseNumber := Copy(LastFullBase, 1, 3) + BasePart
            else
              BaseNumber := LastFullBase + BasePart;
          end
          else
          begin
            // 其他长度，尝试智能匹配
            if (Length(BasePart) < Length(LastFullBase)) then
            begin
              // 使用完整号码的前面部分 + 当前部分
              BaseNumber := Copy(LastFullBase, 1, Length(LastFullBase) - Length(BasePart)) + BasePart;
            end
            else
            begin
              BaseNumber := BasePart; // 无法处理，保持原样
            end;
          end;
          
          FullOrder := BaseNumber + Suffix;
        end
        else
        begin
          // 没有参考的完整订单号，保持原样
          FullOrder := CurrentPart;
        end;
      end;
      
      // 添加到结果中
      if Result = '' then
        Result := FullOrder
      else
        Result := Result + '/' + FullOrder;
    end;
    
  finally
    Parts.Free;
  end;
end;

end.
