(*
Faça um programa que leia um inteiro positivo n e em seguida leia n valores inteiros quaisquer e imprima "sim" se o 
vetor estiver ordenado em ordem crescente e "nao" em caso contrário. Em qualquer caso, o programa também deve imprimir 
o vetor, mas na ordem inversa com relação à leitura. Use funções e procedimentos apropriados.

Exemplo de entrada 1
5

-2 -7 7 2 1
Saída esperada 1
nao

1 2 7 -7 -2

Exemplo de entrada 2
7

1 3 4 8 8 10 15
Saída esperada 2
sim

15 10 8 8 4 3 1

Exemplo de entrada 3
0
Saída esperada 3
vetor vazio
*)
program vetores3;
const
    INI = 1;
    MAX = 200;
type
    tpvetor = array [INI..MAX] of integer;
var
    v1 : tpvetor;
    tam : integer;
     
function le_sequencia(var v : tpvetor; tam : integer): boolean;
var
    i : integer;
begin
    le_sequencia := true;
    read(v[1]);
    for i:= 2 to tam do   //talvez while com verificação que não vai passar MAX~
    begin
        read(v[i]);
        if v[i-1] > v[i] then
            le_sequencia := false;
    end;
end;

procedure imprime_contrario(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    for i := tam downto INI do
        write(v[i], ' ');
    writeln;
end;

begin
    read(tam);
    if tam > 0 then
    begin
        if le_sequencia(v1, tam) then   //~não deixa claro que vai verificar tambem
            writeln('sim')
        else
            writeln('nao');
        imprime_contrario(v1, tam);
    end
    else
        write('vetor vazio');
end.    