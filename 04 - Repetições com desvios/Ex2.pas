program exercicio054;
var
    l, cont, comp, s: integer;
begin
    read(l);
    s := 0; cont := 0; comp := l;
    while l <> 0 do
        begin
            cont := cont+1;
            s := s+l;
            read(l);
        end;
    if cont < 3 then
        write('NAO')
    else if (s/cont) = comp then
        write ('SIM')
    else
        write('NAO');
end.