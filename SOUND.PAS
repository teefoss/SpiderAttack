{
  SOUND.PAS
  Sound effects procedures for SPIDER.PAS
  * Depends on SOUNDLIB.PAS

  Procedures also handle some
  visual effects, naturally
}

procedure TitleMusic;
begin
     tempo := 92;
     length := 32;
     octave := 5;
     play(a);play(fis);play(f);
     play(a);play(f);play(e);
     play(a);play(dis);play(e);play(dis);
     octave := 6;
     length := 16;
     play(dis);rest(16); play(dis);rest(16); play(dis);rest(8);
     octave := 1;
     length := 2;
     play(f);
end;




procedure DeathSound (border_color : integer);
begin
    tempo := 180;
    length := 16;
    octave := 4;
    SetBorder (RED);
    play(b);
    SetBorder (border_color);
    play(ais);
    SetBorder (RED);
    play(a);
    SetBorder (BLACK);
end;




procedure BlinkSound;
begin
    tempo := 180;
    length := 32;
    octave := 6;
    play(cis); play(fis);
end;




procedure SplatSound;
begin
    tempo := 180;
    length := 32;
    octave := 1;
    play(dis); play(d);
end;




procedure GemSound (gemcolor, border_color : integer);
begin
     tempo := 280;
     length := 16;
     octave := 5;
     play(c);
     SetBorder (gemcolor);
     play(e);
     SetBorder (border_color);
     play(gis);
     SetBorder (gemcolor);
     play(g);
     SetBorder (border_color);
     play(b);
     SetBorder (gemcolor);
     octave := 6;
     play(e);
     SetBorder (border_color);
end;




procedure JumpSound (x, y : byte; ch : char);
var
    r : integer;
    c : integer;
    i : integer;
begin
    tempo := 120;
    octave := 5;
    length := 32;
    for i:= 1 to 10 do
    begin
        r := random (12);
        c := random (16);
        gotoxy(x, y); { new player spot should already be set }
        textcolor (c);
        write (ch);
        play (note_t(r));
    end;
end;




procedure NoJumpSound;
begin
    tempo := 120;
    octave := 3;
    length := 16;
    play(a); play(dis);
end;




{
  PRINTCHALICE
  Helper function for CHALICESOUND
}

procedure PrintChalice (x, y: integer);
begin
    gotoxy (x, y);
    textcolor (random(15));
    write ('Y');
end;




{
  CHALICESOUND
  Also handles initial level chalice grab effect
}
procedure ChaliceSound (x, y, pwr : integer);
begin
    tempo := 200;
    octave := 5;
    length := 16;

    gotoxy (11, 25); textcolor (BLACK); write ('Power X');
    gotoxy (x,y); textcolor (LIGHTRED); write ('Y');
    delay (1500);

    play(c);
    PrintChalice (x, y);
    play(e);
    PrintChalice (x, y);
    play(gis);
    PrintChalice (x, y);

    play(cis);
    PrintChalice (x, y);
    play(f);
    PrintChalice (x, y);
    play(a);

    play(d);
    PrintChalice (x, y);
    play(fis);
    PrintChalice (x, y);
    play(ais);
    PrintChalice (x, y);

    play(dis);
    PrintChalice (x, y);
    play(g);
    PrintChalice (x, y);
    play(ais);
    PrintChalice (x, y);
    octave := octave + 1;
    play(dis);

    gotoxy (x, y);
    textcolor (LIGHTBLUE);
    write (chr(2));

    gotoxy (14, 1);
    textcolor (LIGHTRED);
    write ('You got the CHALICE!');

    delay (1500);

    gotoxy (11, 25);
    textcolor (MAGENTA);
    write ('Power ',pwr);
    BlinkSound;
end;




procedure PowerupSound;
begin
    tempo := 120;
    octave := 6;
    length := 32;
    play(cis);play(gis);
    play(d);play(a);
    play(dis);play(ais);
    play(e);play(b);
end;




procedure UseRingSound;
begin
    tempo := 100;
    octave := 4;
    length := 16;
    play(c);play(gis);play(g);play(e);
    octave := octave + 1;
    play(cis);
end;




procedure UseStaffSound;
var
    i : integer;
    dur : integer;
begin
    tempo := 200;
    length := 32;
    dur := 50;

    for i:=1 to dur do
    begin
        octave := random(4) + 3;
        play(note_t(random(12)));
    end;
    delay(1000);
    octave := 2;
    tempo := 120;
    length := 8;
    play(fis);
end;




procedure UseHeartSound;
var
    i : byte;
begin
    octave := 3;
    tempo := 180;
    length := 16;

    for i:=1 to 3 do
    begin
        play(cis);play(fis);play(gis);play(ais);
        octave:=octave+1;
    end;
    play(cis);
end;




procedure UseArtifactSound;
var
    i : integer;
begin
    octave := 5;
    tempo := 90;
    length := 8;
    for i:=1 to 10 do
    begin
        play(e); play(f);
        tempo := tempo + 75;
    end;
    tempo := 120;
    length := 32;
    for i:=2 to 6 do
    begin
        octave := i;
        play(note_t(random(12)));
        play(note_t(random(12)));
    end;

end;