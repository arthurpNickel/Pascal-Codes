(* 
Escrever uma funcao que dada uma sequencia de caracteres terminada com '.', 
retorna quantas vezes cada caracter aparece no texto. 
*)
program conta_char;
const
    INI = 'a';
    MAX = 'z';
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;

procedure conta_dig(var v : tpvetor);
var
    c : char;
begin
    read (c);
    while c <> '.' do
    begin
        c := lowercase(c);
        if (c >= 'a') and (c <= 'z') then
            v[c] := v[c] + 1;
        read(c);
    end;
end;

procedure imprime_vetor(var v : tpvetor);
var
    i : char;
begin
    writeln('contem:');
    for i := INI to MAX do
        if v[i] <> 0 then
            writeln('- ', i, ': ', v[i], ' ocorrência(s)'); 
end;

procedure zera_vetor(var v : tpvetor);
var
    i : char;
begin
    for i := INI to MAX do
        v[i] := 0;
end;

begin
    zera_vetor(v1);
    conta_dig(v1);
    imprime_vetor(v1);
end.