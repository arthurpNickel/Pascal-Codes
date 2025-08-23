program exercicio9;
var
    pa, pb, ta, tb, maior, maiort, menor, menort : real;
    anos : integer;
begin
    read(pa,pb,ta,tb);
    maior := pa; maiort := ta; menor := pb; menort := tb; anos := 0;
    if pb > pa then
    begin
        maior := pb; menor := pa;
    end;
    if tb > ta then
    begin
        maiort := tb; menort := ta;
    end;
    if (maior + maiort = pa + ta) or (maior + maiort = pb + tb) then
        write(0)
    else
    begin
        while maior > menor do
        begin
            maior := maior*menort + maior;
            menor := menor*maiort + menor;
            anos := anos + 1;
        end;
        write(anos);
    end;
end.