unit ImmKeybord;

interface

Uses
  Windows, Contnrs, Messages, SysUtils, Classes, Graphics, Controls,Imm;

procedure SimulateRightShiftPress;   //模拟右SHIFT键
procedure DisableChineseIME;       //禁止中文输入法
procedure EnableChineseIME;        //激活中文输入法

var
  DefaultImeWnd: HWND;
  DefaultIme: HIMC;

implementation

procedure SimulateRightShiftPress;   //模拟右SHIFT键
begin
  keybd_event(VK_RSHIFT, MapVirtualKey(VK_RSHIFT, 0), 0, 0);      // 按下右SHIFT键
  keybd_event(VK_RSHIFT, MapVirtualKey(VK_RSHIFT, 0), KEYEVENTF_KEYUP, 0);   // 释放右SHIFT键
end;

procedure DisableChineseIME;        //禁止中文输入法
begin
 // 获取默认的输入法窗口句柄
  DefaultImeWnd := GetFocus;
  // 获取默认的输入法句柄
  DefaultIme := ImmGetContext(DefaultImeWnd);
  // 关联空的输入法句柄，以禁用输入法
  ImmAssociateContext(DefaultImeWnd, 0);      // 禁用输入法
end;
 
procedure EnableChineseIME;       //激活中文输入法
begin
  // 恢复原来的输入法句柄
  ImmAssociateContext(DefaultImeWnd, DefaultIme);
end;

end.
