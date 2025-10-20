program contrario;
var
        n, m: longint;

function contrario (a, b : longint ): boolean;
var
        inv : integer;
begin
        inv := 0;
        while a <> 0 do
        begin
                inv := a mod 10 + inv*10;
                a := a div 10;
        end;
        contrario := (inv = b);
end;

begin
        read(n, m);
        if contrario (n,m) then
                writeln(n,' eh contrario de ',m)
        else
                writeln(n,' nao eh contrario de ',m);
end.
