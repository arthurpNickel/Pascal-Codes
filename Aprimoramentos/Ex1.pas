program exercicio10;
var
    n, i : integer;
    triangular : boolean;
begin
    read(n);
    i := 1; triangular := false;
    while (not triangular) and (i <= (n div 2)) do
    begin
        if i*(i+1)*(i+2) = n then
                triangular := true;
        i := i + 1;
    end;
    if triangular then
        write(1)
    else
        write(0);
end.