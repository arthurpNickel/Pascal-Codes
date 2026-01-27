(*
Uma matriz quadrada A n×n é considerada triangular quando os elementos que estão acima da sua diagonal principal são 
todos nulos (matriz triangular inferior) ou quando os elementos que estão abaixo de sua diagonal principal são todos nulos 
(matriz triangular superior).

Faça um programa em Free Pascal que leia um inteiro positivo n, sendo 1 ≤ m, n ≤ 100, e uma matriz inteira A n×n . 
O programa deve imprimir “sim” caso a matriz A seja triangular, caso contrário deve imprimir “nao”.
Nos casos de teste cada elemento x da matriz A é definido por 0 ≤ x ≤ 100.

PS: Seu programa deve encerrar a execução assim que descobrir se a propriedade definida foi atendida ou não.

Exemplo de entrada 1:
3
1 9 5
0 2 4
0 0 7

Saı́da esperada para o exemplo acima:
sim

Exemplo de entrada 2:
3
1 0 0
5 2 0
4 9 3
Saı́da esperada para o exemplo acima:
sim

Exemplo de entrada 2:
3
1 2 3
4 5 6
7 8 9
Saı́da esperada para o exemplo acima:
nao
*)
program matriz_triangular;
type
    tpmatriz = array [1..100,1..100] of integer;
var
    n : integer;
    w : tpmatriz;

procedure le_matriz(var w : tpmatriz; n : integer);
var
    i, j : integer;
begin
    for i := 1 to n do
        for j := 1 to n do
            read(w[i,j]);
end;

function triangular_superior(var w : tpmatriz; n : integer) : boolean;
var
    i, j : integer;
    eh_triangular : boolean;
begin
    i := 1; eh_triangular := true;
    while (i <= n) and eh_triangular do
    begin
        j:= i + 1;
        while (j <= n) and eh_triangular do
            if w[i, j] <> 0 then
                eh_triangular := false
            else
                j := j + 1;
        i := i + 1;
    end;
    triangular_superior := eh_triangular;
end;

function triangular_inferior(var w : tpmatriz; n : integer) : boolean;
var
    i, j : integer;
    eh_triangular : boolean;
begin
    i := 1; eh_triangular := true;
    while (i <= n) and eh_triangular do
    begin
        j:= 1;
        while (j <= i - 1) and eh_triangular do
            if w[i, j] <> 0 then
                eh_triangular := false
            else
                j := j + 1;
        i := i + 1;
    end;
    triangular_inferior := eh_triangular;
end;

begin
    read(n);
    le_matriz(w, n);
    if triangular_superior(w, n) or triangular_inferior(w, n) then
        write('sim')
    else   
        write('nao');
end.
