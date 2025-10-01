{
  Spider Attack
  by Thomas Foster
}

program SpiderAttack;

{$I cmdlib}
{$I soundlib}
{$I sound}
{$I object}


type
    name = string[20];

const
    DEBUG = 1;
    AREA_W = 40; { play area }
    AREA_H = 23;
    AREA_MIN_Y = 2;
    AREA_MAX_Y = 24;
    SCORE_X = 1;
    SCORE_Y = 1;
    MSG_X = 13;
    NSG_Y = SCORE_Y;
    STATUS_Y = 25;
    MAX_SPIDERS = 100; {30}
    START_LEVEL = 500;
    START_JUMPS = 3;
    JUMPS_PER_LEVEL = 1; { player gets jump(s) each level }
    MAX_JUMPS = 5;
    blank = '                          ';

var
    i        : integer;
    key      : char;

{   Game Objects }
    player   : obj_t;
    spiders  : array[1..MAX_SPIDERS] of obj_t;
    gems     : array[1..5] of obj_t;
    pups     : array[1..3] of obj_t; { 1-3 pup(s) per level }
    gate     : obj_t;

    newgame      : boolean;
    playdone     : boolean;

    num_spiders  : byte;
    num_gems     : byte;
    num_pups     : byte;
    bag          : array[1..MAXPUPS] of boolean;
    spidersleft  : byte;
    splat        : boolean;
    jumps        : byte;
    level        : integer;
    invis        : boolean;
    steps        : byte;

    border_color : byte;
    hudmsg       : msg_t;
    msgcolor     : byte;

{   counts, for final score }
    score    : integer;
    kills    : integer;
    gemcnt   : array[1..MAXGEMS] of integer;
    pupcnt   : array[1..MAXPUPS] of integer;
    numjumps : integer;
    nointer  : boolean;


{$I title}
{$I endgame}


{ FORWARD DECLARATIONS }
procedure KillSpider (var sp : obj_t); forward;




{
  LOG
  Prints a debug message
}

procedure Log (msg : msg_t);
begin
    if DEBUG = 0 then exit;
    gotoxy (1, 2);
    textcolor (LIGHTGRAY);
    write(msg:40);
end;





{
  PRINTSTATUS
}

procedure PrintStatus;
begin
    { Score }
    if score > 30000 then score := 30000;
    gotoxy (SCORE_X,SCORE_Y);
    textcolor (WHITE);
    write ('Score ',score:5);

    { HUD Message }
    gotoxy (MSG_X , SCORE_Y);
    textcolor (msgcolor);
    write(hudmsg);

    { Level Number }
    gotoxy (1, STATUS_Y);
    textcolor (LIGHTGREEN);
    write ('Level ',level:3);

    { Power Level }
    gotoxy (11, STATUS_Y);
    textcolor (MAGENTA);
    write ('Power ',jumps:1);

    { Kill Count }
    gotoxy (28, STATUS_Y);
    textcolor (DARKGRAY);
    write ('Kills ',kills);

    { Item Bag }
    gotoxy (19, STATUS_Y);
    textcolor (LIGHTRED);
    write ('Bag ');
    for i:=1 to MAXPUPS do
    begin
        if bag[i] then begin
            textcolor(pupdefs[i].color);
            write(pupdefs[i].ch);
        end else begin
            textcolor (LIGHTGRAY);
            write ('-');
        end;
    end;

end;




{
  RANDOMXY
}

procedure RandomXY (var obj : obj_t);
var
    tryx : integer;
    tryy : integer;
begin
    repeat
        tryx := random (AREA_W) + 1;
        tryy := random (AREA_H) + 2;
    until CharAtXY(tryx, tryy) = Ord(' ');
    obj.x := tryx;
    obj.y := tryy;
end;



{
  RANDOMGEM
  Generate a random gem number
}

function RandomGem : integer;
begin
    i := random (65);
    case i of
      60..64: RandomGem := ord(diamond);
      50..59: RandomGem := ord(ruby);
      35..49: RandomGem := ord(emerald);
      20..34: RandomGem := ord(sapphire);
       0..19: RandomGem := ord(amethyst);
    end;
end;




{
  RANDOMPUP
  Generate a random power-up
}

function RandomPUP : integer;
begin
     RandomPUP := random (4) + 1;
end;




{
  CLEAR
}
procedure Clear (x, y : byte);
begin
    gotoxy (x, y);
    write (' ');
end;




