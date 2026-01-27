program programa_base_matrizes;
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

function busca_menor_matriz(var w : tpmatriz; k, l : integer): integer;
var
    i, j, menor: integer;
begin
    menor := w[MIN, MAX];
    for i := MIN to k do
        for j := MIN to l do
            if w[i,j] < menor then
                menor := w[i,j];
    busca_menor_matriz := menor;
end;

begin
    read(m, n);
    le_matriz(w1, m, n);
    writeln(busca_menor_matriz(w1, m, n));
end.