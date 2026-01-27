program exercicio043;
var
    n, s, cont, i : integer;
begin
    read(n);
    i := 1;
    s := 1;
    cont := 1;
    while cont < n do
    begin
        i := i+2;
        s := s+i;
        cont := cont+1;
    end;
    write(s);
end.