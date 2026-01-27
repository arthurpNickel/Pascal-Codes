program series11;
var
    den, cont, sinal : integer;
    s, x, num, pen : real;
begin
    read(x);
    den := 1; num := 5*x; cont := 1; s := 0; sinal := 1; pen := 1;
    while (cont <= 15) do
    begin
        pen := s;
        s := s + (num/sqrt(den))*sinal;
        den := den*(den+1);
        num := num + x;
        if cont mod 3 = 1 then
            sinal := sinal*-1
        else if cont mod 3 = 2 then
        begin
            num := num + 4*x;
            sinal := sinal*-1;
        end;
        cont := cont + 1;
    end;
    if abs(s − pen) < 0.1 then
        write(s:0:2)
    else
        write('MAXIMO ATINGIDO');
end.