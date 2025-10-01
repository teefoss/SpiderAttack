const
    freqs : array[1..6,0..11] of integer =
    (
      ( 32,35,37,39,41,44,47,49,52,55,58,62 ),
      ( 65,69,74,78,82,87,93,98,104,110,117,123 ),
      ( 131,139,149,156,165,175,185,196,208,220,233,247 ),
      ( 262,277,294,311,330,349,370,392,415,440,466,494 ),
      ( 523,554,587,622,659,698,740,784,831,880,932,988 ),
      ( 1046,1109,1175,1245,1319,1397,1480,1568,1661,1760,1857,1976 )
    );

type
    note_t = (C,CIS,D,DIS,E,F,FIS,G,GIS,A,AIS,B);


var
    length: integer;
    tempo: integer;
    octave: integer;



procedure Play (n : note_t);
var
    d : integer;
begin
     d := round ((60/tempo) * (4/length) * 1000);
     Sound(freqs[octave][ord(n)]);
     Delay(d);
     NoSound;
end;


procedure Rest (r : integer);
var
    d : integer;
begin
    d := round ((60/tempo) * 4/r * 1000);
    Delay(d);
end;