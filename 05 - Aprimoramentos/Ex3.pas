program exercicio3;
var
    n, q : integer;
    valorquadrado : boolean;
begin
    valorquadrado := true;
    read(n);
    while n <> 0 do
        begin
        read(q);
        if n*n <> q then
            valorquadrado := false;
        read(n);
        end;
    if valorquadrado then
        write(1)
    else
        write(0);
end.