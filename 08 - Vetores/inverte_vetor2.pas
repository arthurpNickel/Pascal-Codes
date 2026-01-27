program inverte_vetor2;
const
    INI = 1;
    MAX = 10;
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

procedure imprime_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        writeln(v[i]);
end;

procedure troca( var n1, n2: integer );
var
    aux: integer;
begin
    aux:= n1;
    n1:= n2;
    n2:= aux;
end;

procedure inverte_vetor(var v: tpvetor);
var
    i : integer;
begin
    for i := INI to MAX div 2 do
        troca(v[i], v[MAX-i+1]);
end;

begin
        le_vetor(v1);
        inverte_vetor(v1);
        imprime_vetor(v1);
end.