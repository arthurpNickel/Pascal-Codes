program exercicio036;
var
    a, t, z : integer;
    r : real;
begin
    read(t, a);
    if t = 1 then
    begin
        r := a/2;
        z := trunc(a/2)
    end
    else if t = 2 then
    begin
        r := a/3;
        z := trunc(a/3)
    end
    else if t = 3 then
    begin
        r := a/4;
        z := trunc(a/4)
    end;
    if r = z then
        write(z,' caixas')
    else if r = z+0.5 then
        write(round(r)+1,' caixas')
    else
        write(round(r),' caixas');
end.