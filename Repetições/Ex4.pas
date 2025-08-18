program exercicio048;
var
    a, b : integer;
    s : longint;
begin
    read(a, b);
    s := 1;
    if a <= b then
        begin
            while a <= b do
                begin
                    s := s*a;
                    a := a+2;
                end;
            write(s);
        end
    else
        write('erro');
end.