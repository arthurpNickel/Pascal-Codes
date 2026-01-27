program programa_base;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;
    tam : integer;

procedure le_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        read(v[i]);
end;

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

procedure imprime_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        writeln(v[i]);
end;

procedure imprime_vetor2(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    for i := INI to tam do
        writeln(v[i]);
end;

procedure zera_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        v[i] := 0;
end;

procedure imprime_vetor(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    if tam > 0 then
    begin
        for i := 1 to tam do
            write(v[i]:0:1,' ');
        writeln;
    end
    else
        writeln('vazio')
end;

function busca_linear(var v : tpvetor; tam : integer; n : real): integer;
var
    i : integer;
    naoachou : boolean;
begin
    i := 1; naoachou := true; v[tam+1]:= n;
    while naoachou do
    begin
        if v[i] = n then
            naoachou := false
        else
            i := i + 1;
    end;
    busca_linear := i

end;    

procedure insercao(var v : tpvetor; var tam : integer; var n : real);
var
    i : integer;
    naoachou : boolean;
begin
    if tam < MAX then
    begin
        read(n);
        i := tam; tam := tam + 1; naoachou := true; v[0] := n;
        while naoachou do
        begin
            if n >= v[i] then
                naoachou := false
            else
            begin
                v[i+1] := v[i];
                i := i-1;
            end;
        end;
        v[i+1] := n;
        imprime_vetor(v, tam);
    end
    else
        writeln('erro');
end;

procedure remocao(var v : tpvetor; var tam : integer; var n : real);
var
    irmv, i : integer;
begin
    read(n);
    irmv := busca_linear(v, tam, n);
    if irmv <= tam then
    begin
        tam := tam - 1;
        for i:= irmv to tam do
            v[i] := v[i+1];
        imprime_vetor(v, tam);
    end
    else
        writeln('erro');
end;

begin
        le_vetor(v1);
        le_vetor2(v1, tam);
        imprime_vetor(v1);
        imprime_vetor2(v1, tam);
end.