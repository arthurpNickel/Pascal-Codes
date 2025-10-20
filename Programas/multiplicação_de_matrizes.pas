//errei -> nxm x mxp = matriz nxp i | corrigido
program multiplica_matrizes;
const
    MIN = 1;
    MAX = 100;
type
    tpvetor = array [MIN..MAX] of integer;
    tpmatriz = array [MIN..MAX, MIN..MAX] of integer;
var
    m, n, p : integer;
    w1, w2, wP : tpmatriz;  //nomes ruins

procedure le_matriz(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := MIN to k do
        for j := MIN to l do
            read(w[i,j]);
end;

procedure multiplica_matrizes(var w1, w2, wP : tpmatriz; m, n, p : integer);
var
    i, j, k: integer;
begin
    for i := MIN to m do
        for j := MIN to p do
        begin
            wP[i,j]:= 0;
            for k := MIN to n do
                wP[i,j] := wP[i,j] + w1[i,k]*w2[k,j];
        end;
end;

procedure imprime_matriz(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := MIN to k do
    begin
        for j := MIN to l do
            write(w[i,j]:4);
        writeln
    end;
end;

begin
    read(m, n);
    le_matriz(w1, m, n);
    read(n, p);
    le_matriz(w2, n, p);
    multiplica_matrizes(w1, w2, wP, m, n, p);
    imprime_matriz(wP, m, p);
end.