program testa_binario;
var
    n: longint;

function eh_binario (x: longint): boolean;
var
    flag : boolean;
begin
    flag := true;
    while (x <> 0) and flag do
    begin
        if (x mod 10 <> 0) and (x mod 10 <> 1) then
            flag := false;
        x := x div 10;
    end;
    eh_binario := flag;
end;

begin
    read(n);
    if eh_binario(n) then
        writeln('sim')
    else
        writeln('nao');
end.