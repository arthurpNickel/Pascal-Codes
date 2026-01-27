program fibonacci_revisado;
var
        max, ult, aux, pen : longint;
        cont : integer;
begin
        readln(max);
        ult := 1; pen := 0; cont := 2;
        while ult <= max do
        begin
                aux := ult;
                ult := pen + ult;
                pen := aux;
                cont := cont + 1;
        end;
        writeln('fib(',cont,') = ',ult);
end.