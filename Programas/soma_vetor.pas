program soma_vetor;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1, v2, vsoma : tpvetor;

procedure le_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        read(v[i]);
end;

procedure soma_vetores(var vA, vB, vS : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        vS[i] := vA[i] + vB[i];
end;

procedure imprime_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        writeln(v[i]);
end;

begin
    le_vetor(v1);
    le_vetor(v2);    
    soma_vetores(v1, v2, vsoma);
    imprime_vetor(vsoma);
end.