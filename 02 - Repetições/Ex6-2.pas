program exercicio041;
var
    n, cont, pen, ult, aux, s : integer;
begin
    pen := 0; ult := 1; cont := 2; s := 1;
    read(n);
    while cont < n do
        begin
        aux:= ult;
        ult:=pen+ult;
        pen:= aux;
        s := s+ult;
        cont := cont+1
        end;
    write(s);
end.