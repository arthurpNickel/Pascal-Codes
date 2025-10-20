program testa_se_primo;
var
    i: longint;

function eh_primo(x:longint) : boolean;
var
    ind : longint;
begin
    if ((x mod 2 = 0) and (x <> 2)) or (x = 1) then
        eh_primo := false
    else
    begin
        eh_primo := true; ind := 3;
        while (ind*ind <= x) and eh_primo do
        begin
            if x mod ind = 0 then
                eh_primo := false;
            ind := ind + 2;
        end;
    end;
end;

begin
    for i:= 1 to 10000 do
        if eh_primo(i) then
            writeln(i);
end.