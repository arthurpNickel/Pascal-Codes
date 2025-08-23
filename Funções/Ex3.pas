program converte; (*funções3*)
var 
    n: longint;

function converte_em_decimal (x: longint) : longint;
var
    pot2 : integer;
begin
    pot2 := 1;
    converte_em_decimal := 0;
    while x <> 0 do
    begin
    converte_em_decimal := converte_em_decimal + x mod 10*pot2;
    pot2 := pot2*2;
    x := x div 10;
    end;
end;

begin
    read (n);
    writeln (converte_em_decimal (n));
end.   