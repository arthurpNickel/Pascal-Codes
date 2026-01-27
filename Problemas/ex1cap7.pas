program ex1cap7;
var
        n, cont : integer;
        pg : longint;
begin
        readln(n);
        pg := 1; cont := 1;
        while cont <= n do
        begin
                writeln(pg);
                pg := pg*2;
                cont := cont + 1;
        end;
end.