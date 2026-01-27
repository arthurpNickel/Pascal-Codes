(*
Escrever uma funcao que dado um inteiro, retorna a quantidade de digitos [0-9] que existem no numero.  
P. ex., 364366 contem:
- 2 digitos '3'
- 1 digito '4'
- 3 digitos '6'
*)
program conta_digitos;
const
    INI = 0;
    MAX = 9;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;
    n : longint;

procedure conta_dig(var v : tpvetor; n : longint);
var
    dig : integer;
begin
    while n <> 0 do
    begin
        dig := n mod 10;
        v[dig] := v[dig] + 1;
        n := n div 10;
    end;
end;

procedure imprime_vetor(var v : tpvetor; m : longint);
var
    i : integer;
begin
    writeln(m, ' contem:');
    for i := INI to MAX do
        if v[i] <> 0 then
            writeln('- ', v[i], ' digitos ', i); 
end;

procedure zera_vetor(var v : tpvetor);
var
    i : integer;
begin
    for i := INI to MAX do
        v[i] := 0;
end;

begin
    zera_vetor(v1);
    readln(n);
    conta_dig(v1, n);
    imprime_vetor(v1, n);
end.