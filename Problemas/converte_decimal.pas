program converte;
var
    n : longint;

function converte_em_decimal(x:longint): longint;
var
    soma : longint; 
    pot2 : integer;
begin
    pot2 := 1; soma := 0;
    while x <> 0 do
    begin
        soma := soma + (x mod 10) * pot2;
        pot2 := pot2*2;
        x := x div 10;
    end;
    converte_em_decimal := soma;
end;

begin
    read(n);
    writeln(converte_em_decimal(n));
end.