{
  LEVELCOLOR
}
procedure SetLevelTextColor (num : integer);
begin
    case num of
      400..500: textcolor(DARKGRAY);
      300..399: textcolor(LIGHTGRAY);
      200..299: textcolor(BROWN);
      100..199: textcolor(BLUE);
      2..99:    textcolor(YELLOW);
      1:        textcolor(WHITE);
    end;
end;




{
  LEVELSCREEN
}

procedure LevelScreen (oldlevel, newlevel : integer);
label lvlnext1, lvlnext2, lvlnext3;
var
    x : byte;
    y : byte;
    starty : byte;
    num : integer;
begin
    if nointer then
    begin
      nointer := false;
      exit;
    end;

    x := 19;
    starty := 22;
    SetBorder (BLACK);
    clrscr;
    textcolor (white);

    { write higher level numbers }
    num := oldlevel;
    for y:=starty to 25 do
    begin
        if (num > 500) then goto lvlnext1;
        gotoxy (x, y);
        SetLevelTextColor(num);
        write (num);
        num := num + 1;
    end;

lvlnext1:

    { write lower level numbers }
    num := oldlevel - 1;
    for y:=starty-1 downto 1 do
    begin
        if (num < 1) then goto lvlnext2;
        gotoxy (x, y);
        SetLevelTextColor(num);
        write (num);
        num := num - 1;
    end;

lvlnext2:

    { write arrow }
    y := starty;
    gotoxy (x-2, y);
    write (chr(26));
    delay (1000);

    while y > starty - (oldlevel-newlevel) do
    begin
        gotoxy (x-2, y);
        write (' ');
        y := y - 1;
        gotoxy (x-2, y);
        write (chr(26));
        sound (100);
        delay (5);
        nosound;
        delay (200);
    end;

    delay (1000);
end;




{
  NEWLEVEL
}

procedure NewLevel (number : integer);
label setget, setspider;
var
    i, j : byte;
    ok   : boolean;
begin

    if number <> START_LEVEL then LevelScreen(level, number);
    level := number;

    clrscr;

    { update border color for level }

    case number of
    400..500: begin
                  border_color := BLACK;
                  num_spiders := 5;
                  num_gems := 1;
                  num_pups := 1;
              end;
    300..399: begin
                  border_color := DARKGRAY;
                  num_spiders := 10;
                  num_gems := 1;
                  num_pups := 1;
              end;
    200..299: begin
                  border_color := BROWN;
                  num_spiders := 20;
                  num_gems := 1;
                  num_pups := 1;
              end;
    100..199: begin
                  border_color := BLUE;
                  num_spiders := 40;
                  num_gems := 2;
                  num_pups := 2
              end;
    2..99:    begin
                  border_color := YELLOW;
                  num_spiders := 80;
                  num_gems := 3;
                  num_pups := 2;
              end;
    1:        begin
                  border_color := WHITE;
                  num_spiders := 100;
                  num_gems := 0;
                  num_pups := 0;
                  DrawObject (gate);
              end;
    end;
    SetBorder (border_color);

    spidersleft := num_spiders;


{LOG ('reset or add jumps:');}

    { new game? reset stats }

    if (number = START_LEVEL) then
    begin
        jumps := START_JUMPS;
        kills := 0;
        score := 0;
        newgame := true;
        for i:=0 to MAXGEMS do gemcnt[i] := 0;
        for i:=0 to MAXPUPS do pupcnt[i] := 0;
        numjumps := 0;
        for i:=1 to MAXPUPS do bag[i] := false;
        invis := false;
        steps := 0;
    end else begin
        jumps := jumps + JUMPS_PER_LEVEL;
        if jumps > MAX_JUMPS then jumps := MAX_JUMPS;
        score := score + 25;
    end;

{LOG ('set player pos:');}

    { set player position }

    if level <> 1 then begin
        RandomXY (player);
    end else begin
        player.x := 2;
        player.y := AREA_MAX_Y - 1;
    end;
    if (steps > 0) then begin
        player.ch := chr(1);
        player.color := BLUE;
    end else begin
        player.ch := chr(2);
        player.color := LIGHTBLUE;
    end;
    DrawObject (player);


    { gem setup }

    for i:=1 to num_gems do begin
        move (gemdefs[RandomGem], gems[i], sizeof(obj_t));
        RandomXY (gems[i]);
        DrawObject (gems[i]);
    end;

    { pup setup }

    for i:=1 to num_pups do
    begin
        if Random (7) < 2 then
        begin
            move (pupdefs[random(4)+1], pups[i], sizeof(obj_t));
            {move (pupdefs[4], pups[i], sizeof(obj_t));}
            RandomXY (pups[i]);
            DrawObject (pups[i]);
        end else pups[i].pupclass := nopup;
    end;

    { spider setup }

    for i:=1 to NUM_SPIDERS do with spiders[i] do
    begin
        ch := '*';
        color := DARKGRAY;
        RandomXY (spiders[i]);
        DrawObject(spiders[i]);
    end;

