program ex3cap7;
var
        n, cont, x, s : integer;
        p : longint;
begin
        readln(n);
        cont := 1; s := 0; p := 1;
        while cont <= n do
        begin
                read(x);
                s := s + x;
                p := p*x;
                cont := cont + 1;
        end;
        if p <> 0 then
                writeln(s/p:0:2)
        else
                writeln('divisao por zero');
end.