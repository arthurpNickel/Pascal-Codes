program leitor_de_vetor2;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;
    tam : integer;

procedure le_vetor2(var v : tpvetor; var tam : integer);
var
    c : integer;
begin
    tam := INI-1;
    read(c);
    while (c <> 0) and (tam < MAX) do
    begin
        v[tam] := c; 
        tam := tam + 1;
        read(c);
    end;
end;

begin
        le_vetor2(v1, tam);
end.