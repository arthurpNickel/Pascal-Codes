program series4;
var
    num, den, cont : integer;
    s : real;
begin
    num := 1; den := 2; cont := 1; s := 0;
    while cont <= 10 do
    begin
        s := s + (num/den);
        cont := cont + 1;
        if cont mod 2 = 0 then
        begin
            den := den + 1;
            num := den + 1;
        end
        else
        begin
            num := num + 1;
            den := num + 1;
        end;
    end;
    write(s:0:2);
end.