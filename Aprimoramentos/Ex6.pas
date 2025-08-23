program exercicio9;
var
    Pa, Pb, Ta, Tb, maior, maiort, menor, menort : real;
    anos : integer;
begin
    read(Pa, Pb, Ta, Tb);
    anos := 0;
    if (Pa > Pb) and (Ta > Tb) or (Pb > Pa) and (Tb > Ta) then
        write(0)
    else
    begin
        maior := Pa; menor := Pb; maiort := Tb; menort := Ta;
        if Pb > Pa then                           (*muita comparação desnecessária*)
        begin
            maior := Pb; menor := Pa; maiort := Ta; menort := Tb;
        end;
        while maior > menor do
        begin
        maior := maior*menort;
        menor := menor*maiort;
        anos := anos + 1;
        end;
        write(anos);
    end;
end.