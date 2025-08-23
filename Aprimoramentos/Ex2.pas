program exercicio7;
var
    l, c : integer;
begin
    read(l, c);
    if l mod 2 = 0 then
    begin
        if c mod 2 = 0 then
            write('BRANCA')
        else
            write('PRETA')
    end
    else if c mod 2 = 0 then
        write('PRETA')
    else
        write('BRANCA');
end.