(*
Faça um programa em Free Pascal que leia dois inteiros positivos m e n, sendo 1 ≤ m, n ≤ 100, e uma matriz A m×n .
O programa deve imprimir o números de linhas e o número de colunas que são nulas, ou seja, quando todos os elementos
de uma linha ou coluna são iguais m 0 (zero).
Nos casos de teste cada elemento x da matriz A é definido por 0 ≤ x ≤ 100.

Exemplo de entrada:
4 4
1 0 2 3
4 0 5 6
0 0 0 0
0 0 0 0

Saı́da esperada para o exemplo acima:
linhas: 2
colunas: 1
*)
program elementos_nulos;
type
    matriz = array [1..100,1..100] of integer;
var
    m, n : integer;
    w : matriz;

procedure le_matriz(var w : matriz; m, n : integer);
var
    i, j : integer;
begin
    for i := 1 to m do
        for j := 1 to n do
            read(w[i,j]);
end;

function verifica_linha(var w : matriz; m, n : integer): integer;
var
    i, j, cont : integer;
    flag : boolean;
begin
    cont := 0;
    for i := 1 to m do
    begin  //poderia ter criado procedure própria e só enviar vetor linha
        flag := true; j := 1;
        while (j <= n) and flag do
        begin
            if w[i,j] <> 0 then
                flag := false;
            j := j + 1;
        end;
        if flag then
            cont := cont + 1;
    end;
    verifica_linha := cont;
end;

function verifica_coluna(var w : matriz; m, n : integer): integer;
var
    i, j, cont : integer;
    flag : boolean;
begin
    cont := 0;
    for i := 1 to n do
    begin
        flag := true; j := 1;
        while (j <= m) and flag do
        begin
            if w[j, i] <> 0 then  //solução coco pro problema né -> o que varia é linha
                flag := false;
            j := j + 1;
        end;
        if flag then
            cont := cont + 1;
    end;
    verifica_coluna := cont;
end;

begin
    read(m, n);
    le_matriz(w, m, n);
    writeln('linhas: ', verifica_linha(w, m, n));
    writeln('colunas: ', verifica_coluna(w, m, n));
end.