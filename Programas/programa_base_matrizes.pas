program programa_base_matrizes;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
    tpmatriz = array [INI..MAX, INI..MAX] of integer;
var
    m, n : integer;
    w1 : tpmatriz;

procedure le_matriz(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := INI to k do
        for j := INI to l do
            read(w[i,j]);
end;

procedure imprime_matriz(var w : tpmatriz; k, l : integer);
var
    i, j : integer;
begin
    for i := INI to k do
    begin
        for j := INI to l do
            write(w[i,j]:4);
        writeln
    end;
end;

procedure troca(var a, b: integer);  //recebe var tipo integer!
var
    aux: integer;
begin
    aux := a;
    a := b;
    b := aux;
end;

begin
    read(m, n);
    le_matriz(w1, m, n);
    troca(m, n);
    imprime_matriz(w1, m, n);
end.