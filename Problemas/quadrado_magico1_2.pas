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
program quadrado_magico1_2;
const
    MAX = 1000;
    MIN = 1;
type
    tpmatriz = array[MIN..MAX,MIN..MAX] of integer;
var
    n, modelo: integer;
    w1 : tpmatriz;

procedure le_matriz(var w : tpmatriz; x : integer);
var
    i, j : integer;
begin
    for i := MIN to x do
        for j := MIN to x do
            read(w[i,j]);
end;

function calcula_padrao(var w : tpmatriz; n : integer):integer;
var
    i, soma_linha : integer;
begin
    soma_linha := 0;
    for i := MIN to n do
        soma_linha := soma_linha + w[MIN, i];
    calcula_padrao := soma_linha;
end; 

function verifica_linhas(var w : tpmatriz; modelo, n : integer): boolean;
var
    i, j, soma: integer;
    achou_diferente : boolean;
begin
    i := MIN + 1; achou_diferente := false;
    while (i <= n) and not achou_diferente do
    begin
        soma := 0;
        for j := MIN to n do
            soma := soma + w[i,j];
        if soma <> modelo then
            achou_diferente := true;
        i := i + 1;
    end;
    verifica_linhas := achou_diferente;
end;

function verifica_colunas(var w : tpmatriz; modelo, n : integer): boolean;
var
    i, j, soma : integer;
    achou_diferente : boolean;
begin
    j := MIN; achou_diferente := false;
    while (j <= n) and not achou_diferente do
    begin
        soma := 0;
        for i := MIN to n do
            soma := soma + w[i,j];
        if soma <> modelo then
            achou_diferente := true;
        j := j + 1;
    end;
    verifica_colunas := achou_diferente;
end;

function verifica_diagonais(var w : tpmatriz; modelo, n : integer): boolean;
var
    i, soma: integer;
begin
    soma := 0; verifica_diagonais := false;
    for i := MIN to n do  //diagonal principal
        soma := soma + w[i,i];
    if soma <> modelo then
        verifica_diagonais := true
    else
    begin
        soma := 0;
        for i := MIN to n do  //diagonal secundaria
            soma := soma + w[i,n-i+1];
        if soma <> modelo then
            verifica_diagonais := true;
    end;
end;

begin
    read(n);
    le_matriz(w1, n);
    modelo := calcula_padrao(w1, n);
    if verifica_linhas(w1, modelo, n) and verifica_colunas(w1, modelo, n) and verifica_diagonais(w1, modelo, n) then
        writeln('sim')
    else
        writeln('nao');
end.