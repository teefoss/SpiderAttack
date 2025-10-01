{
  ENDGAME
  Play went through gate, do end game stuff
}

procedure EndGame;
var
    i : integer;
begin
    clrscr;
    SetBorder (BLACK);
    { play sound and exit animation }
    gotoxy (gate.x, gate.y);
    textcolor (player.color);
    write (player.ch);
    delay (1500);
    gotoxy (gate.x, gate.y);
    textcolor (gate.color);
    write (gate.ch);
    delay (1000);
    for i:=1 to 500 do
    begin
        gotoxy (gate.x, gate.y);
        write (gate.ch);
        gotoxy (gate.x, gate.y);
        write (' ');
    end;
    BlinkSound;
    delay (1500);

    gotoxy (1, 1);
    textcolor (RED);
    writeln ('  CONGRATULATIONS!'); writeln('');
    textcolor (WHITE);                               {}
    writeln ('  After a long and grueling battle, you');
    writeln ('have  made it  to the top level  of the');
    writeln ('SPIDER  CAVERNS   and  escaped  to  the');
    writeln ('surface!  Well done!');
    writeln ('');

    textcolor (WHITE); write(score:6);
    textcolor (RED); writeln (' FINAL SCORE');

    textcolor (WHITE); write(kills:6);
    textcolor (RED); writeln (' SPIDERS KILLED');

    textcolor (WHITE); write(numjumps:6);
    textcolor (RED); writeln (' JUMPS USED');
    writeln('');

    for i:=1 to MAXGEMS do
    begin
        textcolor(WHITE); write(gemcnt[i]:6);
        textcolor (gemdefs[i].color); writeln(' ',gemdefs[i].ch,' ',gemdefs[i].endname);
    end;
    for i:=1 to MAXPUPS do
    begin
        gotoxy (20, 12+i);
        textcolor(WHITE); write(pupcnt[i]:3);
        textcolor(pupdefs[i].color); writeln(' ',pupdefs[i].ch,' ',pupdefs[i].endname);
    end;

    read (kbd, key);
    textmode(C80);
    halt;
end;