program MaiorSegmentoCrescente;
var
        n, maior, maiorsegmento, segmentoatual : integer;
begin
        read(n);
        maior := 0; maiorsegmento := 0; segmentoatual := 0;
        while n > 0 do
        begin
                if n >= maior then
                        segmentoatual := segmentoatual + 1
                else
                begin
                        if segmentoatual > maiorsegmento then
                                maiorsegmento := segmentoatual;
                        segmentoatual := 1;
                end;
                maior := n;
                read(n);
        end;
        if segmentoatual > maiorsegmento then
                writeln(segmentoatual)
        else
                writeln(maiorsegmento);
end.