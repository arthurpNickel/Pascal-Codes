program vetores001;
var
    n, i: integer;
    vetor1 : array[0..200] of real;
function soma1 : real;
var
    i : integer;
begin
    i := 0;
    soma1 := 0;
    while i <= n-1 do
    begin
        if vetor1[i] > 0 then
            soma1 := soma1 + vetor1[i];
        i := i + 2;
    end;
end;

function soma2 : real;
var
    i : integer;
begin
    i := 1;
    soma2 := 0;
    while i <= n-1 do
    begin
        if vetor1[i] < 0 then
            soma2 := soma2 + vetor1[i];
        i := i + 2;
    end;
end;

begin
    read(n);
    for i := 0 to n-1 do
        read(vetor1[i]);
    if n = 0 then
        write('vetor vazio')
    else if soma2 = 0 then
        write('divisao por zero')
    else
        write(soma1/soma2:0:2);
end.