program prod_escalar_vetores;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1, v2 : tpvetor;
    tam : integer;

procedure le_vetor(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    for i := INI to tam do
        read(v[i]);
end;

function calcula_prodEsc(var vA, vB : tpvetor; tam : integer): integer;
var
    i, prodEscalar : integer;

begin
    prodEscalar := 0;
    for i := INI to tam do
        prodEscalar := prodEscalar + vA[i]*vB[i];
    calcula_prodEsc := prodEscalar;
end;

begin
    readln(tam);
    le_vetor(v1, tam);
    le_vetor(v2, tam);    
    writeln(calcula_prodEsc(v1, v2, tam));
end.