program imprime_transposta;
const
    MIN = 1;
    MAX = 100;
type
    tpvetor = array [MIN..MAX] of integer;
    tpmatriz = array [MIN..MAX, MIN..MAX] of integer;
var
    m, n : integer;
    w1 : tpmatriz;

procedure le_matriz(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := MIN to k do
        for j := MIN to l do
            read(w[i,j]);
end;

procedure imprime_transposta(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for j := MIN to l do
    begin
        for i := MIN to k do
            write(w[i,j], ' ');
        writeln
    end;
end;

begin
    read(m, n);
    le_matriz(w1, m, n);
    imprime_transposta(w1, m, n);
end.