//Seria melhor substituir procedures por functions booleanas e tirar controle do achou_diferente -> construir esse novo programa
(*
Dizemos que uma matriz quadrada inteira é um quadrado mágico se a soma dos elementos de cada linha, a soma dos elementos 
de cada coluna e a soma dos elementos das diagonais principal e secundária são todos iguais. Exemplo:

8 0 7
4 5 6
3 10 2

é um quadrado mágico pois 8+0+7 = 4+5+6 = 3+10+2 = 8+4+3 = 0+5+10 = 7+6+2 = 8+5+2 = 3+5+7 = 15.

Crie um programa em Free Pascal que leia um valor n representando o tamanho da matriz e leia uma matrix A(n x n) que 
representa o quadrado e informe se a matriz é um quadrado mágico.

Exemplo de entrada:
3
8 0 7
4 5 6
3 10 2

Saída esperada para o exemplo acima:
sim
*)
program quadrado_magico1;
const
    MAX = 1000;
    MIN = 1;
type
    tpmatriz = array[MIN..MAX,MIN..MAX] of integer;
var
    n, l, modelo: integer;
    w1 : tpmatriz;
    achou_diferente : boolean;

procedure le_matriz(var w : tpmatriz; x : integer);
var
    i, j : integer;
begin
    for i := MIN to x do
        for j := MIN to x do
            read(w[i,j]);
end;

procedure calcula_linhas(var w : tpmatriz; var achou_diferente : boolean; modelo, n : integer);
var
    i, j, soma: integer;
begin
    i := MIN + 1;
    while (i <= n) and not achou_diferente do
    begin
        soma := 0;
        for j := MIN to n do
            soma := soma + w[i,j];
        if soma <> modelo then
            achou_diferente := true;
        i := i + 1;
    end;
end;

procedure calcula_colunas(var w : tpmatriz; var achou_diferente : boolean; modelo, n : integer);
var
    i, j, soma: integer;
begin
    j := MIN;
    while (j <= n) and not achou_diferente do
    begin
        soma := 0;
        for i := MIN to n do
            soma := soma + w[i,j];
        if soma <> modelo then
            achou_diferente := true;
        j := j + 1;
    end;
end;

procedure calcula_diagonais(var w : tpmatriz; var achou_diferente : boolean; modelo, n : integer);
var
    i, soma: integer;
begin
    soma := 0;
    for i := MIN to n do  //diagonal principal
        soma := soma + w[i,i];
    if soma <> modelo then
        achou_diferente := true
    else
    begin
        soma := 0;
        for i := MIN to n do  //diagonal secundaria
            soma := soma + w[i,n-i+1];
        if soma <> modelo then
            achou_diferente := true;
    end;
end;

begin
    read(n);
    le_matriz(w1, n);
    modelo := 0;      //poderia ser calculado numa função própria
    for l := MIN to n do
        modelo := modelo + w1[MIN, l];
    achou_diferente := false;
    calcula_linhas(w1, achou_diferente, modelo, n);
    calcula_colunas(w1, achou_diferente, modelo, n);
    calcula_diagonais(w1, achou_diferente, modelo, n);
    if not achou_diferente then
        writeln('sim')
    else
        writeln('nao');
end.