program series10;
var
    n, den, cont, sinal : integer;
    s, x, num : real;
begin
    den := 1; num := 1; cont := 1; s := 0; sinal := 1;
    read(n, x);
    while cont <= n do
    begin
        s := s + (num/den)*sinal;
        num := num*x*x*x*x;
        if cont mod 3 = 1 then
            den := 2
        else if cont mod 3 = 2 then
        begin
            sinal := sinal*-1;
            den := 6;
        end
        else if cont mod 3 = 0 then
        begin
            den := 1;
            sinal := sinal*-1;
        end;
        cont := cont + 1;
    end;
    write(s:0:2);
end.