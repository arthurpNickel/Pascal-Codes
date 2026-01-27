program series1;
var
    n, num, den, cont, sinal : integer;
    s : real;
begin
    read(n);
    num := 1000; den := 1; cont := 1; s := 0; sinal := 1;
    while cont <= n do
    begin
        s := s + (num/den)*sinal;
        num := num - 3;
        den := den + 1;
        cont := cont + 1;
        sinal := sinal*-1
    end;
    write(s:0:2);
end.