program exercicio046;
var
    n, s : real;
    p, sp : integer;
begin
    sp := 0;
    s := 0.0;
    read(n, p);
    while not((n=0) and (p=0)) do
        begin
            s := s+n*p;
            sp := sp+p;
            read(n,p);
        end;
    write(s/sp:0:2);
end.