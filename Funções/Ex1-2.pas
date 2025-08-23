program funções1;
var
    n, m, c : longint;
    function contrario n, m : boolean
    begin
        while n <> 0 do
        begin
            c := c*10 + n mod 10;
            n := n div 10;
        end;
        if c = m then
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