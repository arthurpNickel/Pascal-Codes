program conversor_decimal_binario_3;
var
        d, pot2 : integer;
begin
        readln(d);
        pot2:= 256;
        while pot2 > 0 do
        begin
                if d >= pot2 then
                begin
                        write(1);
                        d := d-pot2;
                end
                else
                        write(0);
                pot2 := pot2 div 2;
        end;
end.