program calcula_percentual; (*funções8*)
var antigo, atual: real;

function aumento_percentual(x, y : real) : real;
begin
    aumento_percentual := (y-x)/x;
end;

begin
    read (antigo, atual);
    while (antigo <> 0) or (atual <> 0) do
    begin
        writeln (aumento_percentual (antigo, atual):0:2);
        read (antigo, atual);
    end;
end.   