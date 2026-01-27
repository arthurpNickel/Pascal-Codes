program exercicio052;
var
    m, s, cont, a : integer;
begin
    cont := 1;
    read(m);
    s := 0;
    while cont <= m do
        begin
            read(a);
            s := s+a;
            cont := cont+1;
        end;
    write(s/m:0:2);
end.