program fatorial;
var
        n, i : integer;
        s : longint;
begin
        read(n);
        i := 1; s := 1;
        if n > 0 then
        begin
                while i <= n do
                begin
                        s := s*i;
                        i := i+1;
                end;
                writeln(s);
        end
        else if n = 0 then
                writeln('1')
        else
                writeln('numero invalido');
end.