end;




{
  USEPOWERUP
}

procedure UsePowerup (pupclass : pup_t);
var
    lvl : integer;
begin
    if not bag[ord(pupclass)] then exit;
    bag[ord(pupclass)] := false;

    case pupclass of
        ring: begin
                  UseRingSound;
                  player.ch := chr(1);
                  player.color := BLUE;
                  DrawObject (player);
                  invis := true;
                  steps := 30;
              end;

       staff: begin
                  UseStaffSound;
                  for i:=0 to num_spiders do
                  begin
                      if spiders[i].ch = '*' then
                      begin
                          KillSpider(spiders[i]);
                          DrawObject (spiders[i]);
                      end;
                  end;
                  spidersleft := 0;
              end;
       heart: begin
                  UseHeartSound;
                  jumps := MAX_JUMPS;
              end;
    artifact: begin
                  UseArtifactSound;
                  if level = 1 then exit;
                  Clear (player.x, player.y);
                  delay (500);
                  lvl := level - random(20) + 1;
                  if lvl < 2 then lvl := 2; { can't teleport to lvl 1 }
                  NewLevel (lvl);
              end;
    end;

end;




{
  KILLPLAYER
}

procedure KillPlayer;
label kpkey;
begin
    clrscr;
    player.ch := chr(1);
    player.color := RED;
    DrawObject (player);
    DeathSound (border_color);
    delay(1200);
    Clear (player.x, player.y);
    BlinkSound;
    delay(1000);
    clrscr;
    gotoxy (16, 11);
    write ('YOU DIED!');
    gotoxy (12, 13);
    write ('Play again? (Y/N)');

kpkey:
    read (kbd, key);
    case key of
        'y': NewLevel (START_LEVEL);
        'n': begin textmode(C80); halt; end;
        else goto kpkey;
    end;

end;




{
  KILLSPIDER
}

procedure KillSpider;
begin
    kills := kills + 1;
    spidersleft := spidersleft - 1;
    score := score + 20;
    sp.ch := '@';
    sp.color := RED;
    splat := true;
end;




{
  MOVESPIDERS
}

procedure MoveSpiders;
label nextsp, nexti, nextj;
var
    i, j  : integer;
    tryx  : integer;
    tryy  : integer;
    try   : obj_t;
    check : char;
begin
    splat := false;

    for i:=1 to NUM_SPIDERS do with spiders[i] do
    begin

        if ch <> '*' then goto nextsp;

        { move toward player }

        if invis then begin
            exit;
        end else begin
            tryx := x + Sign(player.x - x);
            tryy := y + Sign(player.y - y);
        end;

        { check for collision... }

        { player }
        check := char(CharAtXY (tryx,tryy));
        if check = ' ' then
        begin
            Clear (x, y);
            x := tryx;
            y := tryy;
            DrawObject (spiders[i]);
        end else begin
            case ord(check) of
              2:    begin KillPlayer; exit; end;
              4:    goto nextsp; { gem }
              79:   goto nextsp; { ring }
              12:   goto nextsp; { staff }
              3:    goto nextsp; { heart }
              232:  goto nextsp; { artifact }
              219:  goto nextsp;  { gate }
              64:          begin           { corpse }
                                clear (x, y);
                                x := tryx;
                                y := tryy;
                                KillSpider(spiders[i]);
                            end;
              42:           begin { live spider }
                                clear (x, y);
                                KillSpider (spiders[i]);
                                for j:=1 to num_spiders do
                                begin
                                    if (spiders[j].x = tryx) and (spiders[j].y = tryy) then
                                        KillSpider(spiders[j]);
                                end;
                                x := tryx; y := tryy;
                                DrawObject (spiders[i]);
                            end;
           end; { case };

        end; { else }

        nextsp:
    end; { for with spiders[i] }

    if splat then SplatSound; splat := false;
end;




{
  MOVEPLAYER
}

procedure MovePlayer (dx, dy : byte);

label skipgems;
var
    mv    : boolean;
    lvl   : integer;
    {i     : byte;}
    try_x : byte;
    try_y : byte;
begin
    mv := true;
    hudmsg := blank;

    with player do
    begin
        try_x := x + dx;
        try_y := y + dy;

        { corpse block? }
        if CharAtXY(try_x, try_y) = ord('@') then exit;

        { keep in bounds }
        if (try_x<1) or (try_x>AREA_W) or (try_y<AREA_MIN_Y) or (try_y>AREA_MAX_Y) then
            exit;

        { try is OK, move... }

        score := score - 3;
        if score < 0 then score := 0;

        { invisible? }
        if steps > 0 then begin
            steps := steps - 1;
            if steps = 0 then begin
                invis := false;
                player.ch := chr(2);
                player.color := LIGHTBLUE;
            end;
        end;

        if (x <> try_x) or (y <> try_y) then
        begin
          clear (x, y); { don't clear if no move }
        end;
        x := try_x;
        y := try_y;
        DrawObject (player);

        if level = 1 then
        begin
            if Overlap (player, gate) then
            begin
                EndGame;
                exit;
            end;
            goto skipgems;
        end;

        { check if hit gems }

        for i:=1 to num_gems do
        begin
            if Overlap (player, gems[i]) then
            begin
                hudmsg := gems[i].msg;
                msgcolor := gems[i].color;
                score := score + gems[i].value * 5;
                gemcnt[ord(gems[i].gemclass)] := gemcnt[ord(gems[i].gemclass)] + 1;
                GemSound (gems[i].color, border_color);
                lvl := level - gems[i].value;
                if lvl < 1 then lvl := 1;
                NewLevel (lvl);
                exit;
            end;
        end;

        for i:=1 to num_pups do
        begin
            if (Overlap (player, pups[i])) and (pups[i].pupclass <> nopup) then
            begin
                bag[ord(pups[i].pupclass)] := true;
                pupcnt[ord(pups[i].pupclass)] := pupcnt[ord(pups[i].pupclass)] + 1;
                PowerupSound;
                hudmsg := pups[i].msg;
                msgcolor := pups[i].color;
                pups[i].pupclass := nopup;
                mv := false;
            end;
        end;
        skipgems:

        if (spidersleft > 0) and (mv) then
            MoveSpiders;
    end;

end;




{
  JUMP
  Move player to a random spot
}

procedure Jump;
var
    i,oldx,oldy : byte;
    ok : boolean;
    spot : char;
begin
    if jumps = 0 then
    begin
        NoJumpSound;
        exit;
    end;

    numjumps := numjumps + 1;

    oldx := player.x;
    oldy := player.y;
    RandomXY (player);

    jumps := jumps - 1;
    JumpSound (player.x, player.y, player.ch);
    DrawObject (player);
    clear (oldx,oldy);
end;



{
  LEVELSELECT
}

procedure LevelSelect;
var num : integer;
begin
  gotoxy (MSG_X,1); write(blank);
  gotoxy (MSG_X,1); write('Level #: ');
  readln (num);
  nointer := true;
  NewLevel (num);
end;



{
  MAIN PROGRAM
}

begin
    textmode (C40);
    clrscr;
    CursorOff;
    playdone := false;

    { init gate }

    gate.x := 20;
    gate.y := 12;
    gate.ch := chr(219);
    gate.color := WHITE;

    { init player }

    player.ch := chr(2);
    player.color := LIGHTBLUE;

    InitGems;
    InitPUPs;

    hudmsg := blank;
    nointer := false;

    ShowTitle;

    newgame := true;
    NewLevel (START_LEVEL);

    { GAME LOOP }

    repeat
        PrintStatus;
        if newgame then begin
            ChaliceSound(player.x, player.y, START_JUMPS);
            newgame := false;
        end;
        read (kbd, key);
        case key of
          '0': playdone := true;
          'w': MovePlayer ( 0, -1);
          'x': MovePlayer ( 0,  1);
          'a': MovePlayer (-1,  0);
          'd': MovePlayer ( 1,  0);
          'q': MovePlayer (-1, -1);
          'e': MovePlayer ( 1, -1);
          'z': MovePlayer (-1,  1);
          'c': MovePlayer ( 1,  1);
          's': MovePlayer ( 0,  0);
          'j': Jump;
          '1': UsePowerup (ring);
          '2': UsePowerup (staff);
          '3': UsePowerup (heart);
          '4': UsePowerup (artifact);
          'l': begin
                 read (kbd, key);
                 if key = 'l' then LevelSelect;
               end;
        end;
    until playdone;

    textmode(C80);
end.