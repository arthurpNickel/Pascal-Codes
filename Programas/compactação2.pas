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
    tpvetor = array [INI..MAX+1] of integer;
var
    vO, vC : tpvetor;
    n, tamC : integer;

procedure le_vetor(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    for i := INI to tam do 
        read(v[i]);
end;

procedure imprime_vetor(var v : tpvetor; tam : integer);
var
    i : integer;
begin
    for i := INI to tam do 
        write(v[i], ' ');
    writeln;
end;

function busca(var v : tpvetor; valor, tam : integer): boolean;
var
    k : integer;
    achou : boolean;
begin
    k := INI; achou := false; v[tam+1] := valor; //sentinela
    while not achou do
    begin
        if v[k] = valor then
            achou := true
        else
            k := k + 1;
    end;
    if k > tam then  //se achou sentinela, elemento não está no vetor
        busca := false
    else
        busca := true;
end;

procedure cria_compacta(var vComp, vOrig : tpvetor; var tamComp : integer; tam : integer);
var
    i : integer;
begin
    vComp[INI] := vOrig[INI]; tamComp := 1;
    for i := 2 to tam do   //seta rótulo do vetor original
        if not busca(vComp, vOrig[i], tamComp) then
            tamComp := tamComp + 1; //sentinela vira elemento -> não fazer isso!!! lógica da modificação repartida
                                    // precisaria atribuir novamente aqui
end;

begin
    read(n);
    while n <> 0 do
    begin
        le_vetor(vO, n);
        write('O: ');
        imprime_vetor(vO, n);
        cria_compacta(vC, vO, tamC, n);
        write('C: ');
        imprime_vetor(vC, tamC);
        read(n);
    end;
end.