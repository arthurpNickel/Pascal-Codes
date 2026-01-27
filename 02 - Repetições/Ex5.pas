program exercicio050;
var
    a, b, t, cont : real;
begin
    read(a, b);
    cont := 0;
    t := a;
    while a = t do
        begin
            a := a/b;
            t := trunc(a/b);
            cont := cont+1;
        end;
    write(cont);
end.