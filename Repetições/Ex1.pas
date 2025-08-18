program exercicio039;
var
    n, cont, p, m : longint;
begin
    read(n);
    cont := 1;
    p := 1;
    m := 2;
    while cont <= n do
        begin
            p := p*m;
            cont := cont+1;
            m := m+2;
        end;
    write(p);
end.