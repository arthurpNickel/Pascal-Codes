program conversor_decimal_binario_2;
var
        n, pot2 : longint;
begin
        read(n);
        pot2 := 2;
        while n > pot2 do
                pot2 := pot2*2;
        pot2 := pot2 div 2;
        while pot2 <> 1 do
        begin
                if n > pot2 then
                begin
                        write('1');
                        n := n-pot2;
                        pot2 := pot2 div 2;
                end
                else
                begin
                        write('0');
                        pot2 := pot2 div 2;
                end;
        end;
        writeln('1 ');
end.