program series3;
var
    num, den, cont : integer;
    s : real;
begin
    num := 1; den := 1; cont := 1; s := 0;
    while cont <= 5 do
    begin
        s := s + (num/den);
        num := num + den ;
        den := num + den;
        cont := cont + 1;
    end;
    write(s:0:2);
end.