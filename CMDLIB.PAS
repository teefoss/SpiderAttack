{
  CMDLIB.PAS
  Command Library for general use
}


type
    reg_t = record ax,bx,cx,dx,bp,si,di,ds,es,flags: integer;
    end;




{
  CURSOROFF
}

procedure CursorOff;
var
    regs : reg_t;
begin
    regs.cx := $2000; { 20h in ch: turn cursor off }
    regs.bx := 0;      { active page }
    regs.ax := $0100;  { 1 in ah: INT 10h Set Cursor Type }
    intr ($10, regs);
end;




{
  SETBORDER
  Set the screen's border color
}

procedure SetBorder (color : integer);
var
    regs : reg_t;
begin
    if (color < 0) or (color > 15) then
    begin
        gotoxy (1,1);
        textcolor (LIGHTGRAY);
        write ('SetBorder: Bad color!',color);
        exit;
    end;
    regs.ax := $0b00;   { AH = 11, Set Color Palette }
    regs.bx := color;   { BH = 0, BL = border color }
    intr ($10, regs);
end;




{
  SIGN
  Returns -1 if number is negative,
  1 if positive, 0 if 0
}

function Sign (x : integer) : integer;
begin
    if x < 0 then
        Sign := -1
    else if x > 0 then
        Sign := 1
    else
        Sign := 0;
end;



{
  CHARATXY
  Returns the character at screen x, y
}

function CharAtXY (x, y : byte) : integer;
var
    regs : reg_t;
begin
    regs.ax := $0800; { ah = 8, read character }
    regs.bx := 0;     { bh = 0, active page }
    gotoxy (x, y);
    intr ($10, regs);  { al holds character }
    CharAtXY := lo (regs.ax);
end;