program exercicio048;
var
    a, b, r, cont : integer;
begin
    read(a, b);
    r := a mod b;
    cont := 0;
    while r = 0 do
        begin
            a := a div b;
            r := a mod b;
            cont := cont+1;
        end;
    write(cont)
end.