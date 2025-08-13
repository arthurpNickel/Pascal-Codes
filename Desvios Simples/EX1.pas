program exercicio020;
var
    p : integer;
    a, i : real;
begin
    read(p, a);
    if a = 0 then
        write('ERRO')
    else
    begin
        i := p/(a*a);
        if (i < 18.5) or (i > 25) then
            begin
                writeln(i:0:2);
                write('NAO');
             end
        else
            begin
                writeln(i:0:2);
                write('SIM');
            end
    end
end.