program testa_se_primo; (*funções4*)
var
    i: longint;

function eh_primo(x: integer): boolean;
var
    n: integer;
begin
    if x < 2 then
        eh_primo := false
    else
    begin
        eh_primo := true;
        n := 2;
        while (n*n <= x) and eh_primo do
        begin
            if x mod n = 0 then
                eh_primo := false;
            n := n + 1;
        end;
    end;
end;

begin
    for i := 2 to 10000 do
        if eh_primo(i) then
            writeln(i);
end.
