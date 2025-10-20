program soma_matrizes;
const
    MIN = 1;
    MAX = 100;
type
    tpvetor = array [MIN..MAX] of integer;
    tpmatriz = array [MIN..MAX, MIN..MAX] of integer;
var
    m, n : integer;
    w1, w2, wS : tpmatriz;

procedure le_matriz(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := MIN to k do
        for j := MIN to l do
            read(w[i,j]);
end;

procedure soma_matrizes(var wA, wB, wC : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := MIN to k do
        for j := MIN to l do
            wC[i,j] := wA[i,j] + wB[i,j];
end;

procedure imprime_matriz(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := MIN to k do
    begin
        for j := MIN to l do
            write(w[i,j], ' ');
        writeln
    end;
end;

begin
    read(m, n);
    le_matriz(w1, m, n);
    le_matriz(w2, m, n);
    soma_matrizes(w1, w2, wS, m, n);
    imprime_matriz(wS, m, n);
end.