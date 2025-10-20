program numero_aureo;
var
        prc, aur, aurant : real;
        ult, aux, pen : longint;
        cont, den : integer;
begin
        readln(prc);
        ult := 1; pen := 1; cont := 3; den := 0; aur := 1; aurant := 0;
        while abs(aur-aurant) > prc do
        begin
                aux := ult;
                ult := pen + ult;
                pen := aux;
                den := den + 1;
                aurant := aur;
                aur := ult/den;
                cont := cont + 1;
        end;
        writeln('fib(',cont-1,') = ',ult,' -> aureo = ',aur);
end.