program exercicio12;
var
    i, j, k : integer;
begin
    read(i, j, k);
    if (j mod i = 0) and (k mod j = 0) then
        write(i+j+k)
    else if (i + 1 = j) and (j + 1 = k) then
        write(k,' ', j,' ', i)
    else
        write((i + k + j)div 3);
end.