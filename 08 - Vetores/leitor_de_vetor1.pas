program leitor_de_vetor1;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;

procedure le_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        read(v[i]);
end;

begin
        le_vetor(v1);
end.