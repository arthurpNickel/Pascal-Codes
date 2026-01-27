program exercicio055;
var
    d, c, s: integer;
    n : longint;
begin
    s := 0;
    read(d, n);
    while n <> 0 do
        begin
            c := n mod 10;
            n := n div 10;
            if c = d then
                s := s + 1;
        end;
    if s <> 0 then
        write(s)
    else
        write('NAO');
end.