program series2;
var
    n, num, den : integer;
    s : real;
begin
    read(n);
    num := 1; den := n - 1; s := 0;
    while num < n do
    begin
        s := s + (num/den);
        num := num + 1;
        den := den - 1;
    end;
    write(s:0:2);
end.