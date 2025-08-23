program incrementa_uma_unidade; (*funções7*)
var n: longint;

procedure incrementa(var x: longint);
begin
    x := x + 1;
end;

begin
    n:= 1;
    while n <= 10 do
    begin
        writeln (n);
        incrementa (n);
    end;
end.