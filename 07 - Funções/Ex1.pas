program funções1;
var
    n, m, c : longint;
    function contrario (x, y : longint) : boolean
    begin
        while x <> 0 do
        begin
            c := c*10 + x mod 10;
            x := x div 10;
        end;
        if c = y then
            contrario := true;
        else
            contrario := false;
    end;
begin
    read (n, m);
    c := 0;
    if contrario (n,m) then
        writeln (n,' eh o contrario de ',m)
    else
        writeln (n,' nao eh o contrario de ',m);
end.