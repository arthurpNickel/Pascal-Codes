program exercicio051;
var
    n, i : integer;
    r : longint;
begin
    i := 1; r := 0;
    read(n);
    while i <= n do
        begin
            r := r + i*i*i;
            i := i + 1;
        end;
    write(r);
end.