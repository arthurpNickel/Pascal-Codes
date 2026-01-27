program tabuada;
var
        t, m, n : longint;
begin
        t := 1; m := 1;
        read(n);
        while t <= n do
        begin
                while m < 10 do
                begin
                        writeln(t, ' X ', m,' = ' ,t*m);
                        m := m + 1;
                end;
        t := t + 1;
        m := 1;
        end;
end.
