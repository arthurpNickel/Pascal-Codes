program exercicio042;
var
    n, s, cont : integer;
begin
    s := 0; cont := 0;
    read(n);
    while n <> 0 do
        begin
            s := s + n;
            cont := cont + 1;
            read(n);
        end;
    write(s/cont:0:2);
end.