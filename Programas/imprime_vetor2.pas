program imprimevetor2;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;
    tam : integer;

procedure imprime_vetor2(var v : tpvetor; var tam : integer);
var
    i : integer;
begin
    for i := INI to tam do
        writeln(v[i]);
end;

begin
        imprime_vetor2(v1, tam);
end.