program exercicio057;
var
    n, m7 : longint;
begin
    m7 := 0;
    read(n);
    while n <> 0 do
        begin
            if (n mod 7 = 0) and (n > m7) then
                m7 := n;
            read(n);
        end;
    if m7 <> 0 then
        write(m7)
    else
        write('NENHUM');
end.