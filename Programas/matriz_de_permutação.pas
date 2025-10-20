(*
Uma matriz inteira A n×n é considerada uma matriz de permutação se em cada linha e em cada coluna
houver n - 1 elementos nulos e um único elemento igual a 1.

Um exemplo de Matriz de permutação:

Um exemplo de Matriz que não é de permutação:

Faça um programa em Free Pascal que leia um inteiro positivo n, sendo 1 ≤ m, n ≤ 100, e uma matriz
inteira A n×n . O programa deve imprimir “sim” caso a matriz A seja de permutação, caso contrário deve
imprimir “nao”.
Nos casos de teste cada elemento x da matriz A é definido por 0 ≤ x ≤ 100.

PS: Seu programa deve encerrar a execução assim que descobrir se a propriedade definida foi atendida ou não.

Exemplo de entrada 1:
3
1 0 0
0 1 0
0 0 1

Saı́da esperada para o exemplo acima:
sim

Exemplo de entrada 2:
3
1 0 0
1 0 0
0 1 0

Saı́da esperada para o exemplo acima:
nao
*)
program matriz_de_permutacao;
const
    MAX = 100;
    MIN = 1;
type
    tpmatriz = array[MIN..MAX,MIN..MAX] of integer;
var
    x : integer;
    w1 : tpmatriz;
    eh_de_permutacao : boolean;

procedure le_matriz(var w : tpmatriz; n : integer);
var
    i, j : integer;
begin
    for i := 1 to n do
        for j := 1 to n do
            read(w[i,j]);
end;

function verifica_linhas(var w : tpmatriz; n : integer; var eh_de_permutacao : boolean):boolean;
var
    i, j, cont0, cont1 : integer;
begin
    i := MIN;
    while (i <= n) and eh_de_permutacao do
    begin
        j := MIN; cont0 := 0; cont1 := 0;
        while (j <= n) and eh_de_permutacao do  //poderia encapsular
        begin
            if w[i,j] = 0 then
                cont0 := cont0 + 1
            else if w[i,j] = 1 then
                cont1 := cont1 + 1
            else
                eh_de_permutacao := false;
            j := j + 1;
        end;
        if (cont1 <> 1) or (cont0 <> n-1) then
            eh_de_permutacao := false;
        i := i + 1;
    end;
    verifica_linhas := eh_de_permutacao;
end;

function verifica_colunas(var w : tpmatriz; n : integer; var eh_de_permutacao : boolean):boolean;
var
    i, j, cont0, cont1 : integer;
begin
    j := MIN;
    while (j <= n) and eh_de_permutacao do
    begin
        i := MIN; cont0 := 0; cont1 := 0;
        while (i <= n) and eh_de_permutacao do  //poderia encapsular
        begin
            if w[i,j] = 0 then
                cont0 := cont0 + 1
            else if w[i,j] = 1 then
                cont1 := cont1 + 1
            else
                eh_de_permutacao := false;
            i := i + 1;
        end;
        if (cont1 <> 1) or (cont0 <> n-1) then
            eh_de_permutacao := false;
        j := j + 1;
    end;
    verifica_colunas := eh_de_permutacao;
end;

begin
    read(x);
    le_matriz(w1, x);
    eh_de_permutacao := true; //deveria ir dentro das funções
    if verifica_linhas(w1, x, eh_de_permutacao) and verifica_colunas(w1, x, eh_de_permutacao) then
        writeln('sim')
    else
        writeln('nao');
end.