program exercicio11;
var
    i, n, s : integer;
begin
    read(n);
    i := 1; s := 0;
    while i <= n do
    begin
    if n mod i = 0 then
        s := s + i;
    i := i + 1;
    end;
    if s = n + 1 then
        write('SIM')
    else
        write('NAO');
end.