program exercicio061;
var
    n, cresc, decresc : integer;
begin
    read(n);
    cresc := 0;
    decresc := n;
    while cresc < n-1 do
        begin
            cresc := cresc+1;
            decresc := decresc-1;
            writeln(cresc,' ', decresc);
        end
end.