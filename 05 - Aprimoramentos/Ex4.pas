program exercicio6;
var
    k, i, s, i2, cont : integer;
begin
    read(k);
    i := 1; s := 0; i2 := 1; cont := 1;
    while cont <= k do
    begin
        while i2 < i do
        begin
            if i2 mod i = 0 then
                s := s + i2;
            i2 := i2 + 1;
        end;
        if i = s then
        begin
            write(s, ' ');
            cont := cont + 1;
        end;
        i := i + 1;
        i2 := 1;
    end;
end.