{
  OBJECT.PAS
  Object type and procedures
  for SPIDER.PAS
}


type
    msg_t = string[26];
    gem_t = (nogem, sapphire, emerald, ruby, amethyst, diamond);
    pup_t = (nopup, ring, staff, heart, artifact);
    obj_t = record
        x     : byte;
        y     : byte;
        ch    : char;   { object's symbol }
        color : byte;   { display color }

        gemclass : gem_t;
        pupclass : pup_t;
        value    : integer;   { for gems, how many levels to advance }
        msg      : msg_t;   { gem/pup pickup message }
        titlename     : msg_t;
        endname : msg_t;
    end;

const
    MAXGEMS = 5;
    MAXPUPS = 4;
var
    gemdefs : array[1..MAXGEMS] of obj_t;
    pupdefs : array[1..MAXPUPS] of obj_t;


procedure InitGems;
begin
    with gemdefs[ord(sapphire)] do
    begin
        gemclass := sapphire;
        ch := chr(4);
        color := BLUE;
        value := 2;
        msg := 'Picked up a SAPPHIRE!';
        endname := 'Sapphires';
    end;

    with gemdefs[ord(emerald)] do
    begin
        gemclass := emerald;
        ch := chr(4);
        color := GREEN;
        value := 5;
        msg := 'Picked up an EMERALD!';
        endname := 'Emeralds';
    end;

    with gemdefs[ord(ruby)] do
    begin
        gemclass := ruby;
        ch := chr(4);
        color := RED;
        value := 10;
        msg := 'Picked up a RUBY!';
        endname := 'Rubies';
    end;

    with gemdefs[ord(amethyst)] do
    begin
        gemclass := amethyst;
        ch := chr(4);
        color := MAGENTA;
        value := 1;
        msg := 'Picked up AMETHYST!';
        endname := 'Amethyst';
    end;

    with gemdefs[ord(diamond)] do
    begin
        gemclass := diamond;
        ch := chr(4);
        color := WHITE;
        value := 20;
        msg := 'You got a DIAMOND!';
        endname := 'Diamonds';
    end;
end;




{
  INITPUPS
}

procedure InitPUPS;
begin
    with pupdefs[ord(ring)] do
    begin
        pupclass := ring;
        ch := 'O';
        color := YELLOW;
        value := 100;
        msg := 'You got a MAGIC RING!';
        endname := 'Magic Rings';
        titlename := 'Magic Ring';
    end;

    with pupdefs[ord(staff)] do
    begin
        pupclass := staff;
        ch := chr(12);
        color := BROWN;
        value := 500;
        msg := 'You got the STAFF OF DOOM!';
        endname := 'Staves';
        titlename := 'Staff of Doom';
    end;

    with pupdefs[ord(heart)] do
    begin
        pupclass := heart;
        ch := chr(3);
        color := LIGHTMAGENTA;
        value := 50;
        msg := 'You got a POWER HEART!';
        endname := 'Power Hearts';
        titlename := 'Power Heart';
    end;

    with pupdefs[ord(artifact)] do
    begin
        pupclass := artifact;
        ch := chr(232);
        color := LIGHTCYAN;
        value := 200;
        msg := 'Got a MYSTERIOUS ARTIFACT!';
        endname := 'Artifacts';
        titlename := 'Artifact';
    end;
end;




{
  OVERLAP
  Returns true if objects overlap
}

function Overlap (var o1, o2 : obj_t) : boolean;
begin
    Overlap := (o1.x = o2.x) and (o1.y = o2.y);
end;




{
  DrawObject
}

procedure DrawObject (var obj : obj_t);
begin
    gotoxy (obj.x, obj.y);
    textcolor (obj.color);
    write (obj.ch);
end;