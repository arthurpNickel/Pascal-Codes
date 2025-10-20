//não entendi muito bem meu erro -> voltar
(*
Faça um programa em Free Pascal que leia diversas linhas nas quais as linhas ı́mpares contém o tamanho n (0 ≤ n ≤ 100) da 
sequência de números inteiros que deve ser lida na linha subsequente. Quando uma linha ı́mpar contiver o valor zero 
significa que a entrada de dados acabou e seu programa deverá encerrar com a impressão de todas as sequências originais e
também compactadas pela eliminação de todos os elementos repetidos de cada sequência.
No exemplo abaixo, O significa a sequência original e C a sequência compactada.

Exemplo de entrada:
5
2 4 7 -1 2
3
1 1 1
7
3 4 5 3 7 5 1
0
Saı́da esperada:
O: 2 4 7 -1 2
C: 2 4 7 -1
O: 1 1 1
C: 1
O: 3 4 5 3 7 5 1
C: 3 4 5 7 1
*)
program compactacao;
const
    INI = 1;
    MAX = 100;
type
    tpvetor = array [INI..MAX] of integer;
var
    vO : tpvetor;
    n : integer;

procedure le_e_imprime_original(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    write('O: ');
    for i := INI to tam do 
    begin
        read(vO[i]);
        write(vo[i], ' ');
    end;
end;

function achou_repetido(var v, vC : tpvetor; var j : integer; tamvC, i : integer):boolean;
var
    achou : boolean;
begin
    j := INI; achou := false;
    while (j <= tamvC) and not achou do
    begin
        if vC[i] = vC[v[j]] then
            achou := true;
        j := j + 1;
    end;
    achou_repetido := achou;
end;

procedure cria_e_imprime_compacta(var v : tpvetor; tam : integer);
var
    vC : tpvetor;
    i, j, tamvC : integer;
begin
    write('C: ');
    tamvC := 0;
    for i := INI to tam do
    begin
        if not achou_repetido(v, vC, j, tamvC, i) then
        begin
            vC[j] := i;
            tamvC := tamvC + 1;
            write(v[i],' ');
        end;
    end;
end;

begin
    read(n);
    while n <> 0 do
    begin
        le_e_imprime_original(vO, n);
        writeln;
        cria_e_imprime_compacta(vO, n);
        writeln;
        read(n);
    end;
end.