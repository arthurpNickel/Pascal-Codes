program inversor_de_digitos;
var
        n, d, i, c : longint;
begin
        i := 0;
        read(n);
        c := n;
        while n <> 0 do
        begin
                d := n mod 10;
                n := n div 10;
                i := i*10 + d;
        end;
        if c mod 10 <> 0 then
                writeln(i)
        else
                writeln('0',i);
end.
