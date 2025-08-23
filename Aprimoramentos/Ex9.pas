program exercicio15;
var
    n, m, s : integer;
begin
    read(n);
    m := n*37; s := 0;
    while m <> 0 do
    begin
        s := s + m mod 10;
        m := m div 10;
    end;
    if n = s then
        write('SIM')
    else
        write('NAO');
end.