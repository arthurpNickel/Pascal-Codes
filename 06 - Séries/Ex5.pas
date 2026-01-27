program series5;
var
    num, den, aux, cont : integer;
    s : real;
begin
    num := 1; den := 3; cont := 1; s := 0;
    while cont <= 10 do
    begin
        s := s + (num/den);
        aux := num;
        num := den*2;
        den := aux*2;
        cont := cont + 1;
    end;
    write(s:0:2);
end.