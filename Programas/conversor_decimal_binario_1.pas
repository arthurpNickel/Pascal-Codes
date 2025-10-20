program conversor_decimal_binario_1;
var
        d, r, b, n : longint;
begin
        r := 1; n := 0;
        read(d);
        while d <> 0 do
        begin
                b := d mod 2;
                d := d div 2;
                r := r*10 + b; (*resultado inverso com um 1 na frente*)
        end;
        while r <> 0 do
        begin
                b := r mod 10;
                r := r div 10;
                n := n*10 + b;
        end;
        writeln(n div 10);
end.
