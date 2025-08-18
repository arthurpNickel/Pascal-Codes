program exercicio049;
var
    s, t, pobre, medio, medioalto, alto : real;
begin
    pobre := 0; medio := 0; medioalto := 0; alto := 0;
    read(s);
    while s <> 0 do
        begin
            if s <= 1350 then
                pobre := pobre + 1
            else if s <= 4050 then
                medio := medio + 1
            else if s <= 9000 then
                medioalto := medioalto + 1
            else
                alto := alto + 1;
            read(s);
        end;
    t := pobre+medio+medioalto+alto;
    writeln(pobre/t*100:0:2);
    writeln(medio/t*100:0:2);
    writeln(medioalto/t*100:0:2);
    write(alto/t*100:0:2);
end.