{
  SPIDER ATTACK
  Display Title Screen and Info Screen
}

procedure ShowTitle;
var i : byte;
k : char;
begin
    gotoxy (13, 11);
    textcolor (RED);
    write ('SPIDER  ATTACK');
    TitleMusic;
    textcolor (LIGHTGRAY+BLINK);
    gotoxy (8, 13);
    write ('Press any key IF YOU DARE');
    gotoxy (1, 23);
    textcolor (DARKGRAY);
    writeln ('An original game for the PCjr');
    write   ('by Thomas Foster,  (C) 2019');
    read(kbd, k);

    { STORY SCREEN }

    clrscr;
    textcolor (RED);
    gotoxy (3,1);  write ('STORY');
    gotoxy (3,14); write ('CONTROLS');
    gotoxy (20,14); write('  POWERUPS');
    gotoxy (3,21); write ('STUFF');
    gotoxy (22,21);write ('GEMS');
    textcolor (WHITE);
    gotoxy (1,3);
    writeln ('  After a harrowing battle  through the');
    writeln ('terrifying  SPIDER  CAVERNS,  you  have');
    writeln ('reached  Level  500  and  obtained  the');
    writeln ('lengendary  CHALICE OF REDEMPTION.  Now');
    writeln ('you  must get back to the surface!  The');
    writeln ('CHALICE   grants  you   the   power  of');
    writeln ('teleportation,  which  will aid in your');
    writeln ('escape.   Collecting   gems  will  move');
    writeln ('you  to  higher levels  of  the cavern.');
    writeln ('Press any key and GOOD LUCK!');

    textcolor (DARKGRAY);
    gotoxy (3,15); write (chr(30));
    gotoxy (3,19); write (chr(31));
    gotoxy (1,17); write (chr(17));
    gotoxy (5,17); write (chr(16));
    textcolor (WHITE);
    gotoxy (2,16); write ('QWE');
    gotoxy (2,17); write ('A D');
    gotoxy (2,18); write ('ZXC');
    gotoxy (8,16); write ('S');
    gotoxy (8,17); write ('J');
    gotoxy (8,18); write ('0');
    textcolor (DARKGRAY);
    gotoxy (10,16); write ('Stand');
    gotoxy (10,17); write ('Teleport');
    gotoxy (10,18); write ('Quit');

    for i:=1 to 4 do
    begin
      gotoxy (20,i+15);
      textcolor (WHITE);
      write (i, ' ');
      textcolor (pupdefs[i].color);
      write (pupdefs[i].ch,' ',pupdefs[i].titlename);
    end;

    textcolor (LIGHTBLUE);
    gotoxy (1,23); write (chr(2));
    textcolor (DARKGRAY);
    gotoxy (1,24); write ('*');
    textcolor (RED);
    gotoxy (1,25); write ('@');
    textcolor (DARKGRAY);
    gotoxy (3,23); write ('You!');
    gotoxy (3,24); write ('Spider');
    gotoxy (3,25); write ('Dead Spider');

    for i:=1 to MAXGEMS do
    begin
      gotoxy (i+19,23);
      textcolor (gemdefs[i].color);
      write (gemdefs[i].ch);
    end;

    read(kbd,k);
end;