program crivo_erastotenes;
const
    INI = 2;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of boolean;
var
    v1 : tpvetor;
    n : integer;

procedure negar_multiplos(var v : tpvetor; x : integer);
var
    i : integer;
begin
    i := INI;
    while x*i <= MAX do
    begin
        v[x*i] := false;
        i := i + 1;
    end;
end;

procedure imprime_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        if v[i] then 
            writeln(i);
end;

procedure inicializa_vetor_true(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        v[i] := true;
end;

begin
    inicializa_vetor_true(v1);
    n := INI;  //praque?
    for n := INI to trunc(sqrt(MAX)) do
        if v1[n] then  //importante
            negar_multiplos(v1, n);
    imprime_vetor(v1);
end.