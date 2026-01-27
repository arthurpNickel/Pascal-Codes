program exercicio040;
var
    a, maior, menor : integer;
begin
    read(a);
    maior := a;
    menor := a;
    while a <> 0 do
        begin
            if maior < a then
                maior := a;
            if menor > a then
                menor := a;
            read(a);
        end;
    write(maior,' ',menor);
end.