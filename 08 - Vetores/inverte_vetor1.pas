program inverte_vetor1;
const
    INI = 1;
    MAX = 10;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1, vinvertido: tpvetor;

procedure le_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        read(v[i]);
end;

procedure imprime_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        writeln(v[i]);
end;

procedure inverte_vetor(var v, vi : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        vi[i]:= v[MAX-i+1];
    for i := INI to MAX do
        v[i]:= vi[i];
end;

begin
        le_vetor(v1);
        inverte_vetor(v1, vinvertido);
        imprime_vetor(v1);
end.