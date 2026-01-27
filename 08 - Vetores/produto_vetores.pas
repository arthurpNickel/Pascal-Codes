program produto_vetores;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1, v2, vproduto : tpvetor;
    tam : integer;

procedure le_vetor(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    for i := INI to tam do
        read(v[i]);
end;

procedure multiplica_vetores(var vA, vB, vP : tpvetor; tam : integer);
var
    i : integer;
begin
    for i := INI to tam do
        vP[i] := vA[i]*vB[i];
end;

procedure imprime_vetor(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    for i := INI to tam do
        writeln(v[i]);
end;

begin
    readln(tam);
    le_vetor(v1, tam); (*não verifico se tamanho estora MAX*)
    le_vetor(v2, tam);    
    multiplica_vetores(v1, v2, vproduto, tam);
    imprime_vetor(vproduto, tam);
end.