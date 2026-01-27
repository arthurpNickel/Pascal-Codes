program imprimevetor;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;

procedure imprime_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        writeln(v[i]);
end;

begin
    imprime_vetor(v1);
end.